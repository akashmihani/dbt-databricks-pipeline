WITH job_postings AS (
    SELECT * from {{ ref('fct_job_postings') }}
    {% if var('job_title', none) %}
    WHERE search_term = '{{ var("job_title") }}'
    {% endif %}
),

bridge AS (
    SELECT * from {{ ref('bridge_job_skills') }}
),

skills AS (
    SELECT * from {{ ref('dim_skill') }}
)

SELECT 
    display_name,
    category,
    COUNT(DISTINCT job_id) as demand_count,
    ROUND(COUNT(DISTINCT job_id)/(SELECT COUNT(distinct job_id) from job_postings) * 100, 1) as demand_pct
FROM bridge
INNER JOIN skills USING (skill_id)  
INNER JOIN job_postings USING (job_id)
GROUP BY display_name,category
ORDER BY demand_pct DESC
