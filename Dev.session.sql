/*
DESCRIBE TABLE raw.jobs.raw_job_skills


DROP TABLE IF EXISTS dev.default.skill_categories

SELECT
    job_id,
    company_name,
    job_title,
    salary_min,
    salary_max,
    salary_period,
    salary_currency,
    search_time,
    searched_at
FROM dev.staging.stg_job_postings
WHERE salary_period = 'year'
  AND salary_currency = 'USD'
  AND COALESCE(salary_max, salary_min) >= 1000000
  
select OPERATION,
    operationMetrics['numOutputRows'] as rows_written,
    operationMetrics['numSourceRows'] as rows_merged,
    operationMetrics['numTargetRowsUpdated'] as rows_updated,
    operationMetrics['numTargetRowsinserted'] as rows_inserted  
 from (
DESCRIBE HISTORY
dev.marts.fct_job_postings
)
WHERE Operation in ('CREATE OR REPLACE TABLE AS SELECT','MERGE')
ORDER BY VERSION DESC

SELECT MAX(search_date)
FROM
dev.marts.fct_job_postings

DELETE FROM 
dev.marts.fct_job_postings
where search_date='2026-06-30'

*/

select * from dev.marts.dim_skill;

select * from dev.marts.bridge_job_skills;

DELETE FROM dev.marts.dim_skill