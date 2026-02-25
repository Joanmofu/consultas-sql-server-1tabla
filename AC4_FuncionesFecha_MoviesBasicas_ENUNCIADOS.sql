USE MoviesBasicas;
GO

-- ================================================
-- UT5 - Funciones de fecha (MoviesBasicas)
-- 20 consultas SELECT
-- Responde debajo de cada enunciado
-- Funciones: GETDATE, DATEPART, DATENAME, DATEADD, DATEDIFF, DAY, MONTH, YEAR
-- Tablas: Peliculas (FechaCompra), Socios (FechaDeAlta)
-- ================================================

-- 01) Muestra la fecha y hora actuales usando GETDATE.
 
SELECT GETDATE();

-- 02) Muestra la fecha actual (sin hora) usando GETDATE y conversión a date.
 
 SELECT  CONVERT(DATE,GETDATE());

-- 03) Muestra el día del mes actual usando DAY(GETDATE()).
 
 SELECT DATEPART(DAY,GETDATE());

-- 04) Muestra el mes actual usando MONTH(GETDATE()).
 
 SELECT DATEPART(MONTH,GETDATE());

-- 05) Muestra el año actual usando YEAR(GETDATE()).
 
 SELECT DATEPART(YEAR,GETDATE());

-- 06) Muestra el nombre y el año de socio (solo el año) de cada película usando YEAR(FechadeAlta).


SELECT Nombre,DATEPART(YEAR,FechaDeAlta)
FROM  Socios;


-- 07) Muestra el título y el mes de compra (número) de cada película usando MONTH(FechaCompra).
 
SELECT Titulo,MONTH(FechaCompra)
FROM Peliculas;

-- 08) Muestra el título y el día de compra (número) de cada película usando DAY(FechaCompra).
 
 SELECT Titulo,DAY(FechaCompra)
FROM Peliculas;

-- 09) Muestra el NIFNIE y el año de alta de cada socio usando YEAR(FechaDeAlta).
 
SELECT NIFNIE, YEAR(FechaDeAlta)
FROM Socios;

-- 10) Muestra el NIFNIE y el mes de alta de cada socio usando MONTH(FechaDeAlta).
 
SELECT NIFNIE, MONTH(FechaDeAlta)
FROM Socios;

-- 11) Muestra el título y el trimestre (1-4) de la compra usando DATEPART(quarter, FechaCompra).
 
SELECT Titulo, DATEPART(QUARTER,FechaCompra)
FROM Peliculas;

-- 12) Muestra el título y el número de semana del año de la compra usando DATEPART(week, FechaCompra).
 
 SELECT Titulo,DATEPART(WEEK,FechaCompra)
 FROM Peliculas;

-- 13) Muestra el título y el nombre del mes de compra usando DATENAME(month, FechaCompra).
 
 SELECT Titulo,DATENAME(MONTH,FechaCompra)
 FROM Peliculas;

-- 14) Muestra el NIFNIE y el nombre del día de la semana de su alta usando DATENAME(weekday, FechaDeAlta).
 
 SELECT NIFNIE, DATENAME(DAY,FechaDeAlta)
 FROM Socios;

-- 15) Muestra el título y la fecha de compra más 30 días usando DATEADD(day, 30, FechaCompra).
 
 SELECT Titulo,DATEADD(DAY,30,FechaCompra)
 FROM Peliculas;

-- 16) Muestra el NIFNIE y la fecha de alta menos 7 días usando DATEADD(day, -7, FechaDeAlta).
 
SELECT NIFNIE, DATEADD(DAY,-7,FechaDeAlta)
FROM Socios;


-- 17) Muestra el título y la antigüedad en días desde la compra hasta hoy usando DATEDIFF(day, FechaCompra, GETDATE()).
 
 SELECT Titulo, DATEDIFF(DAY,FechaCompra,GETDATE())
 FROM Peliculas;

-- 18) Muestra el NIFNIE y la antigüedad en meses desde el alta hasta hoy usando DATEDIFF(month, FechaDeAlta, GETDATE()).
 
SELECT NIFNIE, DATEDIFF(MONTH,FechaDeAlta,GETDATE())
FROM Socios;


-- 19) Muestra las películas compradas en el año 2012 usando YEAR(FechaCompra) en el WHERE.
 
 SELECT *
 FROM Peliculas
 WHERE YEAR(FechaCompra) = 2012;

-- 20) Muestra los socios dados de alta en el mes 4 (abril) de cualquier año usando MONTH(FechaDeAlta) en el WHERE.
 
SELECT *
FROM Socios
WHERE MONTH(FechaDeAlta) = 4;