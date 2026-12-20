WITH SOURCE AS (SELECT
* FROM {{   source('jobs','raw_job_skills') }}
),
CLEANED AS (
    select 
    job_id,
    skill_keyword,
    skill_id
    FROM SOURCE
)

SELECT * FROM CLEANED
