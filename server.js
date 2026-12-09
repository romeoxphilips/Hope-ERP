require('dotenv').config();
const express = require('express');
const { Pool } = require('pg');
const bcrypt = require('bcrypt');
const path = require('path');

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: process.env.DB_PORT,
});

// Helper to run queries with the logged-in user passed to PostgreSQL's audit triggers
async function queryWithUser(username, text, params = []) {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [username || 'system']);
    const result = await client.query(text, params);
    await client.query('COMMIT');
    return result;
  } catch (err) {
    await client.query('ROLLBACK');
    throw err;
  } finally {
    client.release();
  }
}

// One-time initializer: ensures default 'superadmin' has a valid bcrypt password ('admin123')
async function ensureSuperadminPassword() {
  try {
    const res = await pool.query("SELECT password_hash FROM users WHERE username = 'superadmin'");
    if (res.rows.length > 0 && res.rows[0].password_hash === 'TEMP_HASH_REPLACE_ME') {
      const hash = await bcrypt.hash('admin123', 10);
      await pool.query("UPDATE users SET password_hash = $1 WHERE username = 'superadmin'", [hash]);
      console.log("Initialized default superadmin password to 'admin123'");
    }
  } catch (err) {
    console.error('Superadmin setup check failed:', err.message);
  }
}

// Health check route
app.get('/api/health', async (req, res) => {
  try {
    const result = await pool.query('SELECT COUNT(*) AS customer_count FROM customer');
    res.json({
      status: 'connected',
      database: process.env.DB_NAME,
      customersFound: parseInt(result.rows[0].customer_count, 10)
    });
  } catch (err) {
    res.status(500).json({ status: 'error', message: err.message });
  }
});

// POST /api/register - Creates a new User account with 'pending' status
app.post('/api/register', async (req, res) => {
  const { username, password, full_name } = req.body;

  if (!username || !password || !full_name) {
    return res.status(400).json({ error: 'Username, password, and full name are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');

    // 1. Check if username already exists
    const existing = await client.query('SELECT user_id FROM users WHERE username = $1', [username.trim()]);
    if (existing.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Username is already taken.' });
    }

    // 2. Hash password and insert new User (defaults to role='User', status='pending')
    const passwordHash = await bcrypt.hash(password, 10);
    const insertUser = await client.query(
      `INSERT INTO users (username, password_hash, full_name, role, status)
       VALUES ($1, $2, $3, 'User', 'pending')
       RETURNING user_id, username, full_name, role, status`,
      [username.trim(), passwordHash, full_name.trim()]
    );
    const newUser = insertUser.rows[0];

    // 3. Seed default FALSE entries in userrights for all 36 rights
    await client.query(
      `INSERT INTO userrights (user_id, right_code, is_allowed)
       SELECT $1, right_code, FALSE FROM rights`,
      [newUser.user_id]
    );

    await client.query('COMMIT');
    res.status(201).json({
      message: 'Registration successful! Your account is pending Superadmin approval.',
      user: newUser
    });
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// POST /api/login - Authenticates user, enforces status checks, and returns permissions
app.post('/api/login', async (req, res) => {
  const { username, password } = req.body;

  if (!username || !password) {
    return res.status(400).json({ error: 'Username and password are required.' });
  }

  try {
    // 1. Look up user by username
    const userRes = await pool.query(
      'SELECT user_id, username, password_hash, full_name, role, status FROM users WHERE username = $1',
      [username.trim()]
    );

    if (userRes.rows.length === 0) {
      return res.status(401).json({ error: 'Invalid username or password.' });
    }

    const user = userRes.rows[0];

    // 2. Enforce account status rules from Student Guide
    if (user.status === 'blocked') {
      return res.status(403).json({ error: 'Your account has been blocked. Contact the Superadmin.' });
    }
    if (user.status === 'pending') {
      return res.status(403).json({ error: 'Your account is still pending approval.' });
    }
    if (user.status === 'disapproved') {
      return res.status(403).json({ error: 'Your registration request was disapproved.' });
    }

    // 3. Verify password against stored bcrypt hash
    const passwordMatch = await bcrypt.compare(password, user.password_hash);
    if (!passwordMatch) {
      return res.status(401).json({ error: 'Invalid username or password.' });
    }

    // 4. Load permissions: Superadmin gets all 36 rights; Admin/User get allowed rights from userrights
    let allowedRights = [];
    if (user.role === 'Superadmin') {
      const allRightsRes = await pool.query('SELECT right_code FROM rights');
      allowedRights = allRightsRes.rows.map(r => r.right_code);
    } else {
      const rightsRes = await pool.query(
        'SELECT right_code FROM userrights WHERE user_id = $1 AND is_allowed = TRUE',
        [user.user_id]
      );
      allowedRights = rightsRes.rows.map(r => r.right_code);
    }

    // 5. Return safe user session data (never send password_hash to frontend)
    res.json({
      message: 'Login successful',
      user: {
        user_id: user.user_id,
        username: user.username,
        full_name: user.full_name,
        role: user.role,
        status: user.status,
        rights: allowedRights
      }
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET /api/users - List all users with their allowed rights array
app.get('/api/users', async (req, res) => {
  try {
    const usersRes = await pool.query(`
      SELECT 
        u.user_id,
        u.username,
        u.full_name,
        u.role,
        u.status,
        u.created_at,
        COALESCE(
          ARRAY_AGG(ur.right_code) FILTER (WHERE ur.is_allowed = TRUE),
          '{}'
        ) AS rights
      FROM users u
      LEFT JOIN userrights ur ON u.user_id = ur.user_id
      GROUP BY u.user_id
      ORDER BY u.user_id ASC
    `);
    res.json(usersRes.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// PATCH /api/users/:id/status-role - Approve, disapprove, block, or change user role
app.patch('/api/users/:id/status-role', async (req, res) => {
  const userId = parseInt(req.params.id, 10);
  const { status, role, full_name, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'superadmin']);

    // Prevent modifying the built-in Superadmin account
    const check = await client.query('SELECT role FROM users WHERE user_id = $1', [userId]);
    if (check.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'User not found.' });
    }
    if (check.rows[0].role === 'Superadmin') {
      await client.query('ROLLBACK');
      return res.status(403).json({ error: 'Cannot modify the Superadmin account.' });
    }

    const updated = await client.query(
      `UPDATE users
       SET status = COALESCE($1, status),
           role = COALESCE($2, role),
           full_name = COALESCE($3, full_name)
       WHERE user_id = $4
       RETURNING user_id, username, full_name, role, status`,
      [status || null, role || null, full_name || null, userId]
    );

    await client.query('COMMIT');
    res.json({ message: 'User updated successfully.', user: updated.rows[0] });
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// PUT /api/users/:id/rights - Save the 36 permission checkboxes for a user
app.put('/api/users/:id/rights', async (req, res) => {

  const userId = parseInt(req.params.id, 10);
  const { rights, actor_username } = req.body; // Expects array of allowed right_code strings

  if (!Array.isArray(rights)) {
    return res.status(400).json({ error: 'rights must be an array of right codes.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'superadmin']);

    // Ensure all 36 rights rows exist for this user, then update is_allowed
    await client.query(
      `INSERT INTO userrights (user_id, right_code, is_allowed)
       SELECT $1, right_code, FALSE FROM rights
       ON CONFLICT (user_id, right_code) DO NOTHING`,
      [userId]
    );

    await client.query(
      `UPDATE userrights
       SET is_allowed = (right_code = ANY($1::text[]))
       WHERE user_id = $2`,
      [rights, userId]
    );

    await client.query('COMMIT');
    res.json({ message: 'Permissions updated successfully.' });
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

  // ==========================================
// CUSTOMERS MODULE ROUTES
// ==========================================

// GET /api/customers - Fetch all customers ordered by custno
app.get('/api/customers', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT custno, custname, address, payterm, is_deleted, stamp
       FROM customer
       ORDER BY custno ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/customers - Add a new customer
app.post('/api/customers', async (req, res) => {
  const { custno, custname, address, payterm, stamp, actor_username } = req.body;
  if (!custno || !custname || !address || !payterm) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM customer WHERE LOWER(custno) = LOWER($1)', [custno.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Customer No. already exists.' });
    }

    const inserted = await client.query(
      `INSERT INTO customer (custno, custname, address, payterm, is_deleted, stamp)
       VALUES ($1, $2, $3, $4, false, $5)
       RETURNING custno, custname, address, payterm, is_deleted, stamp`,
      [custno.trim(), custname.trim(), address.trim(), payterm.trim(), stamp || null]
    );

    await client.query('COMMIT');
    res.status(201).json(inserted.rows[0]);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// PUT /api/customers/:custno - Edit an active customer
app.put('/api/customers/:custno', async (req, res) => {
  const { custno } = req.params;
  const { custname, address, payterm, stamp, actor_username } = req.body;
  if (!custname || !address || !payterm) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE customer
       SET custname = $1,
           address = $2,
           payterm = $3,
           stamp = COALESCE($4, stamp)
       WHERE custno = $5 AND is_deleted = false
       RETURNING custno, custname, address, payterm, is_deleted, stamp`,
      [custname.trim(), address.trim(), payterm.trim(), stamp || null, custno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active customer not found.' });
    }

    await client.query('COMMIT');
    res.json(updated.rows[0]);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// PATCH /api/customers/:custno/status - Soft-delete or restore a customer
app.patch('/api/customers/:custno/status', async (req, res) => {
  const { custno } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE customer
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE custno = $3
       RETURNING custno, custname, address, payterm, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, custno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Customer not found.' });
    }

    await client.query('COMMIT');
    res.json(updated.rows[0]);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});
const PORT = process.env.PORT || 3000;
app.listen(PORT, async () => {
  await ensureSuperadminPassword();
  console.log(`Hope, Inc. ERP server running at http://localhost:${PORT}`);
});