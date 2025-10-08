/*
Questions:
    - What are the Top 10 most in-demand skills for UK Data Analyst jobs?
    - What is the average salary for a job requesting each particular skill?
*/

WITH skills_demand AS (
    SELECT
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) as demand_count,
        DENSE_RANK() OVER(ORDER BY COUNT(skills_job_dim.job_id) DESC) AS demand_rank,
        ROUND(AVG(salary_year_avg),0) as skill_average_salary
        /*
        Weighted Average:
        =================
        SIGMA (A * B) / SIGMA (A)
        SUM(demand_count * skill_average_salary) * 1.0/SUM(demand_count) OVER() as weighted_average
        */
    FROM
        job_postings_fact
    INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    WHERE
        job_title LIKE  '%Data Analyst%' AND
        job_country = 'United Kingdom' AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills
    ORDER BY
        demand_count DESC, skills
)

SELECT
    *,
    ROUND(AVG(skill_average_salary) OVER(),0) AS average_salary
FROM skills_demand
WHERE demand_rank <= 10;



