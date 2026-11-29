SELECT 
    job_location AS location,
    COUNT(*) AS postings
FROM {{ ref('job_postings')}}
GROUP BY location
ORDER BY postings DESC
LIMIT 10