/* What are the top skills based on salary for my role ?*/

with job_indemand AS(
   SELECT 
       skill_id,
       count(*) as skill_count,
       job_location
    FROM
       skills_job_dim
    INNER JOIN job_postings_fact as job_posting ON skills_job_dim.job_id = job_posting.job_id
    WHERE
        job_posting.job_title_short = 'Data Analyst' AND
        job_location = 'India'
    GROUP BY 
        skill_id,
        job_posting.job_location
    )
SELECT 
     job_indemand.*,
     skills
FROM job_indemand
INNER JOIN skills_dim as skill ON job_indemand.skill_id = skill.skill_id
order BY skill_count DESC
LIMIT 5;

/*Method 2 to solve*/

SELECT
    skills,
    count(skills_job_dim.job_id) AS demand_count
FROM 
    job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
WHERE
     job_title_short = 'Data Analyst'

GROUP BY 
      skills
ORDER BY
     demand_count DESC
LIMIT 5


