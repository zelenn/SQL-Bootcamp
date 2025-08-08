
SELECT t1.name, COALESCE(t1.count, 0) + COALESCE(t2.count, 0) AS total_count
FROM
(SELECT p.name, COUNT(*) AS count
FROM person_visits
JOIN pizzeria p ON p.id = person_visits.pizzeria_id
GROUP BY p.name) AS t1
FULL JOIN
(SELECT p.name, COUNT(*) AS count
FROM person_order
JOIN menu m ON person_order.menu_id = m.id
JOIN pizzeria p ON m.pizzeria_id = p.id
GROUP BY p.name) AS t2
ON t1.name = t2.name
ORDER BY total_count DESC, t1.name ASC;