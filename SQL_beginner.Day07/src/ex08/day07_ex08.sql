SELECT address, p.name, COUNT(*)
FROM person_order
JOIN menu m ON person_order.menu_id = m.id
JOIN pizzeria p ON m.pizzeria_id = p.id
JOIN person p1 ON p1.id = person_order.person_id
GROUP BY address, p.name
ORDER BY address, p.name;