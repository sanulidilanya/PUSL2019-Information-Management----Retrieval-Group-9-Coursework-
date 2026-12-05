/**
 * Shared database connection (Member 3) - every module imports from here.
 *
 *   const { query, withTransaction } = require('../config/db');
 *   const rows = await query('SELECT * FROM dbo.AISkill WHERE skill_id = @id', { id: 3 });
 *
 * ALWAYS pass user input through the params object (@name placeholders).
 * Never build SQL by concatenating strings: that is how SQL injection happens.
 */
require('dotenv').config();
const sql = require('mssql');

const config = {
  server: process.env.DB_SERVER || 'localhost',
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  options: {
    encrypt: false,                // local development server
    trustServerCertificate: true,
    ...(process.env.DB_INSTANCE ? { instanceName: process.env.DB_INSTANCE } : {}),
  },
  pool: { max: 10, min: 0, idleTimeoutMillis: 30000 },
};
// A named instance (SQLEXPRESS) is located through SQL Browser, so no port is set for it.
if (!process.env.DB_INSTANCE && process.env.DB_PORT) {
  config.port = parseInt(process.env.DB_PORT, 10);
}

let poolPromise = null;

/** One shared connection pool for the whole app (created on first use). */
function getPool() {
  if (!poolPromise) {
    poolPromise = new sql.ConnectionPool(config).connect().catch((err) => {
      poolPromise = null; // allow a retry on the next request
      throw err;
    });
  }
  return poolPromise;
}

/**
 * Run one parameterised statement and return the rows (recordset).
 * @param {string} text   T-SQL with @placeholders
 * @param {object} params { placeholderName: value }
 * @param {object} [tx]   optional transaction from withTransaction()
 */
async function query(text, params = {}, tx = null) {
  const request = tx ? new sql.Request(tx) : (await getPool()).request();
  for (const [name, value] of Object.entries(params)) {
    request.input(name, value);
  }
  const result = await request.query(text);
  return result.recordset || [];
}

/** Run several statements atomically: all succeed or none are saved. */
async function withTransaction(work) {
  const tx = new sql.Transaction(await getPool());
  await tx.begin();
  try {
    const result = await work(tx);
    await tx.commit();
    return result;
  } catch (err) {
    try { await tx.rollback(); } catch (_) { /* already rolled back */ }
    throw err;
  }
}

/** True when SQL Server rejected the statement for a UNIQUE/PK duplicate. */
const isDuplicateKey = (err) => err && (err.number === 2627 || err.number === 2601);
/** True when a CHECK / FOREIGN KEY constraint rejected the statement. */
const isConstraintError = (err) => err && (err.number === 547);

module.exports = { sql, getPool, query, withTransaction, isDuplicateKey, isConstraintError };
