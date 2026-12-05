# AI Freelance Hub - PUSL2019 (Member 3 starter)

Node.js + Express + EJS + SQL Server (`mssql`). Member 3 owns: shared layout / DB connection,
register + login, profiles, AI skills and AI services.

## 1. Folder structure
```
ai-freelance-platform/
├─ app.js                    entry point; MODULE ROUTES block where Members 4-6 mount their routes
├─ config/db.js              ONE shared connection pool + query() / withTransaction() helpers
├─ config/constants.js       dropdown values (must match your CHECK constraints)
├─ middleware/auth.js        requireLogin, requireRole('freelancer'|'client')
├─ utils/validate.js         server-side validation helpers
├─ routes/auth.js            register, login, logout            -> UserAccount, Freelancer, Client
├─ routes/profile.js         view/edit profile                  -> UserAccount, Freelancer, Client (+ skills/services summary)
├─ routes/skills.js          manage skills (multi-select)       -> AISkill, AICategory, FreelancerSkill
├─ routes/services.js        manage services (multi-select)     -> AIService, AICategory, FreelancerService
├─ routes/freelancers.js     browse + filter by skill, detail   -> Freelancer, FreelancerSkill, FreelancerService
├─ views/                    EJS pages; partials/header.ejs + footer.ejs = shared template
├─ public/css/style.css      shared stylesheet
├─ tools/reset_demo_passwords.js   gives all 20 seeded users a real bcrypt password
└─ sql/member3_report_queries.sql  queries for the Section 2 screenshots
```

## 2. Setup (once)
1. Install Node.js LTS, then in this folder: `npm install`
2. Copy `.env.example` to `.env` and fill it in. Never commit `.env`.
3. SQL Server must accept a **SQL login** (SSMS: server Properties > Security > "SQL Server and Windows Authentication mode", restart the service).
   ```sql
   CREATE LOGIN webapp WITH PASSWORD = 'ChangeMe#123', CHECK_POLICY = OFF;
   USE AIFreelancerPlatform;                      -- your database name
   CREATE USER webapp FOR LOGIN webapp;
   ALTER ROLE db_datareader ADD MEMBER webapp;
   ALTER ROLE db_datawriter ADD MEMBER webapp;
   ```
4. SQL Server Configuration Manager: enable **TCP/IP** for your instance (and start the **SQL Server Browser** service if you use a named instance like SQLEXPRESS), then restart SQL Server.
5. `npm run seed:passwords` (all seeded users get password `Demo@1234`), then `npm start` and open http://localhost:3000

## 3. Check against YOUR schema before running
The code was written from your insert screenshots. Confirm these against your CREATE TABLE script:
- `UserAccount.created_at`, `Client` and `Freelancer` NOT NULL columns, and the allowed values for
  `availability_status` and `proficiency_level` (edit `config/constants.js` if different).
- `ck_Client_SubtypeAttributes`: the app sets organization_name AND website_url to NULL for Individual clients (your seed row 17 does the same).
- `STRING_AGG` (freelancer list) needs SQL Server 2017+.

## 4. Page -> table map (use in the report, Section 4)
| Page | Reads | Writes |
|---|---|---|
| /register | UserAccount (email check) | UserAccount, Freelancer or Client (one transaction) |
| /login | UserAccount, Freelancer, Client | - |
| /profile | UserAccount, Freelancer/Client, FreelancerSkill, FreelancerService | UserAccount, Freelancer/Client |
| /skills | AISkill, AICategory, FreelancerSkill | FreelancerSkill |
| /services | AIService, AICategory, FreelancerService | FreelancerService |
| /freelancers, /freelancers/:id | Freelancer, FreelancerSkill, AISkill, AICategory, FreelancerService, AIService | - |

## 5. Demo script (about 2.5 min)
1. Register a new freelancer (show validation error first, e.g. short password), then log in.
2. Edit profile (title, bio, availability).
3. /skills: tick 3 skills with different proficiency, save. /services: tick 2, set rates, save.
4. Switch to SSMS: `SELECT * FROM dbo.FreelancerSkill WHERE freelancer_id = <new id>` shows the new rows.
5. Log in as a client (e.g. `ops@lankafintech.lk`) and browse /freelancers filtered by skill.

## 6. Section 4 (Architecture) outline
Three-tier layout (browser/EJS views -> Express routes + middleware -> SQL Server) | folder structure | page-to-table map |
authentication flow (bcrypt hash, session, role guard, session regeneration) | security (parameterised queries, server-side validation,
output escaping, generic login error) | data integrity (transactions, UNIQUE/CHECK handling, subtype rule) | screenshots of each page.
Declare any AI assistance (assignment brief categories A1-A9) and reference any outside code, per the brief.

## 7. Git habit (Individual Contribution evidence)
Commit small and often with clear messages, e.g. `feat: shared layout and db connection`, `feat: registration with transaction`,
`feat: skill multi-select`, `docs: member3 report queries`. Push after every working step.
