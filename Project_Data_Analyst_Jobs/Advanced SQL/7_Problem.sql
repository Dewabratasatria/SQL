/* 
Find job postings from the first quarter that have a salary greater than $70K
- Combine job postings tables from the first quarter of 2023 (Jan-Mar)
- Gets job postings with an average yearly salary > $70,000
*/

SELECT 
    first_quarter_job.job_title_short,
    first_quarter_job.job_location,
    first_quarter_job.job_via,
    first_quarter_job.job_posted_date::DATE
FROM (
    SELECT *
    FROM january_jobs
    UNION ALL
    SELECT * 
    FROM february_jobs
    UNION ALL
    SELECT * 
    FROM march_jobs
) AS first_quarter_job
WHERE salary_year_avg > 70000 AND 
      job_title_short = 'Data Analyst'
ORDER BY   
      salary_year_avg DESC