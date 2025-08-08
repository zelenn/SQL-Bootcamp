SELECT pizzeria.name AS pizzeria_name
FROM menu 
INNER JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
INNER JOIN person_visits AS visits ON menu.pizzeria_id = visits.pizzeria_id
INNER JOIN person ON person.id = visits.person_id
WHERE menu.price < 800 
AND person.name = 'Dmitriy' 
AND visits.visit_date = '2022-01-08';