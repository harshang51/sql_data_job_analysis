## 📌 Introduction 

   This project explores the **Data Analyst job market** using SQL to identify:

**💰Top-paying jobs**

**🏆Highest-paying skills**

**📈Most in-demand skills**

**⚖️Skills that offer the best balance between salary and demand**

The analysis is based on **job postings, company data, and skill requirements.**

SQL queries? check them out here [project folder ](/sql_project/)
## 📝 Background
The Questions I wanted to answer through my SQL queries were: 

1.What are the top paying jobs?

2.What skills requiered for top paying jobs?

3.What are the top skills based on salary for my role?

4.Which skills are associated with higher salaries?

5.What are the most optimal skills to learn?
## 🛠️ Tools I used 


- 🗄️ **SQL (PostgreSQL)** – Query and analyze job postings, salaries, and skills
- 💻 **Visual Studio Code (VS Code)** – Code editor for SQL scripts and project files
- 🌐 **Git & GitHub** – Version control and repository hosting

## The Analysis
Here's how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location ,  focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql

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
```
Here's the breakdown of the top data analyst jobs in 2023;
-**Wide Salary Range:**
 Top 10 paying data analyst roles span from $184,000 to $65,000, indicating significant salary potenial in the field.

-**Diverse Emolpyers:** Companies like SmartAsset, Meta and AT&T are among those offering high salaries , showing a broad interest across different industries.

-**Job Title Variaty:**
There's a high diversity in job titles , from Data Analyst to Director of Analytics , reflecting varied roles and specialization within data analystics

![Top paying Roles](.\images\top_paying_skills.png)

**Bar graph visualizing the salary for the top 10 salaries for data analysts; ChatGpt generated this graph from my SQL query results**

## 2. Skills for Top Paying jobs 
To understand what skills are required for the top-paying jobs ,**I joined the job postings with the skills data , providing employers value** for high-compensation roles.
```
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
 ```
 Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023:

 **SQL** is leading woth a bold cound of 8.

 **Python** follows closely with a bold count of 7.

 **Tableau** is also highly sounght after, with a bold count of 6. Other skills like **R, Snowflake , Pandas and Excel show varying degrees of demand.**
 
 ![top skills](.\images\top_paying_skill.png)

 ## 3. Top skills in demand 

 This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.
```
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
```
Here's the breakdown of the most demanded skills for data analysts in 2023

SQL and Excel remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
Programming and Visualization Tools like Python, Tableau, and Power BI are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.

| Skill     | Demand Count |
|-----------|--------------|
| SQL       | 92,628       |
| Excel     | 67,031       |
| Python    | 57,326       |
| Tableau   | 46,554       |
| Power BI  | 39,468       |


Table of the demand for the top 5 skills in data analyst job postings

## 4.Skills Based on Salary

Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```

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
LIMIT 25
```
Here's a breakdown of the results for top paying skills for Data Analysts:

**High Demand for Big Data & ML Skills:** Top salaries are commanded by analysts skilled in big data technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupyter), and Python libraries (Pandas, NumPy), reflecting the industry's high valuation of data processing and predictive modeling capabilities.

**Software Development & Deployment Proficiency:** Knowledge in development and deployment tools (GitLab, Kubernetes, Airflow) indicates a lucrative crossover between data analysis and engineering, with a premium on skills that facilitate automation and efficient data pipeline management.

**Cloud Computing Expertise:** Familiarity with cloud and data engineering tools (Elasticsearch, Databricks, GCP) underscores the growing importance of cloud-based analytics environments, suggesting that cloud proficiency significantly boosts earning potential in data analytics.

| Rank | Skill      | Average Salary |
|------|------------|----------------|
| 1    | SVN        | 400,000        |
| 2    | Solidity   | 179,000        |
| 3    | Couchbase  | 160,515        |
| 4    | DataRobot  | 155,486        |
| 5    | Golang     | 155,000        |

Table of the average salary for the top 10 paying skills for data analysts

##5. Most Optimal Skills to Learn

Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.
```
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

```
![Optimial skills](.\images\optimal_skills.png)

Table of the most optimal skills for data analyst sorted by salary

Here's a breakdown of the most optimal skills for Data Analysts in 2023:

**High-Demand Programming Languages:** Python and R stand out for their high demand, with demand counts of 236 and 148 respectively. Despite their high demand, their average salaries are around $101,397 for Python and $100,499 for R, indicating that proficiency in these languages is highly valued but also widely available.
Cloud Tools and Technologies: Skills in specialized technologies such as Snowflake, Azure, AWS, and BigQuery show significant demand with relatively high average salaries, pointing towards the growing importance of cloud platforms and big data technologies in data analysis.

**Business Intelligence and Visualization Tools:** Tableau and Looker, with demand counts of 230 and 49 respectively, and average salaries around $99,288 and $103,795, highlight the critical role of data visualization and business intelligence in deriving actionable insights from data.

**Database Technologies:** The demand for skills in traditional and NoSQL databases (Oracle, SQL Server, NoSQL) with average salaries ranging from $97,786 to $104,534, reflects the enduring need for data storage, retrieval, and management expertise.
## What I Learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

**🧩 Complex Query Crafting:** Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.

**📊 Data Aggregation:** Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.

**💡 Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.
## Conclusions

**Insights**

From the analysis, several general insights emerged:

**Top-Paying Data Analyst Jobs:** The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!

**Skills for Top-Paying Jobs:** High-paying data analyst jobs require advanced proficiency in SQL, suggesting it’s a critical skill for earning a top salary.

**Most In-Demand Skills:** SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.

**Skills with Higher Salaries:**Specialized skills, such as SVN and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.

**Optimal Skills for Job Market Value:** SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.

**Closing Thoughts**

This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.