WITH date_series AS ( 
    SELECT date_series::date 
    FROM generate_series('2022-01-01', '2022-01-10', INTERVAL '1 day') AS date_series
) 
SELECT date_series::date AS missing_date 
FROM (SELECT * FROM person_visits AS visits WHERE person_id = 1 OR person_id = 2) AS filtered_visits 
RIGHT JOIN date_series ON filtered_visits.visit_date = date_series 
WHERE filtered_visits.id IS NULL 
ORDER BY 1;
