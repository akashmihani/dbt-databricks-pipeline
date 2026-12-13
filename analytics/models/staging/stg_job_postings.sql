{% set extension_keywords = [
    'Health insurance',
    'Dental insurance',
    'Paid time off',
    'No degree mentioned'
] -%}

WITH SOURCE AS (
select * 
from  {{    source('jobs','raw_job_postings') }}
    WHERE error IS NOT TRUE AND job_id IS NOT NULL
),
PARSED AS (
    SELECT *,
        FROM_JSON(job_extensions_raw,'array<string>') AS job_extension
        FROM SOURCE
),
CLEANED AS (
SELECT
job_id,
job_title,
company_name,
job_location,
job_via,
job_posted_at,
job_salary,
job_schedule_type,
job_work_from_home,
search_time,
search_date,
search_term,
search_location,
{%  for keyword in extension_keywords %}
    array_contains(job_extension,'{{keyword}}')
    AS has_{{ keyword | lower | replace(' ','_')}}
    {{- "," if not loop.last}}
{%-  endfor %}
FROM PARSED
)

SELECT * FROM CLEANED