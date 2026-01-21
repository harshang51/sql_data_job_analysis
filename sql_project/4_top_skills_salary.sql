/* Which skills are associated with higher salaries*/

with top_skills_salary AS(
    SELECT
        ROUND(avg(salary_year_avg)::numeric,0) as salary,
        skills
    FROM 
       job_postings_fact
    INNER JOIN skills_job_dim on skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
    job_title_short ='Data Analyst'AND
    salary_year_avg IS NOT NULL
    GROUP BY skills
)
SELECT
    top_skills_salary.skills,
    salary
FROM 
    top_skills_salary
ORDER BY
    salary DESC
LIMIT 5


