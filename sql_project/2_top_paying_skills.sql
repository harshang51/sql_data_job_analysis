/*
 What skills requiered for top paying jobs */
 with top_paying_skills as (
    SELECT 
        job_postings_fact.job_id,
        job_title_short,
        job_location,
        salary_year_avg,
        name as company_name
    FROM 
        job_postings_fact
    left JOIN company_dim on job_postings_fact.company_id = company_dim.company_id
    

    WHERE 
        job_title_short='Data Analyst' AND
        job_location = 'India' AND
        salary_year_avg IS NOT null 
    ORDER BY
        salary_year_avg DESC
    limit 10
 )
 
 SELECT top_paying_skills.*,
        skills
 FROM top_paying_skills
 INNER join skills_job_dim as skill on top_paying_skills.job_id = skill.job_id
 INNER JOIN skills_dim as skillsa on skill.skill_id=skillsa.skill_id
ORDER BY  
     salary_year_avg DESC;