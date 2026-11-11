--- COUNT ROWS Aggregate Function
SELECT
    COUNT(*) AS total_rows
FROM
    job_postings_fact;


-- COUNT ROWS Window Function
SELECT
    job_id,
    COUNT(*) OVER () AS total_rows
FROM
    job_postings_fact;




SELECT
    job_id,
    ROW_NUMBER() OVER () AS total_rows
FROM
    job_postings_fact;


SELECT
    job_id,
    job_title_short,
    company_id,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER(
        PARTITION by job_title_short, company_id
    ) AS avg_salary_by_title
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL;
