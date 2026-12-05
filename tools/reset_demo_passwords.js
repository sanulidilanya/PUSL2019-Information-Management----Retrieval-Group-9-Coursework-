/**
 * One-off helper: gives every seeded account a REAL bcrypt hash of one demo password,
 * so you can log in as any of the 20 sample users (e.g. kasun.perera@aihub.lk).
 *
 *   npm run seed:passwords            -> password becomes Demo@1234
 *   node tools/reset_demo_passwords.js MyOwnPass#1
 *
 * Only use this on your local development database.
 */
require('dotenv').config();
const bcrypt = require('bcryptjs');
const { query, getPool } = require('../config/db');

(async () => {
  const password = process.argv[2] || 'Demo@1234';
  const hash = await bcrypt.hash(password, 10);
  await query('UPDATE dbo.UserAccount SET password_hash = @hash', { hash });
  console.log(`All UserAccount passwords are now: ${password}`);
  await (await getPool()).close();
})().catch((err) => { console.error('Failed:', err.message); process.exit(1); });
