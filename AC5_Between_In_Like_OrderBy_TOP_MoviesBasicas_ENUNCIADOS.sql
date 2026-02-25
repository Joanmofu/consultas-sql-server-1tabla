USE MoviesBasicas;
GO

-- ================================================
-- UT5 - Filtros y ordenación (MoviesBasicas)
-- 20 consultas SELECT
-- Responde debajo de cada enunciado
-- Practica: BETWEEN, IN, LIKE, ORDER BY, TOP
-- Tablas: Peliculas, Socios
-- ================================================

-- 01) Muestra las películas cuyo precio esté ENTRE 5 y 10 (incluidos) usando BETWEEN.
 
SELECT *
FROM Peliculas
WHERE precio BETWEEN 5 AND 10;

-- 02) Muestra las películas cuyo año (Agno) esté ENTRE 1950 y 1970 usando BETWEEN.
 
 SELECT *
 FROM Peliculas
 WHERE Agno BETWEEN 1950 AND 1970;

-- 03) Muestra los socios cuya FechaDeAlta esté ENTRE '2012-01-01' y '2012-12-31' usando BETWEEN.
 
 SELECT *
 FROM Socios
 WHERE FechaDeAlta BETWEEN '2012-01-01' AND '2012-12-31';

-- 04) Muestra las películas con precio EN (5, 10, 12) usando IN.
 
SELECT *
FROM Peliculas
WHERE precio IN (5,10,12);

-- 05) Muestra las películas con Agno EN (1999, 2000, 2001) usando IN.
 
SELECT *
FROM Peliculas
WHERE Agno IN (1999,2000,2001);


-- 06) Muestra los socios cuyo NIFNIE esté EN una lista de 3 NIFs (elige 3 NIFs que existan) usando IN.
 
SELECT *
FROM Socios
WHERE NIFNIE IN ('67385963B','69241320G','71197567D');

-- 07) Muestra las películas cuyo Titulo empiece por 'The' usando LIKE.
 
 SELECT *
 FROM Peliculas
 WHERE Titulo LIKE 'El%'

-- 08) Muestra las películas cuyo Titulo termine en 'man' usando LIKE.
 
 SELECT *
 FROM Peliculas
 WHERE Titulo LIKE '%hombre';

-- 09) Muestra las películas cuyo Director contenga 'Steven' usando LIKE.
 
SELECT *
FROM Peliculas
WHERE Director LIKE 'Steven%';

-- 10) Muestra los socios cuyo Apellidos contenga 'ez' usando LIKE.
 
SELECT *
FROM Socios
WHERE Apellidos LIKE '%ez%';

-- 11) Muestra las películas cuyo Titulo contenga un espacio usando LIKE.
 
SELECT *
FROM Peliculas
WHERE Titulo LIKE '% %';


-- 12) Muestra las películas cuyo Titulo contenga el carácter '/' usando LIKE.
 
SELECT *
FROM Peliculas 
WHERE Titulo   LIKE '%/%';

-- 13) Muestra los socios cuyo Apellidos tengan exactamente 5 caracteres usando LIKE y comodines.
 
 SELECT *
 FROM Socios
 WHERE Apellidos LIKE '-----';

-- 14) Muestra las películas con precio ENTRE 8 y 15 y ordénalas por precio ASC usando ORDER BY.
 
SELECT *
FROM Peliculas
WHERE precio BETWEEN 8 AND 15
ORDER BY precio;

-- 15) Muestra las películas del rango de años ENTRE 1980 y 2000 y ordénalas por Agno DESC.
 
  
SELECT *
FROM Peliculas
WHERE Agno BETWEEN 1980 AND 2000
ORDER BY Agno;

-- 16) Muestra los socios cuyo Apellidos empiecen por 'G' y ordénalos por Apellidos ASC, Nombre ASC.
 
SELECT *
FROM Socios
WHERE Apellidos LIKE 'G%'
ORDER BY Apellidos,Nombre;

-- 17) Muestra las películas con Director EN ('Steven Spielberg', 'Christopher Nolan', 'Quentin Tarantino') usando IN.
 
SELECT *
FROM Peliculas
WHERE Director IN ('Steven Spielberg', 'Christopher Nolan', 'Quentin Tarantino');

-- 18) Muestra las películas con precio NO EN (10, 12) usando NOT IN.
 
 SELECT *
 FROM Peliculas
 WHERE precio NOT BETWEEN 10 AND 12;

-- 19) Muestra las películas cuyo Agno esté ENTRE 1960 y 1970 y cuyo precio esté EN (8, 9, 10, 11, 12). Ordena por precio DESC y Titulo ASC.
 
 SELECT *
 FROM Peliculas
 WHERE Agno BETWEEN 1960 AND 1970 AND precio IN (8, 9, 10, 11, 12)
 ORDER BY precio DESC , Titulo ;

-- 20) Muestra los socios cuya Direccion contenga 'C/' o 'Avda' (usa LIKE con OR) y ordénalos por FechaDeAlta DESC.

SELECT *
FROM Socios
WHERE Direccion LIKE 'C/%' OR Direccion LIKE 'Avda%'
ORDER BY FechaDeAlta;

-- 21) Muestra las 5 películas más baratas usando TOP (5) y ORDER BY precio ASC.
 
SELECT TOP 5 *
FROM Peliculas
ORDER BY precio;

-- 22) Muestra las 5 películas más caras usando TOP (5) y ORDER BY precio DESC.
 
SELECT TOP 5 *
FROM Peliculas
ORDER BY precio DESC;

-- 23) Muestra el 10 PERCENT de películas más caras usando TOP (10) PERCENT y ORDER BY precio DESC.
 
SELECT TOP (10) PERCENT *
FROM Peliculas
ORDER BY precio DESC;

-- 24) Muestra el 20 PERCENT de películas más antiguas usando TOP (20) PERCENT y ORDER BY Agno ASC.
 
SELECT TOP (20) PERCENT *
FROM Peliculas
ORDER BY Agno;

-- 25) Muestra las 3 películas más caras incluyendo empates con TOP (3) WITH TIES y ORDER BY precio DESC.
 
SELECT TOP 3 WITH TIES  *
FROM Peliculas
ORDER BY precio DESC;

-- 26) Muestra los 5 socios más recientes por FechaDeAlta incluyendo empates con TOP (5) WITH TIES y ORDER BY FechaDeAlta DESC.
 
SELECT TOP 5 WITH TIES *
FROM Socios
ORDER BY FechaDeAlta DESC;