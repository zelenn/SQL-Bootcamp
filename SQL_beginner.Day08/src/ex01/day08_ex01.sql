 -- session 1
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT * FROM pizzeria WHERE  name  = 'Pizza Hut';
UPDATE pizzeria SET rating = 4 WHERE name  = 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE  name  = 'Pizza Hut';

-- session 2
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT * FROM pizzeria WHERE  name  = 'Pizza Hut';
UPDATE pizzeria SET rating = 3.6 WHERE name  = 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE  name  = 'Pizza Hut';


----------------order

-- session 1
SHOW TRANSACTION ISOLATION LEVEL;
-- session 2
SHOW TRANSACTION ISOLATION LEVEL;
-- session 1
BEGIN;
-- session 2
BEGIN;
-- session 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- session 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- session 1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
-- session 2
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- session 1
COMMIT;
-- session 2
COMMIT;
-- session 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- session 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';