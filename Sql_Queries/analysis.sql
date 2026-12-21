-- USE linkedin_job_analysis;
-- show tables;
-- describe job_industries;
-- select * from job_industries;


DESCRIBE companies;
DESCRIBE postings;
DESCRIBE benefits;
DESCRIBE company_industries;
DESCRIBE company_specialities;
DESCRIBE employee_counts;
DESCRIBE industries;
DESCRIBE job_industries;
DESCRIBE job_skills;
DESCRIBE salaries;
DESCRIBE skills;


-- SELECT
--     COUNT(*) AS total_rows,
--     COUNT(DISTINCT company_id) AS distinct_company_ids,
--     SUM(company_id IS NULL) AS missing_company_ids
-- FROM companies;

-- SELECT
--     COUNT(*) AS total_rows,
--     COUNT(DISTINCT job_id) AS distinct_job_ids,
--     SUM(job_id IS NULL) AS missing_job_ids
-- FROM postings;


-- USE linkedin_job_analysis;

-- Check whether each job references an existing company
-- SELECT COUNT(*) AS unmatched_company_ids
-- FROM postings p
-- LEFT JOIN companies c
--     ON p.company_id = c.company_id
-- WHERE p.company_id IS NOT NULL
--   AND c.company_id IS NULL; 

-- Job skills
-- SELECT COUNT(*) AS unmatched_job_skill_ids
-- FROM job_skills js
-- LEFT JOIN postings p ON js.job_id = p.job_id
-- WHERE p.job_id IS NULL;

-- Job industries
-- SELECT COUNT(*) AS unmatched_job_industry_ids
-- FROM job_industries ji
-- LEFT JOIN postings p ON ji.job_id = p.job_id
-- WHERE p.job_id IS NULL;

-- Company industries
-- SELECT COUNT(*) AS unmatched_company_industry_ids
-- FROM company_industries ci
-- LEFT JOIN companies c ON ci.company_id = c.company_id
-- WHERE c.company_id IS NULL;