WITH RECURSIVE nodes(i, path, city_1, city_2, cost) AS (
	SELECT 1, city_1 AS path,
	city_1, city_2, cost
-- изначальная выборка, запиываем в путь город "а"
	FROM arcs
	WHERE city_1 = 'a'
	UNION 
	SELECT i+1, CONCAT(nodes.path, ',', arcs.city_1) AS path,
	arcs.city_1, arcs.city_2,
	nodes.cost + arcs.cost
-- на итерациях, добавляем к пути первый город из прикрепленной таблицы путей(arcs) 
-- он же второй город в nodes, по нему связаны таблицы и обновляем цену
	FROM  nodes
		JOIN arcs ON nodes.city_2 = arcs.city_1 
	WHERE path NOT LIKE CONCAT('%', arcs.city_1, '%') --исключает строку с добавленным городом и останавливает цикл, когда города кончатся
), rows AS (
	SELECT cost AS total_cost,
		CONCAT('{', path, ',', city_2, '}') AS tour
		FROM nodes
		WHERE i = 4 AND city_2 = 'a'
--берем строки из маршрутов, в которых счетчик дошел до 4 и город во стором столбце a 
)
SELECT * FROM rows
WHERE total_cost = (SELECT MIN(total_cost) FROM rows)
ORDER BY total_cost, tour





