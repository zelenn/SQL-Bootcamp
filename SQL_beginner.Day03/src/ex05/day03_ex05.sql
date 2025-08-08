SELECT pz.name AS pizzeria_name
FROM person_visits pv
    FULL JOIN person_order po ON po.order_date = pv.visit_date
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    JOIN person ps ON ps.id = pv.person_id
WHERE ps.name LIKE 'Andrey'
    AND po.id IS NULL
ORDER BY pizzeria_name;
