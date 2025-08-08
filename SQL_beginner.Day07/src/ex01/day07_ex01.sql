SELECT p.name, COUNT(*) AS count_of_visits
FROM person_visits
JOIN person p ON p.id = person_visits.person_id
GROUP BY p.name
ORDER BY count_of_visits DESC, p.name ASC
LIMIT 4;