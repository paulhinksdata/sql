## Introduction
The aim of this project was to explore the UK data analytics job market, particularly for remote work, investigating available roles and in-demand skills.

## Background
Driven by a quest to reskill as a Data Analyst and to navigate the UK data analyst job market more effectively, this project was completed to pinpoint the available roles and highlight in-demand skills.

Click here to view queries: [Data Jobs SQL Queries](scripts/)

### The questions I wanted to answer with SQL queries were:
- Which jobs are Data Analyst roles based in the UK?
- How many jobs are there?
- How are the jobs broken down by region?
- What is the average salary for all UK Data Analyst jobs?
- What are the Top 10 most in-demand skills for Data Analyst jobs?
- What is the average salary for a job with a particular skill?
- What is the relationship between demand for a skill and salary?

## The Analysis
Each query was designed to focus on a particular aspect of the job market.  A breakdown of each query is as follows:

### 1. UK Data Analyst Jobs
Here I filtered the data to extract Data Analyst job positions within the UK, organising the results by job location and average salary.  I then used window functions to count the total number of jobs within each location, and expressed these results as a percentage of the overall total.

```sql
WITH uk_jobs AS (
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

SELECT
    *,
    ROUND(AVG(salary_year_avg) OVER(),0) AS avg_salary,
    COUNT(job_location) OVER(PARTITION BY job_location) AS location_jobs,
    COUNT(*) OVER() AS number_of_jobs,
    ROUND(COUNT(job_location) OVER(PARTITION BY job_location)/COUNT(*) OVER()::NUMERIC * 100, 1) AS pct_of_total
FROM
    uk_jobs; 
```
### Locations and Average Salaries of UK Data Analyst Jobs
| City                  | Number of Jobs | Average Salary (£) |
|-----------------------|----------------|---------------------|
| London                | 20             | 94,683              |
| United Kingdom        | 13             | 71,582              |
| Cheadle               | 2              | 55,257              |
| Edinburgh             | 2              | 105,838             |
| Leeds                 | 2              | 61,957              |
| Anywhere              | 2              | 120,000             |
| Manchester            | 2              | 99,500              |
| Nottingham            | 2              | 51,014              |
| Sheffield             | 1              | 100,500             |
| Staines-upon-Thames   | 1              | 105,000             |
| Stockport             | 1              | 105,000             |
| Newark-on-Trent       | 1              | 57,500              |
| Newcastle upon Tyne   | 1              | 111,175             |
| Darlington            | 1              | 51,014              |
| Aberdeen              | 1              | 98,500              |
| Ellesmere Port        | 1              | 53,014              |
| Glasgow               | 1              | 100,500             |
| Hemel Hempstead       | 1              | 53,014              |


### Key Findings
- Over 1 in 3 jobs (20 out of the total number of 55 job posts (36.4%)) are located in *London* with UK wide jobs (suggesting the possibility of flexible or remote work) following behind with 13.
- The overall average salary is approximately *84000* across all data analytics positions (including senior roles) which is well above the national average.
- A wide variety of industries are represented in the results including Finance, Energy, Retail and Media with representation from companies such as Amazon, NBC and Octopus Energy.

## 2. Top 10 In-Demand Skills for UK Data Analyst Jobs
Here I filtered the data to extract Data Analyst job positions within the UK, then created aggregates for the number of times a skill appeared in job postings and the average salary for those jobs with that skill requested. The skills were densely ranked using a window function then the top 10 ranks were filtered for.

```sql
WITH skills_demand AS (
    SELECT
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) as demand_count,
        DENSE_RANK() OVER(ORDER BY COUNT(skills_job_dim.job_id) DESC) AS demand_rank,
        ROUND(AVG(salary_year_avg),0) as skill_average_salary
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
    *, ROUND(AVG(skill_average_salary) OVER(),0) AS average_salary
FROM skills_demand
WHERE demand_rank <= 10;
```

### Top 10 Skill Tiers for UK Data Analyst Jobs
![skill demand for uk da jobs](assets/uk_skill_demand.png)

### Skill Demand, Average Salary and Dense Rank for UK Data Analyst Jobs
| Skill        | Demand Count | Demand Rank | Skill Avg Salary | Overall Avg Salary |
|--------------|--------------|-------------|------------------|--------------------|
| SQL          | 28           | 1           | 86,906           | 94,342             |
| Excel        | 24           | 2           | 80,089           | 94,342             |
| Python       | 17           | 3           | 94,208           | 94,342             |
| Tableau      | 14           | 4           | 89,956           | 94,342             |
| SAS          | 8            | 5           | 80,551           | 94,342             |
| Go           | 7            | 6           | 72,028           | 94,342             |
| R            | 5            | 7           | 82,121           | 94,342             |
| Looker       | 4            | 8           | 90,295           | 94,342             |
| Outlook      | 4            | 8           | 65,007           | 94,342             |
| Power BI     | 4            | 8           | 90,910           | 94,342             |
| VBA          | 4            | 8           | 88,850           | 94,342             |
| Word         | 4            | 8           | 70,004           | 94,342             |
| AWS          | 3            | 9           | 131,438          | 94,342             |
| Azure        | 3            | 9           | 83,450           | 94,342             |
| Databricks   | 3            | 9           | 109,272          | 94,342             |
| Jupyter      | 3            | 9           | 112,260          | 94,342             |
| Oracle       | 3            | 9           | 106,950          | 94,342             |
| Sheets       | 3            | 9           | 97,508           | 94,342             |
| Spark        | 3            | 9           | 103,388          | 94,342             |
| BigQuery     | 2            | 10          | 104,838          | 94,342             |
| Firebase     | 2            | 10          | 118,140          | 94,342             |
| MySQL        | 2            | 10          | 131,750          | 94,342             |
| PowerPoint   | 2            | 10          | 105,838          | 94,342             |
| SQL Server   | 2            | 10          | 75,757           | 94,342             |
| TypeScript   | 2            | 10          | 87,025           | 94,342             |

### Relationship Between Skills Demand and Average Salary

![skill vs salary](assets/uk_skill_vs_salary.png)

### Key Findings
- **SQL**, **Excel** and **Python** are the most in-demand skills and should form the foundation of any learning program for an individual wishing to enter the UK Data Analyst job market.
- Despite their **high** demand ranking, salaries for SQL and Excel are **below** the dataset's overall **mean (~94,342)**, while **Python** appears to be an **optimal** skill, with above average demand and close-to-average salaries.
- There is a **weak negative** correlation between demand and salary: as demand increases, salary tends to decrease. This suggests that in-demand skills don't always command high salaries, and skills which command high salaries aren't always in demand.
- Skills such as **AWS** and **Firebase** have low demand but command high salaries, suggesting specialist data engineering or infrastructure roles.  The scarcity of qualified candidates likely drives up renumeration, and also provide targets for future upskilling.

## Tools Used
- PostgreSQL RDBMS
- Microsoft Visual Studio Code
- Microsoft Excel
- Microsoft Copilot