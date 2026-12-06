const express = require('express');
const app = express();
const projectRoutes = require('./routes/projects');

app.set('view engine', 'ejs');
app.use(express.urlencoded({ extended: true }));
app.use(express.static('public'));

app.get('/', (req, res) => {
    res.redirect('/projects');
});

app.use('/projects', projectRoutes);

app.listen(3000, () => {
    console.log('Server running on http://localhost:3000/projects');
});