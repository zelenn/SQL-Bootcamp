SELECT COALESCE(person.name, '-') AS person_name, 
filtered_visits.visit_date, 
COALESCE(pizzeria.name, '-') AS pizzeria_name 
FROM person 
FULL JOIN (SELECT * FROM person_visits AS visits WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03') AS filtered_visits ON person.id = filtered_visits.person_id 
FULL JOIN pizzeria ON pizzeria.id = filtered_visits.pizzeria_id 
ORDER BY 1, 2, 3;