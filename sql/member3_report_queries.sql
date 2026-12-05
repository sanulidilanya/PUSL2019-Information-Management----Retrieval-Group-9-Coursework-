-- ============================================================================
-- Member 3 - queries for the Section 2 screenshots (one per table, >= 10 rows)
-- Run each block, then screenshot the query AND the result grid together.
-- ============================================================================
USE AIFreelancerPlatform;   -- <- use the exact name of your database
GO

SELECT * FROM dbo.UserAccount       ORDER BY user_id;
SELECT * FROM dbo.Freelancer        ORDER BY freelancer_id;
SELECT * FROM dbo.Client            ORDER BY client_id;      -- note: organization_name / website_url are NULL for Individual clients (ck_Client_SubtypeAttributes)
SELECT * FROM dbo.AICategory        ORDER BY category_id;
SELECT * FROM dbo.AISkill           ORDER BY skill_id;
SELECT * FROM dbo.AIService         ORDER BY service_id;
SELECT * FROM dbo.FreelancerSkill   ORDER BY freelancer_id, skill_id;
SELECT * FROM dbo.FreelancerService ORDER BY freelancer_id, service_id;

-- Row counts for all eight tables in one result (good summary screenshot)
SELECT 'UserAccount' AS table_name, COUNT(*) AS row_count FROM dbo.UserAccount UNION ALL
SELECT 'Freelancer',        COUNT(*) FROM dbo.Freelancer        UNION ALL
SELECT 'Client',            COUNT(*) FROM dbo.Client            UNION ALL
SELECT 'AICategory',        COUNT(*) FROM dbo.AICategory        UNION ALL
SELECT 'AISkill',           COUNT(*) FROM dbo.AISkill           UNION ALL
SELECT 'AIService',         COUNT(*) FROM dbo.AIService         UNION ALL
SELECT 'FreelancerSkill',   COUNT(*) FROM dbo.FreelancerSkill   UNION ALL
SELECT 'FreelancerService', COUNT(*) FROM dbo.FreelancerService;

-- Integrity proof: every Freelancer/Client row has a matching UserAccount (should return 0 rows)
SELECT f.freelancer_id FROM dbo.Freelancer f LEFT JOIN dbo.UserAccount u ON u.user_id = f.freelancer_id WHERE u.user_id IS NULL;
SELECT c.client_id     FROM dbo.Client c     LEFT JOIN dbo.UserAccount u ON u.user_id = c.client_id     WHERE u.user_id IS NULL;

-- Demo query used by the web app: a freelancer's skills with category
SELECT f.display_name, c.category_name, s.skill_name, fs.proficiency_level, fs.years_experience
FROM dbo.FreelancerSkill fs
JOIN dbo.Freelancer f ON f.freelancer_id = fs.freelancer_id
JOIN dbo.AISkill    s ON s.skill_id      = fs.skill_id
JOIN dbo.AICategory c ON c.category_id   = s.category_id
ORDER BY f.display_name, s.skill_name;
