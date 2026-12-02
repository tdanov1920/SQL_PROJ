SELECT ['python', 'sql', 'r']  AS skills_array;


WITH skills as (
SELECT 'python' as skill
UNION ALL
SELECT 'sql'
UNION ALL
SELECT 'r' ) 

SELECT ARRAY_AGG(skill)
FROM skills;



WITH skills as (
SELECT 'python' as skill
UNION ALL
SELECT 'sql'
UNION ALL
SELECT 'r'
), skills_array AS(
                SELECT ARRAY_AGG(skill ORDER BY skill) as skills
                FROM skills
                )

SELECT 
    skills[1],
    skills[2],
    skills[3]
FROM skills_array;


--STRUCT

SELECT {skill:'python', type:'programming'} AS skill_struct;


WITH skill_struct AS(
    SELECT
        STRUCT_PACK(
            skill:= 'python',
            type:= 'programming'
        ) as s
)

SELECT
    s.skill,
    s.type
FROM skill_struct;

with skill_table AS(
    SELECT 'python' AS skills, 'programming' AS types
    UNION ALL
    SELECT 'sql', 'query language'
    UNION ALL
    SELECT 'r', 'statistical computing'

)

SELECT 
    STRUCT_PACK(
        skill:= skills,
        type:= types
    ) AS skill_struct
FROM skill_table;

-- Array of Structs

SELECT [
    {skill:'python', type:'programming'},
    {skill:'sql', type:'query language'},
    {skill:'r', type:'statistical computing'}
] as skills_array_of_structs;



with skill_table AS(
    SELECT 'python' AS skills, 'programming' AS types
    UNION ALL
    SELECT 'sql', 'query language'
    UNION ALL
    SELECT 'r', 'statistical computing'

),

 skills_array_struct AS(
    SELECT 
    ARRAY_AGG(
     STRUCT_PACK(
         skill:= skills,
         type:= types
     )
      ) as s_a
    FROM skill_table
)
SELECT
    s_a[1],
    s_a[2].type,
    s_a[3].skill
FROM skills_array_struct;

--MAP

WITH skill_map AS(
    SELECT
        MAP{
            'skill': 'python',
            'type': 'programming'
         } as s
)
SELECT
    s['skill'],
    s.skill,
    s.type
FROM skill_map;

--JSON
WITH raw_skill_json AS(
    SELECT
    '{"skill": "python", "type": "programming"}'::JSON AS skill_json
)

SELECT
    STRUCT_PACK(
        skill:= json_extract_string(skill_json, '$.skill'),
        type:= json_extract_string(skill_json, '$.type')
    )
   
FROM raw_skill_json; 


WITH raw_json AS(
    SELECT
        '[
        {"skill": "python", "type": "programming"},
        {"skill": "sql", "type": "query language"},
        {"skill": "r", "type": "statistical computing"}]'::JSON AS skills_json_array
)

SELECT
    ARRAY_AGG(
        STRUCT_PACK(
            skill:= json_extract_string(e.value, '$.skill'),
            type:= json_extract_string(e.value, '$.type')
        )
        ORDER BY json_extract_string(e.value, '$.skill')
    ) AS skills
FROM raw_json, json_each(skills_json_array) AS e;








