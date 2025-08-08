SELECT mn.pizza_name, mn.price, pz.name AS pizzeria_name, pv.visit_date
FROM menu mn
INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
INNER JOIN person_visits pv ON pz.id = pv.pizzeria_id
INNER JOIN person ps ON ps.id = pv.person_id
WHERE mn.price BETWEEN 800 AND 1000
AND ps.name = 'Kate'
ORDER BY mn.pizza_name, mn.price, pv.visit_date;