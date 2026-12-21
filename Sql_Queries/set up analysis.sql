-- CREATE DATABASE linkedin_job_analysis
-- USE linkedin_job_analysis;
-- SHOW  tables ;


-- ==================================================
-- LINKEDIN JOB MARKET ANALYSIS
-- TABLE 1: COMPANIES
-- ==================================================

-- USE linkedin_job_analysis;

-- CREATE TABLE IF NOT EXISTS companies (
--     company_id BIGINT NULL,
--     name VARCHAR(255),
--     description TEXT,
--     company_size VARCHAR(100),
--     state VARCHAR(100),
--     country VARCHAR(100),
--     city VARCHAR(100),
--     zip_code VARCHAR(30),
--     address TEXT,
--     url TEXT
-- );

-- Verify the table structure
-- DESCRIBE companies;

-- Check that the table is empty before importing
-- SELECT COUNT(*) AS total_rows
-- FROM companies;
-- SELECT COUNT(*) AS current_rows
-- FROM companies;
-- USE linkedin_job_analysis;

-- ALTER TABLE companies
-- MODIFY COLUMN zip_code VARCHAR(100) NULL;
-- SELECT COUNT(*) AS current_rows
-- FROM companies;
-- TRUNCATE TABLE companies;

-- USE linkedin_job_analysis;

-- ALTER TABLE companies
--     MODIFY COLUMN city VARCHAR(255) NULL,
--     MODIFY COLUMN state VARCHAR(255) NULL,
--     MODIFY COLUMN country VARCHAR(255) NULL,
--     MODIFY COLUMN company_size VARCHAR(255) NULL,
--     MODIFY COLUMN zip_code VARCHAR(100) NULL;

-- SELECT COUNT(*) AS current_rows
-- FROM companies;
-- USE linkedin_job_analysis;

-- ALTER TABLE companies
--     MODIFY COLUMN city VARCHAR(255) NULL,
--     MODIFY COLUMN state VARCHAR(255) NULL,
--     MODIFY COLUMN country VARCHAR(255) NULL,
--     MODIFY COLUMN company_size VARCHAR(255) NULL,
--     MODIFY COLUMN zip_code VARCHAR(100) NULL;

-- TRUNCATE TABLE companies;

-- USE linkedin_job_analysis;

-- SELECT COUNT(*) AS total_companies
-- FROM companies;
-- DESCRIBE companies;-- 




-- USE linkedin_job_analysis;

-- CREATE TABLE IF NOT EXISTS postings (
--     job_id BIGINT,
--     company_name VARCHAR(255),
--     title TEXT,
--     description LONGTEXT,
--     max_salary DOUBLE,
--     pay_period VARCHAR(50),
--     location VARCHAR(500),
--     company_id BIGINT,
--     views BIGINT,
--     med_salary DOUBLE,
--     min_salary DOUBLE,
--     formatted_work_type VARCHAR(100),
--     applies BIGINT,
--     original_listed_time BIGINT,
--     remote_allowed TINYINT,
--     job_posting_url TEXT,
--     application_url TEXT,
--     application_type VARCHAR(100),
--     expiry BIGINT,
--     closed_time BIGINT,
--     formatted_experience_level VARCHAR(100),
--     skills_desc TEXT,
--     listed_time BIGINT,
--     posting_domain VARCHAR(500),
--     sponsored TINYINT,
--     work_type VARCHAR(100),
--     currency VARCHAR(20),
--     compensation_type VARCHAR(100),
--     normalized_salary DOUBLE,
--     zip_code VARCHAR(20),
--     fips VARCHAR(20)
--

-- DESCRIBE postings;

-- SELECT COUNT(*) AS total_postings
-- FROM skills;






    


