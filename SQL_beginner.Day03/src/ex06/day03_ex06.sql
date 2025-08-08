SELECT mn1.pizza_name, pz1.name AS pizzeria_name_1, pz2.name AS pizzeria_name_2, mn1.price
FROM menu mn1
INNER JOIN menu mn2 ON mn1.id <> mn2.id AND mn1.price = mn2.price AND mn1.pizzeria_id > mn2.pizzeria_id AND mn1.pizza_name = mn2.pizza_name
INNER JOIN pizzeria pz1 ON mn1.pizzeria_id = pz1.id
INNER JOIN pizzeria pz2 ON mn2.pizzeria_id = pz2.id
ORDER BY mn1.pizza_name;