{% set roles = ['data analyst','data engineer','Data Scientist'] -%}

{% for role in roles    -%}
SELECT 
search_term,
COUNT(*)
from {{  ref('stg_job_postings')}}
WHERE search_term='{{  role | title  }}'
GROUP BY search_term
{{ "UNION ALL" if not loop.last}}
{%  endfor %} 

