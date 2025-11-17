-- Learning how to change data type especially date time type to date
SELECT 
    job_title_short as Title,
    job_location as Location, 
    job_posted_date :: DATE as Date
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst';

 -- Learning how to change Time Zone
SELECT 
    job_title_short as Title,
    job_location as Location, 
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'GMT' as Date
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst';

-- Extracting the month/ year from a column
SELECT 
    job_title_short as Title,
    job_location as Location, 
    job_posted_date as Date,
EXTRACT (MONTH FROM job_posted_date) as date_Month,
EXTRACT (YEAR FROM job_posted_date) as date_Year
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
Limit 100;