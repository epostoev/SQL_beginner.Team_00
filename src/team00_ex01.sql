 WITH RECURSIVE paths AS (
	SELECT ARRAY[point1] AS tour,
		cost AS total_cost,
		point1,
		point2
	FROM tsp 
	WHERE point1 = 'a'
	
	UNION 
	
	SELECT ARRAY_APPEND(prev.tour, curr.point1) AS tour,
		prev.total_cost + curr.cost AS total_cost,
		curr.point1,
		curr.point2
	FROM tsp AS curr
	JOIN paths AS prev ON prev.point2 = curr.point1 
	WHERE NOT curr.point1 = ANY (tour)
),

all_point_path AS (
	SELECT *  
	FROM paths 
	WHERE point2 = 'a' 
		AND ARRAY_LENGTH(tour, 1) = (SELECT COUNT(DISTINCT(point1)) FROM tsp)
),

min_sum AS (
	SELECT MIN(total_cost) 
	FROM all_point_path
),

max_sum AS (
	SELECT MAX(total_cost) 
	FROM all_point_path
)

SELECT total_cost,
	ARRAY_APPEND(tour, 'a') AS tour
FROM all_point_path
WHERE total_cost IN ((SELECT * FROM min_sum), (SELECT * FROM max_sum))
ORDER BY total_cost, tour;

