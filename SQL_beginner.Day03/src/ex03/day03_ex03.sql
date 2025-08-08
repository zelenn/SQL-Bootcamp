(
    SELECT pz.name AS pizzeria_name
    FROM person ps
    INNER JOIN person_visits pv ON ps.id = pv.person_id
    INNER JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE ps.gender = 'female'
    EXCEPT ALL
    SELECT pz.name
    FROM person ps
    INNER JOIN person_visits pv ON ps.id = pv.person_id
    INNER JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE ps.gender = 'male'
)
UNION ALL
(
    SELECT pz.name
    FROM person ps
    INNER JOIN person_visits pv ON ps.id = pv.person_id
    INNER JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE ps.gender = 'male'
    EXCEPT ALL
    SELECT pz.name
    FROM person ps
    INNER JOIN person_visits pv ON ps.id = pv.person_id
    INNER JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    WHERE ps.gender = 'female'
)
ORDER BY pizzeria_name;
