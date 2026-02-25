USE MoviesBasicas;
GO

-- ================================================
-- UT5 - Funciones agregadoras (MoviesBasicas)
-- 15 consultas SELECT
-- Responde debajo de cada enunciado
-- Practica: COUNT, MIN, MAX, AVG
-- Tablas: Peliculas, Socios
-- ================================================

-- 01) Cuenta cuántas películas hay en la tabla Peliculas usando COUNT(*).
 
SELECT COUNT(*)
FROM Peliculas;

-- 02) Cuenta cuántas películas tienen Director NO NULO usando COUNT(Director).
 
 SELECT COUNT(Director)
FROM Peliculas
WHERE Director IS NULL;

-- 03) Cuenta cuántas películas tienen FechaCompra NO NULA usando COUNT(FechaCompra).
  
 SELECT COUNT(FechaCompra)
FROM Peliculas
WHERE FechaCompra IS NULL;


-- 04) Muestra el precio mínimo de todas las películas usando MIN(precio).
 
  
 SELECT MIN(precio)
FROM Peliculas;

-- 05) Muestra el precio máximo de todas las películas usando MAX(precio).
  
 SELECT MAX(precio)
FROM Peliculas; 


-- 06) Muestra el precio medio de todas las películas usando AVG(precio).
 
   
 SELECT AVG(precio)
FROM Peliculas;

-- 07) Muestra el año (Agno) mínimo y máximo de las películas usando MIN y MAX.
 
 SELECT MIN(Agno), MAX(Agno)
 FROM Peliculas;

-- 08) Muestra el precio medio de las películas compradas en 2012 usando AVG y YEAR(FechaCompra) en el WHERE.
 
SELECT AVG(precio)
FROM Peliculas
WHERE   Agno = 2012;

-- 09) Cuenta cuántos socios hay en la tabla Socios usando COUNT(*).
 
 SELECT COUNT(*)
 FROM Socios;

-- 10) Cuenta cuántos socios tienen Telefono NO NULO usando COUNT(Telefono).
 
 SELECT COUNT(*)
 FROM Socios
 WHERE Telefono IS NOT NULL;

-- 11) Muestra la FechaDeAlta mínima y máxima de los socios usando MIN y MAX.
 
SELECT MIN(FechaDeAlta),MAX(FechaDeAlta)
FROM Socios;

-- 12) Muestra cuántas películas hay por cada Director (usa COUNT(*) y GROUP BY Director).
 
SELECT COUNT(*)
FROM Peliculas
GROUP BY Director;

-- 13) Muestra el precio medio por Director (usa AVG(precio) y GROUP BY Director).
 
SELECT Director, AVG(precio)
FROM Peliculas
GROUP BY Director;

-- 14) Muestra los Directores que tienen 3 o más películas (usa GROUP BY y HAVING con COUNT).
 
SELECT Director
FROM Peliculas
GROUP BY Director
HAVING COUNT(*) >= 3;

-- 15) Muestra el Director con el precio medio más alto (usa AVG(precio), GROUP BY y ORDER BY con TOP 1).
 
SELECT TOP 1 Director ,AVG(precio)
FROM Peliculas
GROUP BY Director
ORDER BY AVG(precio) DESC;