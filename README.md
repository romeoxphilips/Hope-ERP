# HOPE, Inc. — Enterprise Resource Planning (ERP) System

A full-stack Enterprise Resource Planning (ERP) web application built with **Node.js**, **Express**, **PostgreSQL**, and vanilla **HTML/CSS/JavaScript**. The system supports role-based access control (Superadmin, Admin, User), granular per-action module permissions, soft-delete/restore workflows, and database-level audit logging via PostgreSQL session variables (`app.username`).

---

## Tech Stack

- **Backend:** Node.js, Express (`express`), `bcrypt` (password hashing), `dotenv`
- **Database:** PostgreSQL (`pg` connection pool) with trigger-based audit tracking
- **Frontend:** Single-page interface (`public/index.html`) with live REST API synchronization

---

## Core Modules

1. **Authentication & User Management**
   - Self-registration with `pending` approval workflow
   - `bcrypt` password hashing and account status enforcement (`active`, `pending`, `blocked`, `disapproved`)
   - Role hierarchy (`Superadmin`, `Admin`, `User`) with granular per-action rights assignment across modules
2. **Customer Management**
   - Full CRUD, search/filtering, soft delete, and Superadmin/Admin restore
3. **Product & Price History Management**
   - Product catalog CRUD with effective-dated price history (`pricehist`) and automatic current/as-of-date unit price lookup
4. **Human Resources (HR)**
   - Departments, Jobs, Employees (including separation dates), and Employee Job History timelines
5. **Sales & Sales Details**
   - Transaction headers (`sales`) and product line items (`salesdetail`) with automatic unit price resolution as of the transaction date and dynamic line/grand totals
6. **Reports**
   - 7 permission-gated reports with date-range filters, Top-N limits, and Print / Save as PDF support:
     - Top Customers
     - Product Master List
     - Top Products
     - Active Employees
     - All Employees
     - Employee Job History
     - Top Sales

---

## Prerequisites

- **Node.js** (v18 or higher recommended)
- **PostgreSQL** (v14 or higher) with `psql` CLI or **pgAdmin 4**

---

## Setup & Installation

### 1. Clone the Repository & Install Dependencies

```bash
git clone https://github.com/romeoxphilips/Hope-ERP
cd hope-erp
npm install

## Local Setup
Run `node server.js` and open http://localhost:3000.

## Database Setup (PostgreSQL)
1. Ensure the PostgreSQL service is running on port `5432`.
2. Create the database: `psql -U postgres -d postgres -c "CREATE DATABASE hopedb;"`
3. Restore the schema and seed data: `psql -U postgres -d hopedb -f hopedb_backup.sql`

## Authentication (Google OAuth 2.0)
- Copy `.env.example` to `.env` and supply a valid `GOOGLE_CLIENT_ID` and `JWT_SECRET`.
- Always access the application at `http://localhost:3000` (rather than `127.0.0.1:3000`) so the origin matches the authorized JavaScript origin configured in Google Cloud Console.

## Authentication (Google OAuth 2.0)
- Copy .env.example to .env and add your GOOGLE_CLIENT_ID and JWT_SECRET.
- Always open http://localhost:3000 (not 127.0.0.1:3000) to match Google Cloud Console.

## Pre-Demo Verification Checklist
1. Verify the PostgreSQL service is active on port `5432`.
2. Confirm all 7 environment variables are present in `.env`.
3. Start the backend server with `node server.js`.
4. Open `http://localhost:3000` and test Google OAuth login.
