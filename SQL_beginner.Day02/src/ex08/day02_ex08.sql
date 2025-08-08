SELECT person.name
FROM person 
INNER JOIN person_order ON person.id = person_order.person_id
INNER JOIN menu ON menu.id = person_order.menu_id
WHERE person.gender = 'male' 
AND menu.pizza_name IN ('pepperoni pizza', 'mushroom pizza')
AND person.address IN ('Moscow', 'Samara')
ORDER BY person.name DESC;
