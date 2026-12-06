const express = require('express');
const router = express.Router();
const { sql, poolPromise } = require('../db');

// 1. Browse & Filter AI Projects (GET /projects)
router.get('/', async (req, res) => {
    try {
        const { category_id, status } = req.query;
        const pool = await poolPromise;

        let query = `
            SELECT DISTINCT p.project_id, p.project_title, p.project_description,
                   p.project_status, p.budget_min, p.budget_max, p.deadline, p.posted_at,
                   c.organization_name, c.client_type
            FROM dbo.Project p
            INNER JOIN dbo.Client c ON p.client_id = c.client_id
            LEFT JOIN dbo.ProjectRequirement pr ON p.project_id = pr.project_id
            LEFT JOIN dbo.AISkill s ON pr.skill_id = s.skill_id
            WHERE 1=1
        `;

        const request = pool.request();
        if (category_id) {
            query += ` AND s.cat_id = @category_id`;
            request.input('category_id', sql.Int, category_id);
        }
        if (status) {
            query += ` AND p.project_status = @status`;
            request.input('status', sql.NVarChar(20), status);
        }
        query += ` ORDER BY p.posted_at DESC`;

        const projectsResult = await request.query(query);
        const categoriesResult = await pool.request().query('SELECT category_id, category_name FROM dbo.AICategory');

        
        const skillsMapResult = await pool.request().query(`
            SELECT pr.project_id, s.skill_name, pr.requirement_level, pr.minimum_proficiency
            FROM dbo.ProjectRequirement pr
            INNER JOIN dbo.AISkill s ON pr.skill_id = s.skill_id
        `);

        const skillsByProject = {};
        for (const row of skillsMapResult.recordset) {
            if (!skillsByProject[row.project_id]) {
                skillsByProject[row.project_id] = [];
            }
            skillsByProject[row.project_id].push(row);
        }

        res.render('browse-projects', {
            projects: projectsResult.recordset,
            categories: categoriesResult.recordset,
            skillsByProject,
            selectedCategory: category_id || '',
            selectedStatus: status || ''
        });
    } catch (err) {
        res.status(500).send('Error loading projects: ' + err.message);
    }
});


router.get('/new', async (req, res) => {
    try {
        const pool = await poolPromise;
        const skills = await pool.request().query('SELECT skill_id, skill_name FROM dbo.AISkill');
        const clients = await pool.request().query(`
            SELECT c.client_id, c.client_type, c.organization_name, u.f_name, u.l_name
            FROM dbo.Client c
            INNER JOIN dbo.UserAccount u ON c.client_id = u.user_id
        `);

        res.render('post-project', {
            skills: skills.recordset,
            clients: clients.recordset
        });
    } catch (err) {
        res.status(500).send('Error loading form: ' + err.message);
    }
});


router.post('/new', async (req, res) => {
    const {
        client_id, project_title, project_description,
        budget_min, budget_max, deadline, project_status,
        skill_ids, requirement_level, minimum_proficiency
    } = req.body;

    const pool = await poolPromise;
    const transaction = new sql.Transaction(pool);

    try {
        await transaction.begin();

        const projectResult = await new sql.Request(transaction)
            .input('client_id', sql.BigInt, client_id)
            .input('project_title', sql.NVarChar(200), project_title)
            .input('project_description', sql.NVarChar(sql.MAX), project_description)
            .input('project_status', sql.NVarChar(20), project_status || 'OPEN')
            .input('budget_min', sql.Decimal(12, 2), budget_min || null)
            .input('budget_max', sql.Decimal(12, 2), budget_max || null)
            .input('deadline', sql.Date, deadline || null)
            .query(`
                INSERT INTO dbo.Project (client_id, project_title, project_description, project_status, budget_min, budget_max, deadline)
                OUTPUT INSERTED.project_id
                VALUES (@client_id, @project_title, @project_description, @project_status, @budget_min, @budget_max, @deadline)
            `);

        const newProjectId = projectResult.recordset[0].project_id;

        const skillsArray = Array.isArray(skill_ids) ? skill_ids : (skill_ids ? [skill_ids] : []);
        for (const sId of skillsArray) {
            await new sql.Request(transaction)
                .input('project_id', sql.BigInt, newProjectId)
                .input('skill_id', sql.Int, sId)
                .input('requirement_level', sql.NVarChar(100), requirement_level || 'MUST_HAVE')
                .input('minimum_proficiency', sql.NVarChar(100), minimum_proficiency || 'INTERMEDIATE')
                .query(`
                    INSERT INTO dbo.ProjectRequirement (project_id, skill_id, requirement_level, minimum_proficiency)
                    VALUES (@project_id, @skill_id, @requirement_level, @minimum_proficiency)
                `);
        }

        await transaction.commit();
        res.redirect('/projects');
    } catch (err) {
        await transaction.rollback();
        res.status(500).send('Error saving project: ' + err.message);
    }
});


router.post('/:id/status', async (req, res) => {
    try {
        const { id } = req.params;
        const { project_status } = req.body;
        const pool = await poolPromise;

        await pool.request()
            .input('project_id', sql.BigInt, id)
            .input('project_status', sql.NVarChar(20), project_status)
            .query('UPDATE dbo.Project SET project_status = @project_status WHERE project_id = @project_id');

        res.redirect('/projects');
    } catch (err) {
        res.status(500).send('Error updating status: ' + err.message);
    }
});

module.exports = router;