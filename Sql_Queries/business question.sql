-- Q1. How many job postings are there for each employment type?

-- select 
-- formatted_work_type,
-- count(*) as total_jobs
-- from postings
-- group by formatted_work_type
-- order by  total_jobs desc;

--  Q2. What are the 10 most common job titles?

-- select 
-- title ,
-- count(*) as total_postings
-- from postings
-- where title is not null 
-- group by  title 
-- order by total_postings desc 
-- limit 10

-- Q3. Which 10 locations have the most job postings?
-- select 
-- location ,
-- count(*) as total_postings
-- from postings
-- where location is not null 
-- group by location 
-- order by total_postings desc
-- limit 10;

-- Q4. How many postings allow remote work?

-- select
-- remote_allowed,
-- count(*) as total_jobs
-- from postings
-- group by remote_allowed
-- order by remote_allowed desc;

-- Q5. What is the average, minimum and maximum normalized salary?

-- select 
-- count(*) as job_with_salary,
-- round(avg(normalized_salary) , 2) as ang_narmalized_salary,
-- min(normalized_salary) as min_salary,
-- max(normalized_salary) as max_salary
-- from postings ;

-- Q6. Which job postings require an entry-level candidate?

-- select 
-- formatted_experience_level,
-- count(*) as total_jobs
-- from postings
-- where formatted_experience_level is not null 
-- group by formatted_experience_level
-- order by total_jobs desc ;
 
-- Q7. Which 10 companies have the most job postings?

-- select 
-- c.company_id,
-- c.name,
-- count(p.job_id) as total_jobs
-- from companies c
-- inner join postings p
-- on c.company_id = p.company_id
-- group by c.company_id, c.name
-- order by total_jobs desc 
-- limit 10;

-- Q8. Which industries have the most job postings?

-- select 
-- i.industry_name,
-- count(ji.job_id) as total_jobs
-- from job_industries ji
-- inner join industries i
-- on ji.industry_id = i.industry_id
-- inner join postings p
-- on ji.job_id = p.job_id
-- group by i.industry_name 
-- order by total_jobs desc
-- limit 10;

-- Q9. Which job titles have more than 100 postings?

-- SELECT
--     title,
--     COUNT(*) AS total_jobs
-- FROM postings
-- WHERE title IS NOT NULL
-- GROUP BY title
-- HAVING COUNT(*) > 100
-- ORDER BY total_jobs DESC;

-- Q11. Which skills appear most often in job postings?

-- select 
-- s.skill_name,
-- s.skill_abr,
-- count(distinct(js.job_id)) as jobs_requiring_skill
-- from skills s 
-- inner join job_skills js
-- on js.skill_abr = s.skill_abr
-- inner join postings p
-- on js.job_id = p.job_id
-- group by s.skill_abr, s.skill_name
-- order by jobs_requiring_skill desc 
-- limit 20;

-- Q12. Rank the top 5 companies by job-posting count?

