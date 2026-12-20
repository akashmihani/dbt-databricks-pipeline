WITH SOURCE AS (
    SELECT
            * FROM {{   source('jobs','raw_job_skills') }}
),

CLEANED AS (
    select 
    job_id,
    skill_id,
    TRIM(skill_keyword) AS skill_keyword  -- same cleanup shape as company_name in stg_job_postings

    FROM SOURCE
)

SELECT * FROM CLEANED
