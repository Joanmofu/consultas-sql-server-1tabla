USE parobasicas;
GO

-- ================================================
-- UT5 - GROUP BY + Agregación (ParoBasicas)
-- 20 consultas SELECT
-- Responde debajo de cada enunciado
-- Practica: GROUP BY (solo), luego GROUP BY + WHERE
-- Funciones: COUNT, MIN, MAX, AVG
-- Además: ORDER BY
-- Tabla: DatosCompletosTabla (CA, Provincia, ISLA, Municipio, Fecha, Padron, TotalParoRegistrado)
-- ================================================

-- 01) Muestra por cada Comunidad Autónoma (CA) el número de registros y el paro medio (AVG) ordenado por CA.

SELECT CA, COUNT(*) AS NumRegistros, AVG(TotalParoRegistrado) AS ParoMedio
FROM DatosCompletosTabla
GROUP BY CA
ORDER BY CA;



-- 02) Muestra por cada Provincia el padrón medio (AVG) ordenado de mayor a menor padrón medio.
 
 SELECT Provincia, AVG(Padron) AS padronmedio
 FROM DatosCompletosTabla
 GROUP BY Provincia
 ORDER BY AVG(Padron);

-- 03) Muestra por cada Provincia el paro mínimo (MIN) y el paro máximo (MAX) ordenado por Provincia.
 
 SELECT Provincia, MIN(Padron) AS PAROMINIMO, MAX(Padron) AS PadronMaximo
 FROM DatosCompletosTabla
 GROUP BY Provincia
 ORDER BY Provincia;

-- 04) Muestra por cada CA y Provincia cuántos registros hay (COUNT) ordenado por CA y Provincia.
 
SELECT CA,Provincia, COUNT(*) AS NumRegistros
FROM DatosCompletosTabla
GROUP BY CA,Provincia
ORDER BY CA,Provincia;

-- 05) Muestra por cada Municipio el paro máximo (MAX) registrado y ordénalo de mayor a menor paro máximo.
 
 
 SELECT Municipio, MIN(TotalParoRegistrado) AS PAROMINIMO, MAX(TotalParoRegistrado) AS ParoMaximo
 FROM DatosCompletosTabla
 GROUP BY Municipio
 ORDER BY MAX(Padron) DESC;

-- 06) Muestra por cada Municipio el paro medio (AVG) y ordénalo de mayor a menor paro medio.
 
  
 SELECT Municipio, AVG(TotalParoRegistrado) AS padronmedio
 FROM DatosCompletosTabla
 GROUP BY Municipio
 ORDER BY AVG(Padron) DESC;

-- 07) Muestra por cada año (YEAR(Fecha)) el paro medio (AVG) y ordénalo por año ascendente.
 
 SELECT YEAR(Fecha) AS Auio ,AVG(TotalParoRegistrado) AS PadronMedio
 FROM DatosCompletosTabla
GROUP BY YEAR(Fecha)
 ORDER BY YEAR(Fecha) DESC;

-- 08) Muestra por cada año (YEAR(Fecha)) el paro máximo (MAX) y ordénalo de mayor a menor paro máximo.
 
 SELECT YEAR(Fecha) AS Auio ,MAX(TotalParoRegistrado) AS PadronMaximo
 FROM DatosCompletosTabla
GROUP BY YEAR(Fecha)
 ORDER BY MAX(Padron) DESC;

-- 09) Muestra por cada mes (MONTH(Fecha)) el paro medio (AVG) y ordénalo por mes ascendente.
 
 
 SELECT MONTH(Fecha) AS Mes ,AVG(TotalParoRegistrado) AS PadronMedio
 FROM DatosCompletosTabla
GROUP BY MONTH(Fecha)
 ORDER BY MONTH(Fecha) ;

-- 10) Muestra por cada CA y año (YEAR(Fecha)) el paro medio (AVG) y ordénalo por CA y año.
 
SELECT CA, YEAR(Fecha) AS auio , AVG(TotalParoRegistrado)
FROM DatosCompletosTabla
GROUP BY CA, YEAR(Fecha)
ORDER BY CA, YEAR(Fecha);

-- 11) (WHERE + GROUP BY) Muestra en Canarias el paro medio (AVG) por Isla (ISLA) y ordénalo de mayor a menor paro medio.
SELECT  AVG(TotalParoRegistrado) , Isla
FROM DatosCompletosTabla
WHERE CA = 'Canarias'
GROUP BY ISLA
ORDER BY AVG(TotalParoRegistrado)  DESC;


-- 12) (WHERE + GROUP BY) Muestra en Canarias y en la isla de Tenerife el paro máximo (MAX) por Municipio, ordenado de mayor a menor.
 
SELECT  MAX(TotalParoRegistrado) , Isla
FROM DatosCompletosTabla
WHERE CA = 'Canarias'
GROUP BY ISLA
ORDER BY MAX(TotalParoRegistrado)  DESC;

-- 13) (WHERE + GROUP BY) Muestra en el año 2012 el paro medio (AVG) por Provincia y ordénalo de mayor a menor.
 
SELECT Provincia , AVG(TotalParoRegistrado) AS ParoMedio
FROM DatosCompletosTabla
WHERE YEAR(Fecha) = 2012
GROUP BY Provincia
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 14) (WHERE + GROUP BY) Muestra las Provincias con padrón >= 20000: cuenta cuántos municipios distintos aparecen por provincia (COUNT DISTINCT) y ordénalo de mayor a menor.
 
 SELECT Provincia , COUNT( DISTINCT Municipio) AS NumMunicipio
FROM DatosCompletosTabla
WHERE Padron >= 20000
GROUP BY Provincia
ORDER BY COUNT( DISTINCT Municipio) DESC;

-- 15) (WHERE + GROUP BY) Muestra solo las Provincias 'Las Palmas' y 'Santa Cruz de Tenerife': calcula el paro medio (AVG) por Isla y ordénalo por Provincia e Isla.
 
 SELECT Provincia, Isla, AVG(TotalParoRegistrado) AS ParoMedio
FROM DatosCompletosTabla
WHERE Provincia = 'Las Palmas' OR Provincia = 'Santa Cruz de Tenerife'
GROUP BY Provincia, Isla
ORDER BY Provincia, Isla;
-- 16) (WHERE + GROUP BY) Muestra para el mes de febrero (MONTH(Fecha)=2) el paro medio (AVG) por CA y ordénalo de mayor a menor.
 
 SELECT  CA,  AVG(TotalParoRegistrado) AS ParoMedio
FROM DatosCompletosTabla
WHERE MONTH(Fecha) = 2
GROUP BY CA
ORDER BY AVG(TotalParoRegistrado) DESC;

-- 17) (WHERE + GROUP BY) Muestra solo registros con TotalParoRegistrado >= 1000: por Provincia calcula COUNT, MIN y MAX de TotalParoRegistrado y ordénalo por COUNT desc.
 
SELECT Provincia , COUNT(TotalParoRegistrado) , MIN(TotalParoRegistrado) , MAX(TotalParoRegistrado) 
FROM DatosCompletosTabla
WHERE TotalParoRegistrado >= 1000
GROUP BY Provincia
ORDER BY COUNT(TotalParoRegistrado) DESC;


-- 18) (WHERE + GROUP BY) Muestra los municipios cuyo nombre empiece por 'San ' (LIKE): calcula el paro medio (AVG) por Provincia y ordénalo de mayor a menor.
 
 SELECT  AVG(TotalParoRegistrado) , Provincia
 FROM DatosCompletosTabla
 WHERE Municipio LIKE 'San%'
 GROUP BY Provincia
 ORDER BY AVG(TotalParoRegistrado) DESC;

-- 19) (WHERE + GROUP BY) Muestra a partir del año 2013 (YEAR(Fecha) >= 2013) el paro máximo (MAX) por CA y ordénalo de mayor a menor.
 
 SELECT CA , MAX(TotalParoRegistrado)
 FROM DatosCompletosTabla
 WHERE YEAR(Fecha) >= 2013
 GROUP BY CA
 ORDER BY  MAX(TotalParoRegistrado) DESC;

-- 20) (WHERE + GROUP BY) Muestra en Canarias y en el año 2011 el paro medio (AVG) por Isla y ordénalo de mayor a menor.
 
SELECT Isla, AVG(TotalParoRegistrado)
FROM DatosCompletosTabla
WHERE CA = 'Canarias' AND YEAR(Fecha) = 2011
GROUP BY ISLA
ORDER BY AVG(TotalParoRegistrado) DESC;    
