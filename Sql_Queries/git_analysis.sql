
-- USE linkedin_job_analysis;

-- 1. List all tables in the project

-- 2. Verify the row count of each expected table
-- SELECT 'companies' AS table_name, COUNT(*) AS total_rows
-- FROM companies

-- UNION ALL

-- SELECT 'postings', COUNT(*) FROM postings

-- UNION ALL

-- SELECT 'benefits', COUNT(*) FROM benefits

-- UNION ALL

-- SELECT 'company_industries', COUNT(*) FROM company_industries

-- UNION ALL

-- SELECT 'company_specialities', COUNT(*) FROM company_specialities

-- UNION ALL

-- SELECT 'employee_counts', COUNT(*) FROM employee_counts

-- UNION ALL

-- SELECT 'industries', COUNT(*) FROM industries

-- UNION ALL

-- SELECT 'job_industries', COUNT(*) FROM job_industries

-- UNION ALL

-- SELECT 'job_skills', COUNT(*) FROM job_skills

-- UNION ALL

-- SELECT 'salaries', COUNT(*) FROM salaries

-- UNION ALL

-- SELECT 'skills', COUNT(*) FROM skills;


-- SELECT p.job_id, p.company_id, p.company_name
-- FROM postings p
-- LEFT JOIN companies c
--     ON p.company_id = c.company_id
-- WHERE p.company_id IS NOT NULL
--   AND c.company_id IS NULL;


-- SELECT js.*
-- FROM job_skills js
-- LEFT JOIN postings p
--     ON js.job_id = p.job_id
-- WHERE p.job_id IS NULL
-- LIMIT 20;

-- SELECT ji.*
-- FROM job_industries ji
-- LEFT JOIN postings p
--     ON ji.job_id = p.job_id
-- WHERE p.job_id IS NULL
-- LIMIT 20;


-- SELECT ji.industry_id, COUNT(*) AS occurrences
-- FROM job_industries ji
-- LEFT JOIN industries i
--     ON ji.industry_id = i.industry_id
-- WHERE i.industry_id IS NULL
-- GROUP BY ji.industry_id
-- ORDER BY occurrences DESC
-- LIMIT 20;


-- SELECT
--     MIN(job_id) AS min_job_id,
--     MAX(job_id) AS max_job_id,
--     COUNT(*) AS total_rows
-- FROM postings;

-- SELECT
--     MIN(job_id) AS min_job_id,
--     MAX(job_id) AS max_job_id,
--     COUNT(*) AS total_rows
-- FROM job_industries;

-- SELECT salary_id, max_salary, med_salary, min_salary
-- FROM salaries
-- WHERE max_salary = '0'
--    OR med_salary = '0'
--    OR min_salary = '0'
--    OR TRIM(max_salary) = ''
--    OR TRIM(med_salary) = ''
--    OR TRIM(min_salary) = '';

-- SELECT salary_id, max_salary, med_salary, min_salary
-- FROM salaries
-- WHERE
--     (max_salary IS NOT NULL
--      AND TRIM(max_salary) <> ''
--      AND TRIM(max_salary) NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$')
--  OR (med_salary IS NOT NULL
--      AND TRIM(med_salary) <> ''
--      AND TRIM(med_salary) NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$')
--  OR (min_salary IS NOT NULL
--      AND TRIM(min_salary) <> ''
--      AND TRIM(min_salary) NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$');

-- ALTER TABLE salaries
--     MODIFY max_salary DECIMAL(15,2) NULL,
--     MODIFY med_salary DECIMAL(15,2) NULL,
--     MODIFY min_salary DECIMAL(15,2) NULL;
-- SELECT salary_id, max_salary, med_salary, min_salary
-- FROM salaries
-- WHERE max_salary = ''
--    OR med_salary = ''
--    OR min_salary = ''
--    OR max_salary = '0'
--    OR med_salary = '0'
--    OR min_salary = '0';
--    
--    UPDATE salaries
-- SET
--     max_salary = NULLIF(TRIM(max_salary), ''),
--     med_salary = NULLIF(TRIM(med_salary), ''),
--     min_salary = NULLIF(TRIM(min_salary), '');

-- ALTER TABLE salaries
--     MODIFY max_salary DECIMAL(15,2) NULL,
--     MODIFY med_salary DECIMAL(15,2) NULL,
--     MODIFY min_salary DECIMAL(15,2) NULL;
--     
--     DESCRIBE salaries;

-- USE linkedin_job_analysis;

-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME,
--     COLUMN_TYPE,
--     IS_NULLABLE,
--     COLUMN_KEY
-- FROM INFORMATION_SCHEMA.COLUMNS
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND (
--       (TABLE_NAME = 'companies' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'postings' AND COLUMN_NAME IN ('job_id', 'company_id'))
--       OR (TABLE_NAME = 'skills' AND COLUMN_NAME = 'skill_abr')
--       OR (TABLE_NAME = 'job_skills' AND COLUMN_NAME IN ('job_id', 'skill_abr'))
--       OR (TABLE_NAME = 'industries' AND COLUMN_NAME = 'industry_id')
--       OR (TABLE_NAME = 'job_industries' AND COLUMN_NAME IN ('job_id', 'industry_id'))
--       OR (TABLE_NAME = 'salaries' AND COLUMN_NAME IN ('salary_id', 'job_id'))
--       OR (TABLE_NAME = 'benefits' AND COLUMN_NAME = 'job_id')
--       OR (TABLE_NAME = 'company_industries' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'company_specialities' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'employee_counts' AND COLUMN_NAME = 'company_id')
--   )
-- ORDER BY TABLE_NAME, COLUMN_NAME;
--     


-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME,
--     COLUMN_TYPE,
--     IS_NULLABLE,
--     COLUMN_KEY
-- FROM INFORMATION_SCHEMA.COLUMNS
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND TABLE_NAME IN (
--       'companies', 'postings', 'benefits', 'salaries',
--       'skills', 'job_skills', 'industries', 'job_industries',
--       'company_industries', 'company_specialities', 'employee_counts'
--   )
--   AND COLUMN_NAME IN (
--       'company_id', 'job_id', 'salary_id',
--       'skill_abr', 'industry_id'
--   )
-- ORDER BY TABLE_NAME, COLUMN_NAME;

-- USE linkedin_job_analysis;

-- -- Check duplicate company IDs
-- SELECT company_id, COUNT(*) AS occurrences
-- FROM companies
-- GROUP BY company_id
-- HAVING COUNT(*) > 1;

-- -- Check duplicate job IDs
-- SELECT job_id, COUNT(*) AS occurrences
-- FROM postings
-- GROUP BY job_id
-- HAVING COUNT(*) > 1;

-- -- Check duplicate skill codes
-- SELECT skill_abr, COUNT(*) AS occurrences
-- FROM skills
-- GROUP BY skill_abr
-- HAVING COUNT(*) > 1;

-- -- Check duplicate industry IDs
-- SELECT industry_id, COUNT(*) AS occurrences
-- FROM industries
-- GROUP BY industry_id
-- HAVING COUNT(*) > 1;

-- Duplicate job-skill combinations
-- SELECT job_id, skill_abr, COUNT(*) AS occurrences
-- FROM job_skills
-- GROUP BY job_id, skill_abr
-- HAVING COUNT(*) > 1;

-- -- Duplicate job-industry combinations
-- SELECT job_id, industry_id, COUNT(*) AS occurrences
-- FROM job_industries
-- GROUP BY job_id, industry_id
-- HAVING COUNT(*) > 1;

USE linkedin_job_analysis;

-- ALTER TABLE companies
-- ADD PRIMARY KEY (company_id);

-- ALTER TABLE postings
-- ADD PRIMARY KEY (job_id);

-- ALTER TABLE skills
-- MODIFY skill_abr VARCHAR(50) NOT NULL,
-- ADD PRIMARY KEY (skill_abr);

-- ALTER TABLE industries
-- ADD PRIMARY KEY (industry_id);

-- ALTER TABLE job_skills
-- MODIFY skill_abr VARCHAR(50) NOT NULL,
-- ADD PRIMARY KEY (job_id, skill_abr);

-- ALTER TABLE job_industries
-- ADD PRIMARY KEY (job_id, industry_id);

-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME,
--     CONSTRAINT_NAME
-- FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND CONSTRAINT_NAME = 'PRIMARY'
-- ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- SELECT
--     'salaries' AS table_name,
--     COUNT(*) AS total_rows,
--     COUNT(DISTINCT salary_id) AS unique_ids,
--     SUM(salary_id IS NULL) AS missing_ids
-- FROM salaries

-- UNION ALL

-- SELECT
--     'benefits',
--     COUNT(*),
--     COUNT(DISTINCT job_id),
--     SUM(job_id IS NULL)
-- FROM benefits;

-- ALTER TABLE salaries
-- ADD PRIMARY KEY (salary_id);

-- SELECT company_id, industry, COUNT(*) AS occurrences
-- FROM company_industries
-- GROUP BY company_id, industry
-- HAVING COUNT(*) > 1;

-- SELECT company_id, speciality, COUNT(*) AS occurrences
-- FROM company_specialities
-- GROUP BY company_id, speciality
-- HAVING COUNT(*) > 1;

-- SELECT company_id, time_recorded, COUNT(*) AS occurrences
-- FROM employee_counts
-- GROUP BY company_id, time_recorded
-- HAVING COUNT(*) > 1;


-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME,
--     COLUMN_TYPE,
--     IS_NULLABLE,
--     COLUMN_KEY
-- FROM INFORMATION_SCHEMA.COLUMNS
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND TABLE_NAME IN (
--       'company_industries',
--       'company_specialities',
--       'employee_counts',
--       'benefits'
--   )
-- ORDER BY TABLE_NAME, ORDINAL_POSITION;


-- SELECT
--     SUM(company_id IS NULL) AS null_company_ids
-- FROM company_industries;

-- SELECT
--     SUM(company_id IS NULL OR speciality IS NULL) AS incomplete_rows
-- FROM company_specialities;

-- SELECT
--     SUM(company_id IS NULL OR time_recorded IS NULL) AS incomplete_rows
-- FROM employee_counts;

-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME
-- FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND CONSTRAINT_NAME = 'PRIMARY'
-- ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- SELECT
--     TABLE_NAME,
--     COLUMN_NAME,
--     COLUMN_TYPE,
--     COLUMN_KEY
-- FROM INFORMATION_SCHEMA.COLUMNS
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND (
--       (TABLE_NAME = 'companies' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'postings' AND COLUMN_NAME IN ('job_id', 'company_id'))
--       OR (TABLE_NAME = 'salaries' AND COLUMN_NAME IN ('salary_id', 'job_id'))
--       OR (TABLE_NAME = 'company_industries' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'company_specialities' AND COLUMN_NAME = 'company_id')
--       OR (TABLE_NAME = 'employee_counts' AND COLUMN_NAME = 'company_id')
--   )
-- ORDER BY TABLE_NAME, COLUMN_NAME;

-- ALTER TABLE company_industries
-- MODIFY company_id BIGINT;
-- ALTER TABLE company_specialities
-- MODIFY company_id BIGINT;

-- ALTER TABLE employee_counts
-- MODIFY company_id BIGINT;

-- SELECT
--     TABLE_NAME,
--     COLUMN_TYPE
-- FROM INFORMATION_SCHEMA.COLUMNS
-- WHERE TABLE_SCHEMA = 'linkedin_job_analysis'
--   AND COLUMN_NAME = 'company_id'
--   AND TABLE_NAME IN (
--       'companies',
--       'postings',
--       'company_industries',
--       'company_specialities',
--       'employee_counts'
--   )
-- ORDER BY TABLE_NAME;

-- SELECT
--     p.job_id,
--     p.company_id,
--     p.company_name
-- FROM postings p
-- LEFT JOIN companies c
--     ON p.company_id = c.company_id
-- WHERE p.company_id IS NOT NULL
--   AND c.company_id IS NULL;

-- SELECT *
-- FROM companies
-- WHERE company_id = 23729571;

SELECT job_id, company_id, company_name, title
FROM postings
WHERE job_id = 3708903045;