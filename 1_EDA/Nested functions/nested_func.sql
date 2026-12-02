-- Build a flat skill table for co-workers to access job titles, salary info and skills in one table

CREATE OR REPLACE TEMP TABLE job_skills_array AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(DISTINCT(sd.skills)) AS skills
FROM job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim as sd
    ON sjd.skill_id = sd.skill_id
GROUP BY jpf.job_id, jpf.job_title_short, jpf.salary_year_avg;


-- From the perspective of a Data Analyst analyze the media salary per skill


WITH skills_salary AS (
    SELECT
        unnest(skills) AS unnestskills,
        salary_year_avg,
        job_title_short
    FROM job_skills_array
)

SELECT
    unnestskills,
    MEDIAN(salary_year_avg) AS avg_salary_by_skill,
FROM skills_salary
GROUP BY unnestskills, job_title_short
HAVING avg_salary_by_skill IS NOT NULL
ORDER BY avg_salary_by_skill DESC, unnestskills ;



SELECT
    *
FROM skills_dim
LIMIT 20;



CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type:= sd.type,
            skill_name:= sd.skills
        )
    ) AS skills_type_struct
FROM job_postings_fact as jpf
LEFT JOIN skills_job_dim as sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim as sd
    ON sjd.skill_id = sd.skill_id
GROUP BY jpf.job_id, jpf.job_title_short, jpf.salary_year_avg;


-- From the perspective of a Data Analyst analyze the median salary per type of skill

WITH skill_salary_array_struct AS(
    SELECT
     UNNEST(skills_type_struct).skill_type AS skill_type,
     UNNEST(skills_type_struct).skill_name AS skill_name,
     salary_year_avg,
     job_title_short
    FROM job_skills_array_struct

)
SELECT
    skill_type,
    skill_name,
    MEDIAN(salary_year_avg) AS avg_salary_by_skill_type
FROM skill_salary_array_struct
GROUP BY skill_type, skill_name
HAVING avg_salary_by_skill_type IS NOT NULL AND skill_type IS NOT NULL
ORDER BY avg_salary_by_skill_type DESC, skill_type,skill_name;



