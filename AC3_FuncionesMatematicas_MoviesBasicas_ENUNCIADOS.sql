USE MoviesBasicas;
GO

-- ================================================
-- UT5 - Funciones matemáticas (MoviesBasicas)
-- 10 consultas SELECT
-- Responde debajo de cada enunciado
-- Funciones: ABS, CEILING, FLOOR, POWER, ROUND
-- ================================================

-- 01) Muestra el precio original y su valor absoluto usando ABS (haz que sea negativo multiplicando por -1 en la expresión).
 
 SELECT Precio, ABS(Precio)
 FROM Peliculas;
 

-- 02) Muestra el precio original y el redondeo hacia arriba usando CEILING.
 
 SELECT Precio, CEILING(Precio)
 FROM Peliculas;
 

-- 03) Muestra el precio original y el redondeo hacia abajo usando FLOOR.
 
  
 SELECT Precio, FLOOR(Precio)
 FROM Peliculas;
 

-- 04) Muestra el precio original y el precio redondeado a 0 decimales usando ROUND.
 
 
 SELECT Precio, ROUND(Precio,0)
 FROM Peliculas;
 

-- 05) Muestra el precio original y el precio redondeado a 2 decimales usando ROUND.
 
  SELECT Precio, ROUND(Precio,2)
 FROM Peliculas;

-- 06) Muestra el precio original y el precio redondeado a 1 decimal usando ROUND.
  SELECT Precio, ROUND(Precio,1)
 FROM Peliculas;

-- 07) Muestra el año (Agno) y su cuadrado usando POWER.
 
SELECT Agno, POWER(Agno,2)
FROM Peliculas;

-- 08) Muestra el Id y el Id elevado a 3 usando POWER.
 
SELECT Id, POWER(Id,3)
FROM Peliculas;

-- 09) Muestra el precio y la diferencia entre el precio y su redondeo a 0 decimales (usa ABS y ROUND).
 
SELECT Precio , ABS(Precio)  - ROUND(Precio,0)
FROM Peliculas;

-- 10) Muestra el precio y una columna calculada “precio con descuento 15%”, redondeada a 2 decimales usando ROUND.
 
SELECT Precio, ROUND(Precio * 0.85,2) AS "Precio con descuento"
FROM Peliculas;