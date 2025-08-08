SELECT pizzeria.name AS pizzeria_name, pizzeria.rating 
FROM pizzeria 
LEFT JOIN person_visits AS visits ON pizzeria.id = visits.pizzeria_id 
WHERE visits.id IS NULL;