CREATE VIEW v_person_females AS 
SELECT * 
FROM person 
WHERE gender = 'female'; 

CREATE VIEW v_person_males AS 
SELECT * 
FROM person 
WHERE gender = 'male'; 
