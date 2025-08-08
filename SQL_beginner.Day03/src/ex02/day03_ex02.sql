SELECT mn.pizza_name, mn.price, pz.name
FROM (
    SELECT id AS menu_id
    FROM menu
    EXCEPT
    SELECT menu_id
    FROM person_order
) AS t1
INNER JOIN menu mn ON t1.menu_id = mn.id
INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
ORDER BY mn.pizza_name, mn.price;