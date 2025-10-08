/*
Questions:
    - Which jobs are Data Analyst roles based in the UK?
    - How many jobs are there?
    - How are the jobs broken down by region?
    - What is the average salary for all UK Data Analyst jobs?
*/

WITH uk_da_jobs AS (
    SELECT
        job_id,
        job_title,
        company_dim.name AS company_name,
        job_location,
        job_schedule_type,
        salary_year_avg,
        job_posted_date
    FROM
        job_postings_fact
    LEFT JOIN company_dim on job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title LIKE '%Data Analyst%' AND
        job_country = 'United Kingdom' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        job_location, salary_year_avg DESC
)

/* SELECT
    SPLIT_PART(job_location,',',1) AS city,
    COUNT(job_id) AS number_of_jobs,
    ROUND(AVG(salary_year_avg),0) average_salary
FROM
    uk_da_jobs
GROUP BY
    job_location
ORDER BY
    number_of_jobs DESC; */


SELECT
    *,
    ROUND(AVG(salary_year_avg) OVER(),0) AS avg_salary,
    ROUND(MAX(salary_year_avg) OVER(),0) AS highest_salary,
    ROUND(MIN(salary_year_avg) OVER(),0) AS lowest_salary,
    COUNT(job_location) OVER(PARTITION BY job_location) AS location_jobs,
    COUNT(*) OVER() AS number_of_jobs,
    ROUND(COUNT(job_location) OVER(PARTITION BY job_location)/COUNT(*) OVER()::NUMERIC * 100, 1) AS pct_of_total
FROM
    uk_da_jobs

