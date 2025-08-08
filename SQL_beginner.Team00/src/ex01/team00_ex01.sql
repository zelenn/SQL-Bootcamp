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
  ),
  expensive AS (
    SELECT total_cost, tour
    FROM all_paths
    WHERE total_cost = (SELECT MAX(total_cost) FROM all_paths)
  )
SELECT DISTINCT *
FROM (
  SELECT * FROM cheapest
  UNION ALL
  SELECT * FROM expensive
) AS combined_results
ORDER BY total_cost;
