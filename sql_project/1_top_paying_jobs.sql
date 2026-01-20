--query --
/*what are the top paying jobs*/
SELECT 
    job_postings_fact.job_id,
    job_title_short,
    job_location,
    job_schedule_type,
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
    
    