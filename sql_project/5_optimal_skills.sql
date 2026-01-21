/* What are the most optimal skills to learn?*/
with skill_demand as (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        count(skills_job_dim.job_id) AS demand_count
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'

    GROUP BY 
        skills,
        skills_dim.skill_id
   
)
, skills_salary as(
    SELECT
        skills_dim.skill_id,
        ROUND(avg(salary_year_avg)::numeric,0) as salary,
        skills
    FROM 
       job_postings_fact
    INNER JOIN skills_job_dim on skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
    job_title_short ='Data Analyst'AND
    salary_year_avg IS NOT NULL
    GROUP BY 
        skills,
        skills_dim.skill_id
           

)
SELECT 
    skill_demand.skills,
    skill_demand.skill_id,
    demand_count,
    salary
FROM 
    skill_demand
INNER JOIN skills_salary on skill_demand.skill_id = skills_salary.skill_id
WHERE  demand_count >10
ORDER BY 
     salary DESC ,
     demand_count DESC
LIMIT 10


