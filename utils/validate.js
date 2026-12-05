/** Small server-side validation helpers (never trust the browser). */
const clean = (v) => (typeof v === 'string' ? v.trim() : '');
const isEmail = (v) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v);
const isPhone = (v) => /^\+?[0-9 ]{9,15}$/.test(v);
const isUrl = (v) => /^https?:\/\/[^\s]+\.[^\s]+$/i.test(v);
const isMoney = (v) => /^\d+(\.\d{1,2})?$/.test(String(v));
/** Empty string -> null so optional columns store NULL instead of ''. */
const orNull = (v) => (clean(v) === '' ? null : clean(v));

module.exports = { clean, isEmail, isPhone, isUrl, isMoney, orNull };
