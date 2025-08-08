(
    SELECT pz.name AS pizzeria_name
    FROM person ps
    INNER JOIN person_order po ON ps.id = po.person_id
    INNER JOIN menu mn ON mn.id = po.menu_id
    INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
    WHERE ps.gender = 'female'
    EXCEPT
    SELECT pz.name
    FROM person ps
    INNER JOIN person_order po ON ps.id = po.person_id
    INNER JOIN menu mn ON mn.id = po.menu_id
    INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
    WHERE ps.gender = 'male'
)
UNION
(
    SELECT pz.name
    FROM person ps
    INNER JOIN person_order po ON ps.id = po.person_id
    INNER JOIN menu mn ON mn.id = po.menu_id
    INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
    WHERE ps.gender = 'male'
    EXCEPT
    SELECT pz.name
    FROM person ps
    INNER JOIN person_order po ON ps.id = po.person_id
    INNER JOIN menu mn ON mn.id = po.menu_id
    INNER JOIN pizzeria pz ON pz.id = mn.pizzeria_id
    WHERE ps.gender = 'female'
)
ORDER BY pizzeria_name;