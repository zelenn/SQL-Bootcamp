-- session 1
BEGIN;
UPDATE pizzeria SET rating = 4 WHERE name = 'Dominos';
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
COMMIT;
SELECT SUM(rating) FROM pizzeria;

-- session 2
BEGIN;
UPDATE pizzeria SET rating = 3 WHERE name = 'Pizza Hut';
UPDATE pizzeria SET rating = 3 WHERE name = 'Dominos';
COMMIT; 


----------------order

-- session 1
BEGIN;
-- session 2
BEGIN;
-- session 1
UPDATE pizzeria SET rating = 4 WHERE name = 'Dominos';
-- session 2
UPDATE pizzeria SET rating = 3 WHERE name = 'Pizza Hut';
-- session 1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
-- session 2
UPDATE pizzeria SET rating = 3 WHERE name = 'Dominos';
-- session 1
COMMIT;
-- session 2
COMMIT;