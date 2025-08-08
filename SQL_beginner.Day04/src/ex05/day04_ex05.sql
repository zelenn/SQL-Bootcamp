CREATE VIEW v_price_with_discount AS 
SELECT 
    p.name AS person_name, 
    m.pizza_name,
    m.price, 
    ROUND(m.price - m.price * 0.1) AS discount_price 
FROM person_order 
JOIN person p ON p.id = person_order.person_id 
JOIN menu m ON m.id = person_order.menu_id 
ORDER BY person_name, m.pizza_name;
