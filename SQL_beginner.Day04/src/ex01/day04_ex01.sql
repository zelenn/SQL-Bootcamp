SELECT name 
FROM v_person_females 
UNION 
SELECT name 
FROM v_person_males 
ORDER BY name;