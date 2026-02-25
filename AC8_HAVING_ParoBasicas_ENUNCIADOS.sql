USE parobasicas;
GO

-- ================================================
-- UT5 - HAVING (ParoBasicas)
-- 15 consultas SELECT
-- Responde debajo de cada enunciado
-- Practica: GROUP BY + HAVING (con COUNT, MIN, MAX, AVG)
-- Además: ORDER BY
-- Tabla: DatosCompletosTabla (CA, Provincia, ISLA, Municipio, Fecha, Padron, TotalParoRegistrado)
-- ================================================

-- 01) Muestra las Provincias que tengan MÁS de 1000 registros (COUNT(*)) usando HAVING. Ordena por número de registros DESC.

SELECT Provincia, COUNT(*) AS Resgistros
FROM DatosCompletosTabla
GROUP BY Provincia
HAVING COUNT(*) > 1000

-- 02) Muestra los Municipios cuya media de paro (AVG) sea mayor o igual que 500 usando HAVING. Ordena por paro medio DESC.
 
SELECT Municipio , AVG(TotalParoRegistrado) AS ParoMedio 
FROM DatosCompletosTabla
GROUP BY Municipio 
HAVING AVG(TotalParoRegistrado) >= 500
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 03) Muestra las Islas (ISLA) con paro máximo (MAX) superior a 2000 usando HAVING. Ordena por paro máximo DESC.
 
 SELECT ISLA,  MAX(TotalParoRegistrado)
 FROM DatosCompletosTabla
 GROUP BY ISLA 
 HAVING MAX(TotalParoRegistrado) > 2000
 ORDER BY MAX(TotalParoRegistrado) DESC;


-- 04) Muestra las CCAA (CA) con paro medio (AVG) superior a 3000 usando HAVING. Ordena por paro medio DESC.
 
SELECT CA , AVG(TotalParoRegistrado)
FROM DatosCompletosTabla
GROUP BY CA
HAVING AVG(TotalParoRegistrado) > 3000
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 05) Muestra las Provincias cuyo padrón medio (AVG(Padron)) sea mayor que 50000 usando HAVING. Ordena por padrón medio DESC.
 
SELECT Provincia
FROM DatosCompletosTabla
GROUP BY Provincia
HAVING AVG(Padron) > 50000
ORDER BY AVG(Padron);

-- 06) Muestra los Municipios que aparezcan en 12 o más meses distintos (COUNT DISTINCT MONTH(Fecha)) usando HAVING.

SELECT Municipio, COUNT(DISTINCT (MONTH(Fecha)) )
FROM DatosCompletosTabla
GROUP BY Municipio
HAVING COUNT(DISTINCT (MONTH(Fecha)) ) > 12;

SQL

-- 07) Muestra las Provincias que tengan al menos 50 municipios distintos (COUNT DISTINCT Municipio) usando HAVING. Ordena por municipios distintos DESC.
 
SELECT Provincia
FROM DatosCompletosTabla
GROUP BY Provincia
HAVING COUNT(DISTINCT Municipio) > 50 
ORDER BY COUNT(DISTINCT Municipio) DESC;

-- 08) Muestra por CA y año (YEAR(Fecha)) solo los grupos donde el paro medio (AVG) sea mayor que 4000 usando HAVING. Ordena por paro medio DESC.
 
SELECT CA , YEAR(Fecha)
FROM DatosCompletosTabla
GROUP BY CA , YEAR(Fecha)
HAVING AVG(TotalParoRegistrado) > 4000
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 09) Muestra por Provincia y año (YEAR(Fecha)) solo los grupos donde el paro máximo (MAX) sea mayor que 6000 usando HAVING. Ordena por paro máximo DESC.
 
SELECT Provincia , YEAR(Fecha)
FROM DatosCompletosTabla
GROUP BY Provincia , YEAR(Fecha)
HAVING MAX(TotalParoRegistrado) > 6000
ORDER BY MAX(TotalParoRegistrado) DESC;

-- 10) Muestra los Municipios cuyo paro mínimo (MIN) sea 0 usando HAVING. Ordena por municipio.
 
SELECT Municipio 
FROM DatosCompletosTabla
GROUP BY Municipio
HAVING MIN(TotalParoRegistrado) = 0
ORDER BY Municipio;

-- 11) Muestra las Islas que tengan más de 10 municipios distintos (COUNT DISTINCT Municipio) usando HAVING. Ordena por número de municipios DESC.
 
SELECT ISLA
FROM DatosCompletosTabla
GROUP BY ISLA
HAVING COUNT(DISTINCT Municipio) > 10 
ORDER BY COUNT(DISTINCT Municipio) DESC;

-- 12) Muestra las Provincias con más de 2000 registros y con paro medio mayor de 1000 (HAVING con dos condiciones). Ordena por paro medio DESC.
 
SELECT Provincia
FROM DatosCompletosTabla
GROUP BY Provincia 
HAVING COUNT(*) >  2000 AND AVG(TotalParoRegistrado) > 1000
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 13) Muestra las CCAA cuya diferencia entre paro máximo y mínimo (MAX - MIN) sea mayor que 5000 usando HAVING. Ordena por la diferencia DESC.
 
SELECT CA , (MAX(TotalParoRegistrado) - MIN(TotalParoRegistrado))
FROM DatosCompletosTabla
GROUP BY CA
HAVING (MAX(TotalParoRegistrado) - MIN(TotalParoRegistrado)) > 5000 
ORDER BY (MAX(TotalParoRegistrado) - MIN(TotalParoRegistrado));

-- 14) Muestra los Municipios donde el padrón medio sea mayor o igual que 20000 y el paro medio sea mayor o igual que 800 (HAVING con dos AVG). Ordena por paro medio DESC.
 
SELECT Municipio, AVG(Padron),  AVG(TotalParoRegistrado)
FROM DatosCompletosTabla
GROUP BY Municipio
HAVING AVG(Padron) >= 20000 AND AVG(TotalParoRegistrado) >= 800
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 15) Muestra las Provincias que tengan al menos 3 islas distintas (COUNT DISTINCT ISLA) usando HAVING. Ordena por número de islas DESC.
 
SELECT Provincia 
FROM DatosCompletosTabla
GROUP BY Provincia
HAVING COUNT(DISTINCT ISLA) >= 3
ORDER BY   COUNT(DISTINCT ISLA) DESC; 