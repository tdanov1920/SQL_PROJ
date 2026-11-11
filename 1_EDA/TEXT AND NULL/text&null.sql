SELECT LENGTH('Hi Guys');

SELECT CHAR_LENGTH('Hi Guys');


SELECT LOWER('SQl');


SELECT UPPER('sql');


SELECT LEFT('SQL', 2);

SELECT RIGHT('SQL', 2);

SELECT SUBSTRING('SQL', 2, 1);


SELECT CONCAT('SQL', '-', 'Functions');

SELECT 'SQL' || '-' || 'Functions';

SELECT  TRIM('   SQL   ');

SELECT LTRIM('   SQL   ');

SELECT RTRIM('   SQL   ');


SELECT REPLACE('SQL', 'Q', '_');

SELECT REGEXP_REPLACE('SQL', 'S', 's');



WITH title_lower as(
    SELECT
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM job_postings_fact

)

SELECT
    job_title,
    CASE
        WHEN job_title_clean LIKE '%data%'
            AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
        WHEN job_title_clean LIKE '%data%'
            AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
        WHEN job_title_clean LIKE '%data%'
            AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
        ELSE 'Other'
    END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
LIMIT 30;





SELECT NULLIF('10', '10') AS nullif_example;

SELECT NULLIF(5+15, '20') AS nullif_example;



SELECT
    MEDIAN(NULLIF(salary_year_avg, 0)) AS nullif_salary_year_avg,
    MEDIAN(NULLIF(salary_hour_avg, 0)) AS nullif_salary_hour_avg
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL;


SELECT
    salary_year_avg,
    salary_hour_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL
ORDER BY salary_year_avg ASC
LIMIT 10;


SELECT COALESCE(NULL, NULL, 'SQL', NULL) AS coalesce_example;

SELECT COALESCE(0, 0, 0, 1000) AS coalesce_example_null;


SELECT
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS coalesce_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL
LIMIT 10;


WITH salaries as(
    SELECT
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2080
            ELSE NULL
        END as standardized_salary
    FROM job_postings_fact
)
SELECT
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary_new,
    CASE
        WHEN standardized_salary_new IS NULL THEN 'Missing'
        WHEN standardized_salary_new < 75000 THEN 'Low'
        WHEN standardized_salary_new < 150000 THEN 'Medium'
        ELSE 'High'
    END AS salary_category
FROM salaries
ORDER BY standardized_salary DESC;

