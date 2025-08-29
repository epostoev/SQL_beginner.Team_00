CREATE TABLE arcs (
	city_1 VARCHAR,
	city_2 VARCHAR,
	cost INTEGER
);

INSERT INTO arcs (city_1, city_2, cost)
VALUES ('a', 'c', 10),
	('b', 'a', 10),
	('a', 'c', 15),
	('c', 'a', 15),
	('a', 'd', 20),
	('d', 'a', 20),
	('b', 'c', 35),
	('c', 'b', 35),
	('b', 'd', 25), 
	('d', 'b', 25),
	('c', 'd', 30),
	('d', 'c', 30);