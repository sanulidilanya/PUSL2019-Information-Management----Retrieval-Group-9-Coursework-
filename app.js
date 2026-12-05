/**
 * Application entry point (shared template - Member 3).
 * Other members: add your routes in the "MODULE ROUTES" block below, e.g.
 *     app.use('/projects', require('./routes/projects'));      // Member 4
 *     app.use('/proposals', require('./routes/proposals'));    // Member 5
 *     app.use('/payments', require('./routes/payments'));      // Member 6
 */
require('dotenv').config();
const path = require('path');
const express = require('express');
const session = require('express-session');

const app = express();

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

app.use(express.urlencoded({ extended: false }));
app.use(express.static(path.join(__dirname, 'public')));
app.use(session({
  secret: process.env.SESSION_SECRET || 'dev-only-secret',
  resave: false,
  saveUninitialized: false,
  cookie: { httpOnly: true, sameSite: 'lax', maxAge: 2 * 60 * 60 * 1000 }, // 2 hours
}));

// Values available in every EJS view
app.use((req, res, next) => {
  res.locals.currentUser = req.session.user || null;
  res.locals.flash = req.session.flash || null; // one-time message
  delete req.session.flash;
  res.locals.title = 'Home';
  next();
});

app.get('/', (req, res) => res.render('index'));

// ------------------------------ MODULE ROUTES ------------------------------
app.use('/', require('./routes/auth'));                      // register / login / logout
app.use('/profile', require('./routes/profile'));            // freelancer + client profiles
app.use('/skills', require('./routes/skills'));              // freelancer AI skills
app.use('/services', require('./routes/services'));          // freelancer AI services
app.use('/freelancers', require('./routes/freelancers'));    // browse freelancers
// ---------------------------------------------------------------------------

app.use((req, res) => res.status(404).render('error', { title: 'Not found', message: 'Page not found.' }));

// Last-resort error handler: log details on the server, show a friendly page to the user.
// eslint-disable-next-line no-unused-vars
app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).render('error', { title: 'Error', message: 'Something went wrong. Please try again.' });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`AI Freelance Hub running at http://localhost:${PORT}`));
