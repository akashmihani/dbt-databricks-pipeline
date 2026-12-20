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