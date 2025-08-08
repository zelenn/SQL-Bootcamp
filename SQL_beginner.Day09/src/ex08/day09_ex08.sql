DROP FUNCTION IF EXISTS fnc_fibonacci;
CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE(num INTEGER) AS $$
    WITH RECURSIVE fib(num1, num2) AS (
        VALUES (0, 1)
        UNION ALL
        SELECT GREATEST(num1, num2), num1 + num2
        FROM fib
        WHERE num2 < pstop
    )
    SELECT num1 FROM fib;
$$ LANGUAGE sql;

select * from fnc_fibonacci(100);
select * from fnc_fibonacci();