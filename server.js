require('dotenv').config();
const express = require('express');
const { Pool } = require('pg');
const bcrypt = require('bcrypt');
const path = require('path');
const { OAuth2Client } = require('google-auth-library');
const googleClient = new OAuth2Client(process.env.GOOGLE_CLIENT_ID);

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
// Expose Google Client ID safely to the frontend
app.get('/api/config/google', (req, res) => {
  res.json({ clientId: process.env.GOOGLE_CLIENT_ID || '' });
});

// Verify Google Sign-In ID token and sign3 in or register user
app.post('/api/auth/google', async (req, res) => {
  const { credential } = req.body;
  if (!credential) {
    return res.status(400).json({ error: 'Missing Google credential token.' });
  }
  if (!process.env.GOOGLE_CLIENT_ID) {
    return res.status(500).json({ error: 'GOOGLE_CLIENT_ID is not configured on the server.' });
  }

  let payload;
  try {
    const ticket = await googleClient.verifyIdToken({
      idToken: credential,
      audience: process.env.GOOGLE_CLIENT_ID
    });
    payload = ticket.getPayload();
  } catch (err) {
    return res.status(401).json({ error: 'Invalid or expired Google sign-in token.' });
  }

  const email = (payload.email || '').trim().toLowerCase();
  const fullName = (payload.name || email.split('@')[0]).trim();
  if (!email) {
    return res.status(400).json({ error: 'Google account did not provide an email address.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query("SELECT set_config('app.username', $1, true)", [email]);

    const existing = await client.query(
      `SELECT user_id, username, full_name, role, status
       FROM users
       WHERE LOWER(username) = LOWER($1)`,
      [email]
    );

    if (existing.rows.length === 0) {
      const randomSecret = require('crypto').randomBytes(32).toString('hex');
      const passwordHash = await bcrypt.hash(randomSecret, 10);

      await client.query(
        `INSERT INTO users (username, full_name, password_hash, role, status)
         VALUES ($1, $2, $3, 'User', 'pending')`,
        [email, fullName, passwordHash]
      );
      await client.query('COMMIT');
      return res.status(201).json({
        pending: true,
        message: 'Google account registered! Your account is pending Superadmin/Admin approval.'
      });
    }

    const user = existing.rows[0];
    if (user.status === 'blocked') {
      await client.query('COMMIT');
      return res.status(403).json({ error: 'Your account has been blocked. Contact the Superadmin.' });
    }
    if (user.status === 'pending') {
      await client.query('COMMIT');
      return res.status(403).json({ error: 'Your account is still pending approval.' });
    }
    if (user.status === 'disapproved') {
      await client.query('COMMIT');
      return res.status(403).json({ error: 'Your registration request was disapproved.' });
    }

    // Load permissions matching /api/login (Superadmin gets all 36; others from userrights)
    let allowedRights = [];
    if (user.role === 'Superadmin') {
      const allRightsRes = await client.query('SELECT right_code FROM rights');
      allowedRights = allRightsRes.rows.map(r => r.right_code);
    } else {
      const rightsRes = await client.query(
        'SELECT right_code FROM userrights WHERE user_id = $1 AND is_allowed = TRUE',
        [user.user_id]
      );
      allowedRights = rightsRes.rows.map(r => r.right_code);
    }

    await client.query('COMMIT');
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
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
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
// ==========================================
// HUMAN RESOURCES MODULE ROUTES
// ==========================================

// --- DEPARTMENTS ---
app.get('/api/departments', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT deptcode, deptname, is_deleted, stamp
       FROM department
       ORDER BY deptcode ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/departments', async (req, res) => {
  const { deptcode, deptname, stamp, actor_username } = req.body;
  if (!deptcode || !deptname) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM department WHERE LOWER(deptcode) = LOWER($1)', [deptcode.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Dept Code exists.' });
    }

    const inserted = await client.query(
      `INSERT INTO department (deptcode, deptname, is_deleted, stamp)
       VALUES ($1, $2, false, $3)
       RETURNING deptcode, deptname, is_deleted, stamp`,
      [deptcode.trim(), deptname.trim(), stamp || null]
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

app.put('/api/departments/:deptcode', async (req, res) => {
  const { deptcode } = req.params;
  const { deptname, stamp, actor_username } = req.body;
  if (!deptname) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE department
       SET deptname = $1,
           stamp = COALESCE($2, stamp)
       WHERE deptcode = $3 AND is_deleted = false
       RETURNING deptcode, deptname, is_deleted, stamp`,
      [deptname.trim(), stamp || null, deptcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active department not found.' });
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

app.patch('/api/departments/:deptcode/status', async (req, res) => {
  const { deptcode } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE department
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE deptcode = $3
       RETURNING deptcode, deptname, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, deptcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Department not found.' });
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

// --- JOBS ---
app.get('/api/jobs', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT jobcode, jobdesc, is_deleted, stamp
       FROM job
       ORDER BY jobcode ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/jobs', async (req, res) => {
  const { jobcode, jobdesc, stamp, actor_username } = req.body;
  if (!jobcode || !jobdesc) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM job WHERE LOWER(jobcode) = LOWER($1)', [jobcode.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Job Code exists.' });
    }

    const inserted = await client.query(
      `INSERT INTO job (jobcode, jobdesc, is_deleted, stamp)
       VALUES ($1, $2, false, $3)
       RETURNING jobcode, jobdesc, is_deleted, stamp`,
      [jobcode.trim(), jobdesc.trim(), stamp || null]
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

app.put('/api/jobs/:jobcode', async (req, res) => {
  const { jobcode } = req.params;
  const { jobdesc, stamp, actor_username } = req.body;
  if (!jobdesc) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE job
       SET jobdesc = $1,
           stamp = COALESCE($2, stamp)
       WHERE jobcode = $3 AND is_deleted = false
       RETURNING jobcode, jobdesc, is_deleted, stamp`,
      [jobdesc.trim(), stamp || null, jobcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active job not found.' });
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

app.patch('/api/jobs/:jobcode/status', async (req, res) => {
  const { jobcode } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE job
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE jobcode = $3
       RETURNING jobcode, jobdesc, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, jobcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Job not found.' });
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

// --- EMPLOYEES ---
app.get('/api/employees', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT empno, lastname, firstname, TRIM(gender) AS gender,
              TO_CHAR(birthdate, 'YYYY-MM-DD') AS birthdate,
              TO_CHAR(hiredate, 'YYYY-MM-DD') AS hiredate,
              COALESCE(TO_CHAR(sepdate, 'YYYY-MM-DD'), '') AS sepdate,
              is_deleted, stamp
       FROM employee
       ORDER BY empno ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/employees', async (req, res) => {
  const { empno, lastname, firstname, gender, birthdate, hiredate, sepdate, stamp, actor_username } = req.body;
  if (!empno || !firstname || !lastname || !birthdate || !hiredate) {
    return res.status(400).json({ error: 'Required fields missing.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM employee WHERE LOWER(empno) = LOWER($1)', [empno.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Employee No. already exists.' });
    }

    const gChar = (gender || 'M').trim().charAt(0);
    const inserted = await client.query(
      `INSERT INTO employee (empno, lastname, firstname, gender, birthdate, hiredate, sepdate, is_deleted, stamp)
       VALUES ($1, $2, $3, $4, $5::date, $6::date, NULLIF($7, '')::date, false, $8)
       RETURNING empno, lastname, firstname, TRIM(gender) AS gender,
                 TO_CHAR(birthdate, 'YYYY-MM-DD') AS birthdate,
                 TO_CHAR(hiredate, 'YYYY-MM-DD') AS hiredate,
                 COALESCE(TO_CHAR(sepdate, 'YYYY-MM-DD'), '') AS sepdate,
                 is_deleted, stamp`,
      [empno.trim(), lastname.trim(), firstname.trim(), gChar, birthdate, hiredate, sepdate || '', stamp || null]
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

app.put('/api/employees/:empno', async (req, res) => {
  const { empno } = req.params;
  const { lastname, firstname, gender, birthdate, hiredate, sepdate, stamp, actor_username } = req.body;
  if (!firstname || !lastname || !birthdate || !hiredate) {
    return res.status(400).json({ error: 'Required fields missing.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const gChar = (gender || 'M').trim().charAt(0);
    const updated = await client.query(
      `UPDATE employee
       SET lastname = $1,
           firstname = $2,
           gender = $3,
           birthdate = $4::date,
           hiredate = $5::date,
           sepdate = NULLIF($6, '')::date,
           stamp = COALESCE($7, stamp)
       WHERE empno = $8 AND is_deleted = false
       RETURNING empno, lastname, firstname, TRIM(gender) AS gender,
                 TO_CHAR(birthdate, 'YYYY-MM-DD') AS birthdate,
                 TO_CHAR(hiredate, 'YYYY-MM-DD') AS hiredate,
                 COALESCE(TO_CHAR(sepdate, 'YYYY-MM-DD'), '') AS sepdate,
                 is_deleted, stamp`,
      [lastname.trim(), firstname.trim(), gChar, birthdate, hiredate, sepdate || '', stamp || null, empno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active employee not found.' });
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

app.patch('/api/employees/:empno/status', async (req, res) => {
  const { empno } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE employee
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE empno = $3
       RETURNING empno, lastname, firstname, TRIM(gender) AS gender,
                 TO_CHAR(birthdate, 'YYYY-MM-DD') AS birthdate,
                 TO_CHAR(hiredate, 'YYYY-MM-DD') AS hiredate,
                 COALESCE(TO_CHAR(sepdate, 'YYYY-MM-DD'), '') AS sepdate,
                 is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, empno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Employee not found.' });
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

// --- JOB HISTORY ---
app.get('/api/jobhistory', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT empno, jobcode, TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate,
              salary, deptcode, is_deleted, stamp
       FROM jobhistory
       ORDER BY empno ASC, effdate DESC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/jobhistory', async (req, res) => {
  const { empno, jobcode, effdate, salary, deptcode, stamp, actor_username } = req.body;
  const salNum = parseFloat(salary);
  if (!empno || !jobcode || !effdate || isNaN(salNum) || !deptcode) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const existing = await client.query(
      `SELECT is_deleted FROM jobhistory
       WHERE empno = $1 AND jobcode = $2 AND effdate = $3::date`,
      [empno.trim(), jobcode.trim(), effdate]
    );

    let savedRow;
    if (existing.rows.length > 0) {
      if (!existing.rows[0].is_deleted) {
        await client.query('ROLLBACK');
        return res.status(409).json({ error: 'This job history entry already exists.' });
      }
      const reactivated = await client.query(
        `UPDATE jobhistory
         SET salary = $1, deptcode = $2, is_deleted = false, stamp = COALESCE($3, stamp)
         WHERE empno = $4 AND jobcode = $5 AND effdate = $6::date
         RETURNING empno, jobcode, TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate,
                   salary, deptcode, is_deleted, stamp`,
        [salNum, deptcode.trim(), stamp || null, empno.trim(), jobcode.trim(), effdate]
      );
      savedRow = reactivated.rows[0];
    } else {
      const inserted = await client.query(
        `INSERT INTO jobhistory (empno, jobcode, effdate, salary, deptcode, is_deleted, stamp)
         VALUES ($1, $2, $3::date, $4, $5, false, $6)
         RETURNING empno, jobcode, TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate,
                   salary, deptcode, is_deleted, stamp`,
        [empno.trim(), jobcode.trim(), effdate, salNum, deptcode.trim(), stamp || null]
      );
      savedRow = inserted.rows[0];
    }

    await client.query('COMMIT');
    res.status(201).json(savedRow);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

app.put('/api/jobhistory/:empno/:origJobCode/:effdate', async (req, res) => {
  const { empno, origJobCode, effdate } = req.params;
  const { jobcode, salary, deptcode, stamp, actor_username } = req.body;
  const salNum = parseFloat(salary);
  if (!jobcode || isNaN(salNum) || !deptcode) {
    return res.status(400).json({ error: 'All fields required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE jobhistory
       SET jobcode = $1,
           salary = $2,
           deptcode = $3,
           stamp = COALESCE($4, stamp)
       WHERE empno = $5 AND jobcode = $6 AND effdate = $7::date AND is_deleted = false
       RETURNING empno, jobcode, TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate,
                 salary, deptcode, is_deleted, stamp`,
      [jobcode.trim(), salNum, deptcode.trim(), stamp || null, empno, origJobCode, effdate]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active job history entry not found.' });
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

app.patch('/api/jobhistory/:empno/:jobcode/:effdate/status', async (req, res) => {
  const { empno, jobcode, effdate } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE jobhistory
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE empno = $3 AND jobcode = $4 AND effdate = $5::date
       RETURNING empno, jobcode, TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate,
                 salary, deptcode, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, empno, jobcode, effdate]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Job history entry not found.' });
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
// ==========================================
// SALES & SALES DETAILS MODULE ROUTES
// ==========================================

// GET /api/sales - Fetch all sales headers ordered by salesdate DESC, transno DESC
app.get('/api/sales', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT transno,
              TO_CHAR(salesdate, 'YYYY-MM-DD') AS salesdate,
              custno, empno, is_deleted, stamp
       FROM sales
       ORDER BY salesdate DESC, transno DESC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/sales - Create a new sale header
app.post('/api/sales', async (req, res) => {
  const { transno, salesdate, custno, empno, stamp, actor_username } = req.body;
  if (!transno || !salesdate || !custno || !empno) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM sales WHERE LOWER(transno) = LOWER($1)', [transno.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Transaction No. already exists.' });
    }

    const inserted = await client.query(
      `INSERT INTO sales (transno, salesdate, custno, empno, is_deleted, stamp)
       VALUES ($1, $2::date, $3, $4, false, $5)
       RETURNING transno, TO_CHAR(salesdate, 'YYYY-MM-DD') AS salesdate, custno, empno, is_deleted, stamp`,
      [transno.trim(), salesdate, custno.trim(), empno.trim(), stamp || null]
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

// PUT /api/sales/:transno - Update an active sale header
app.put('/api/sales/:transno', async (req, res) => {
  const { transno } = req.params;
  const { salesdate, custno, empno, stamp, actor_username } = req.body;
  if (!salesdate || !custno || !empno) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE sales
       SET salesdate = $1::date,
           custno = $2,
           empno = $3,
           stamp = COALESCE($4, stamp)
       WHERE transno = $5 AND is_deleted = false
       RETURNING transno, TO_CHAR(salesdate, 'YYYY-MM-DD') AS salesdate, custno, empno, is_deleted, stamp`,
      [salesdate, custno.trim(), empno.trim(), stamp || null, transno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active sale not found.' });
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

// PATCH /api/sales/:transno/status - Soft-delete or restore a sale header
app.patch('/api/sales/:transno/status', async (req, res) => {
  const { transno } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE sales
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE transno = $3
       RETURNING transno, TO_CHAR(salesdate, 'YYYY-MM-DD') AS salesdate, custno, empno, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, transno]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Sale not found.' });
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

// GET /api/salesdetails - Fetch all sales line items
app.get('/api/salesdetails', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT transno, prodcode, quantity, is_deleted, stamp
       FROM salesdetail
       ORDER BY transno ASC, prodcode ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/salesdetails - Add a line item (or reactivate an inactive line for same transno+prodcode)
app.post('/api/salesdetails', async (req, res) => {
  const { transno, prodcode, quantity, stamp, actor_username } = req.body;
  const qtyNum = parseFloat(quantity);
  if (!transno || !prodcode || isNaN(qtyNum) || qtyNum < 1) {
    return res.status(400).json({ error: 'All fields required. Quantity must be at least 1.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const existing = await client.query(
      `SELECT is_deleted FROM salesdetail WHERE transno = $1 AND prodcode = $2`,
      [transno.trim(), prodcode.trim()]
    );

    let savedRow;
    if (existing.rows.length > 0) {
      if (!existing.rows[0].is_deleted) {
        await client.query('ROLLBACK');
        return res.status(409).json({ error: 'This product is already on this sale. Edit the existing line.' });
      }
      const reactivated = await client.query(
        `UPDATE salesdetail
         SET quantity = $1, is_deleted = false, stamp = COALESCE($2, stamp)
         WHERE transno = $3 AND prodcode = $4
         RETURNING transno, prodcode, quantity, is_deleted, stamp`,
        [qtyNum, stamp || null, transno.trim(), prodcode.trim()]
      );
      savedRow = reactivated.rows[0];
    } else {
      const inserted = await client.query(
        `INSERT INTO salesdetail (transno, prodcode, quantity, is_deleted, stamp)
         VALUES ($1, $2, $3, false, $4)
         RETURNING transno, prodcode, quantity, is_deleted, stamp`,
        [transno.trim(), prodcode.trim(), qtyNum, stamp || null]
      );
      savedRow = inserted.rows[0];
    }

    await client.query('COMMIT');
    res.status(201).json(savedRow);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// PUT /api/salesdetails/:transno/:prodcode - Update line item quantity
app.put('/api/salesdetails/:transno/:prodcode', async (req, res) => {
  const { transno, prodcode } = req.params;
  const { quantity, stamp, actor_username } = req.body;
  const qtyNum = parseFloat(quantity);
  if (isNaN(qtyNum) || qtyNum < 1) {
    return res.status(400).json({ error: 'Quantity must be at least 1.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE salesdetail
       SET quantity = $1,
           stamp = COALESCE($2, stamp)
       WHERE transno = $3 AND prodcode = $4 AND is_deleted = false
       RETURNING transno, prodcode, quantity, is_deleted, stamp`,
      [qtyNum, stamp || null, transno, prodcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active line item not found.' });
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

// PATCH /api/salesdetails/:transno/:prodcode/status - Soft-delete or restore a line item
app.patch('/api/salesdetails/:transno/:prodcode/status', async (req, res) => {
  const { transno, prodcode } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE salesdetail
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE transno = $3 AND prodcode = $4
       RETURNING transno, prodcode, quantity, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, transno, prodcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Line item not found.' });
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
// ==========================================
// PRODUCTS & PRICE HISTORY MODULE ROUTES
// ==========================================

// GET /api/products - Fetch all products ordered by prodcode
app.get('/api/products', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT prodcode, description, unit, is_deleted, stamp
       FROM product
       ORDER BY prodcode ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/products - Create a new product
app.post('/api/products', async (req, res) => {
  const { prodcode, description, unit, stamp, actor_username } = req.body;
  if (!prodcode || !description || !unit) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const dup = await client.query('SELECT 1 FROM product WHERE LOWER(prodcode) = LOWER($1)', [prodcode.trim()]);
    if (dup.rows.length > 0) {
      await client.query('ROLLBACK');
      return res.status(409).json({ error: 'Product Code already exists.' });
    }

    const inserted = await client.query(
      `INSERT INTO product (prodcode, description, unit, is_deleted, stamp)
       VALUES ($1, $2, $3, false, $4)
       RETURNING prodcode, description, unit, is_deleted, stamp`,
      [prodcode.trim(), description.trim(), unit.trim(), stamp || null]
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

// PUT /api/products/:prodcode - Edit an active product
app.put('/api/products/:prodcode', async (req, res) => {
  const { prodcode } = req.params;
  const { description, unit, stamp, actor_username } = req.body;
  if (!description || !unit) {
    return res.status(400).json({ error: 'All fields are required.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE product
       SET description = $1,
           unit = $2,
           stamp = COALESCE($3, stamp)
       WHERE prodcode = $4 AND is_deleted = false
       RETURNING prodcode, description, unit, is_deleted, stamp`,
      [description.trim(), unit.trim(), stamp || null, prodcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active product not found.' });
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

// PATCH /api/products/:prodcode/status - Soft-delete or restore a product
app.patch('/api/products/:prodcode/status', async (req, res) => {
  const { prodcode } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE product
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE prodcode = $3
       RETURNING prodcode, description, unit, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, prodcode]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Product not found.' });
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

// GET /api/prices - Fetch all price history entries ordered by effdate DESC
app.get('/api/prices', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate, prodcode, unitprice, is_deleted, stamp
       FROM pricehist
       ORDER BY prodcode ASC, effdate DESC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/prices - Add a new price entry (or reactivate a soft-deleted entry for same prodcode+effdate)
app.post('/api/prices', async (req, res) => {
  const { effdate, prodcode, unitprice, stamp, actor_username } = req.body;
  const priceNum = parseFloat(unitprice);
  if (!prodcode || !effdate || isNaN(priceNum) || priceNum < 0) {
    return res.status(400).json({ error: 'All fields are required. Price must be 0 or greater.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const existing = await client.query(
      `SELECT is_deleted FROM pricehist WHERE prodcode = $1 AND effdate = $2::date`,
      [prodcode.trim(), effdate]
    );

    let savedRow;
    if (existing.rows.length > 0) {
      if (!existing.rows[0].is_deleted) {
        await client.query('ROLLBACK');
        return res.status(409).json({ error: 'A price for this product and effective date already exists.' });
      }
      const reactivated = await client.query(
        `UPDATE pricehist
         SET unitprice = $1, is_deleted = false, stamp = COALESCE($2, stamp)
         WHERE prodcode = $3 AND effdate = $4::date
         RETURNING TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate, prodcode, unitprice, is_deleted, stamp`,
        [priceNum, stamp || null, prodcode.trim(), effdate]
      );
      savedRow = reactivated.rows[0];
    } else {
      const inserted = await client.query(
        `INSERT INTO pricehist (effdate, prodcode, unitprice, is_deleted, stamp)
         VALUES ($1::date, $2, $3, false, $4)
         RETURNING TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate, prodcode, unitprice, is_deleted, stamp`,
        [effdate, prodcode.trim(), priceNum, stamp || null]
      );
      savedRow = inserted.rows[0];
    }

    await client.query('COMMIT');
    res.status(201).json(savedRow);
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: err.message });
  } finally {
    client.release();
  }
});

// PUT /api/prices/:prodcode/:effdate - Update unitprice of an active price entry
app.put('/api/prices/:prodcode/:effdate', async (req, res) => {
  const { prodcode, effdate } = req.params;
  const { unitprice, stamp, actor_username } = req.body;
  const priceNum = parseFloat(unitprice);
  if (isNaN(priceNum) || priceNum < 0) {
    return res.status(400).json({ error: 'Price must be 0 or greater.' });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE pricehist
       SET unitprice = $1,
           stamp = COALESCE($2, stamp)
       WHERE prodcode = $3 AND effdate = $4::date AND is_deleted = false
       RETURNING TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate, prodcode, unitprice, is_deleted, stamp`,
      [priceNum, stamp || null, prodcode, effdate]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Active price entry not found.' });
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

// PATCH /api/prices/:prodcode/:effdate/status - Soft-delete or restore a price entry
app.patch('/api/prices/:prodcode/:effdate/status', async (req, res) => {
  const { prodcode, effdate } = req.params;
  const { is_deleted, stamp, actor_username } = req.body;

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query(`SELECT set_config('app.username', $1, true)`, [actor_username || 'system']);

    const updated = await client.query(
      `UPDATE pricehist
       SET is_deleted = $1,
           stamp = COALESCE($2, stamp)
       WHERE prodcode = $3 AND effdate = $4::date
       RETURNING TO_CHAR(effdate, 'YYYY-MM-DD') AS effdate, prodcode, unitprice, is_deleted, stamp`,
      [Boolean(is_deleted), stamp || null, prodcode, effdate]
    );

    if (updated.rows.length === 0) {
      await client.query('ROLLBACK');
      return res.status(404).json({ error: 'Price entry not found.' });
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
app.listen(PORT, async () => {
  await ensureSuperadminPassword();
  console.log(`Hope, Inc. ERP server running at http://localhost:${PORT}`);
});
