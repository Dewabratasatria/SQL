-- UNION (Remove Dupicates)

SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    january_jobs

UNION -- Combine 2 tables

SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    february_jobs

UNION -- Combine another table

SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    march_jobs

-- UNION ALL (Don't care about duplicates)


SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    january_jobs

UNION ALL-- Combine 2 tables

SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    february_jobs

UNION ALL-- Combine another table

SELECT
    job_title_short,
    company_id,
    job_location
FROM 
    march_jobs