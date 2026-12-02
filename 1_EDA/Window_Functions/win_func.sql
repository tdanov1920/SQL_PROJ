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


SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER(
        ORDER BY salary_hour_avg DESC
    ) AS rank_hour_salary
FROM job_postings_fact
ORDER BY salary_hour_avg DESC;



SELECT
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER(
        PARTITION BY job_title_short
        ORDER BY job_posted_date
        ) as running_avg_hourly_by_title
FROM
job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY  job_title_short, job_posted_date;



SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER(
        PARTITION BY job_title_short
        ORDER BY salary_hour_avg DESC
    ) AS rank_hour_salary
FROM job_postings_fact
ORDER BY salary_hour_avg DESC, job_title_short ;



SELECT
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    MIN(salary_hour_avg) OVER(
        PARTITION BY job_title_short
        ORDER BY job_posted_date
        ) as running_avg_hourly_by_title
FROM
job_postings_fact
WHERE salary_hour_avg IS NOT NULL AND job_title_short = 'Data Engineer'
ORDER BY  job_title_short, job_posted_date;


SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER(
        ORDER BY salary_hour_avg DESC
    ) AS rank_hour_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY salary_hour_avg DESC
limit 140;


SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    DENSE_RANK() OVER(
        ORDER BY salary_hour_avg DESC
    ) AS rank_hour_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY salary_hour_avg DESC
limit 140;


SELECT
    *,
    ROW_NUMBER() OVER(
        ORDER BY job_posted_date ASC
    )
FROM job_postings_fact
ORDER BY job_posted_date
LIMIT 20;


SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LAG(salary_year_avg) OVER(
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS previous_posting_salary,
    salary_year_avg -LAG(salary_year_avg) OVER(
        PARTITION BY company_id
        ORDER BY job_posted_date
    )AS difference_betwee_postings
FROM
    job_postings_fact
WHERE salary_year_avg is NOT NULL
ORDER BY company_id, job_posted_date
LIMIT 60;


SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LEAD(salary_year_avg) OVER(
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS next_posting_salary,
    salary_year_avg - LEAD(salary_year_avg) OVER(
        PARTITION BY company_id
        ORDER BY job_posted_date
    )AS difference_betwee_postings
FROM
    job_postings_fact
WHERE salary_year_avg is NOT NULL
ORDER BY company_id, job_posted_date
LIMIT 60;
