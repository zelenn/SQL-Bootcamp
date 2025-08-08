CREATE TABLE nodes (
  point1 VARCHAR not null,
  point2 VARCHAR not null,
  cost NUMERIC not null
);

INSERT INTO
  nodes (point1, point2, cost)
VALUES 
  ('a', 'b', 10),
  ('a', 'c', 15),
  ('a', 'd', 20),
  ('b', 'a', 10),
  ('b', 'c', 35),
  ('b', 'd', 25),
  ('c', 'a', 15),
  ('c', 'b', 35),
  ('c', 'd', 30),
  ('d', 'a', 20),
  ('d', 'b', 25),
  ('d', 'c', 30);

WITH
  RECURSIVE path (passed, last_point, total_cost, path_arr) AS (
    SELECT point1 || ',' || point2, point2, cost, ARRAY[point1, point2]
    FROM nodes AS n
    WHERE point1 = 'a'
    UNION ALL
    SELECT
      path.passed || ',' || n.point2, n.point2,
      path.total_cost + n.cost, path.path_arr || n.point2
    FROM path
    JOIN nodes AS n ON path.last_point = n.point1
    WHERE POSITION(n.point2 IN path.passed) = 0 OR
          (LENGTH(path.passed) = 7 AND POSITION(n.point2 IN path.passed) = 1)
  ),
  all_paths AS (
    SELECT total_cost, path_arr AS tour
    FROM path
    WHERE LENGTH(passed) = 9
  ),
  cheapest AS (
    SELECT total_cost, tour
    FROM all_paths
    WHERE total_cost = (SELECT MIN(total_cost) FROM all_paths)
  )
  SELECT * FROM cheapest
ORDER BY total_cost;
