/** Route guards used by every module: requireLogin / requireRole('freelancer'|'client'). */

function requireLogin(req, res, next) {
  if (!req.session.user) {
    req.session.flash = { type: 'error', text: 'Please log in to continue.' };
    return res.redirect('/login');
  }
  next();
}

function requireRole(role) {
  return (req, res, next) => {
    if (!req.session.user) {
      req.session.flash = { type: 'error', text: 'Please log in to continue.' };
      return res.redirect('/login');
    }
    if (req.session.user.role !== role) {
      return res.status(403).render('error', { title: 'Not allowed', message: `This page is only available to ${role}s.` });
    }
    next();
  };
}

module.exports = { requireLogin, requireRole };
