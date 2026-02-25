USE MoviesBasicas;
GO

-- ==============================
-- UT5 - DML (MoviesBasicas)
-- Responde debajo de cada enunciado
-- ==============================

-- =====================================================
-- 10 EJERCICIOS INSERT
-- =====================================================

--  01) Inserta un socio nuevo indicando la lista de columnas (NIFNIE, Apellidos, Nombre, Direccion, Telefono, FechaDeAlta).
 
 INSERT INTO Socios(NIFNIE,Apellidos,Nombre,Direccion,Telefono,FechaDeAlta)
 VALUES('65656565E','Fuentes Moreno','Nombre','Falle el doum','654654654','10-06-2015');

--  02) Inserta una película nueva indicando la lista de columnas (Id, Titulo, Director, Agno, FechaCompra, precio).
 
 INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
 VALUES(567,'El down town','Down Coper',1999,'10-09-2016',15);

--  03) Inserta una película nueva SIN lista de columnas (en el orden de la tabla Peliculas).
 
 INSERT INTO Peliculas VALUES(456,'KINGKONG','Lucas Pator',2010,'10-10-2021',43);

--  04) Ejecuta SET dateformat dmy; e inserta una película con FechaCompra = '23/01/2012'.
 
 SET DATEFORMAT dmy;
 INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
 VALUES(345,'100GATOS','La vieja de los gatos de los simsoms',1992,'23/01/2012',34);

--  05) Inserta una película con Director = NULL (mantén el resto de campos con valores válidos).
 
 INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
 VALUES(565,'YOKSE',NULL,2020,'14-05-2024',10);


--  06) Inserta una película con Director = '' (cadena vacía) y un precio con dos decimales.
 
 INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
 VALUES(453,'A la buskeda de las Trabas','',2010,'23-12-2023',10.34);


--  07) Inserta una película con FechaCompra = NULL.
 
 INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
 VALUES(304,'A la buskeda de las Trabas 2','Edzóm',2020,NULL,78);

--  08) Inserta dos socios en una sola sentencia  (usando VALUES (...), (...)).
 
 INSERT INTO Socios(NIFNIE,Apellidos,Nombre,Direccion,Telefono,FechaDeAlta)
 VALUES
 ('65656565C','Marrero el gurarrero','David','Fuerteventura','617721686','12-01-2026'),
 ('79797979O','Marrero','Boris','El Sobradillo','545454544','12-01-2026');


--  09) Inserta una película cuyo título contenga una comilla simple (apostrofe) y esté escapada correctamente.
 
INSERT INTO Peliculas(Id,Titulo,Director,Agno,FechaCompra,precio)
VALUES(567,'DOWN '' PARTY','Esqioiv',2012,'23-10-2025',90);

--  10) Ejecuta SET LANGUAGE Spanish; y luego inserta un socio con FechaDeAlta de tipo datetime.
 
 SET LANGUAGE Spanish;
 INSERT INTO Socios(NIFNIE,Apellidos,Nombre,Direccion,Telefono,FechaDeAlta)
 VALUES('43454545E','My TAWER','Beby','Puerto del Rorio','654654654','10-02-2025')

 -- Select rows from a Table or View 'Peliculas' in schema 'MoviesBasicas'
SELECT *
FROM Socios;
GO
SELECT *
FROM Peliculas;
GO



-- =====================================================
-- 15 EJERCICIOS UPDATE
-- =====================================================

--  01) Cambia el precio de una película concreta identificada por Id.
 
 UPDATE Peliculas
 SET precio = 20
 WHERE Id = 2;

--  02) Cambia el Director de una película concreta identificada por Id.
 
UPDATE Peliculas
SET Director = 'Santiago Abascal'
WHERE Id = 85;


--  03) Cambia el Titulo de una película concreta identificada por Id.
 
UPDATE Peliculas
SET Titulo = 'Antipersona'
WHERE Id = 5;

--  04) Actualiza dos campos a la vez (por ejemplo Director y precio) en una película concreta por Id.
 
UPDATE Peliculas
SET Titulo = 'DOGLO', Agno = 1928
WHERE Id = 20;
--  05) Sube 2 euros el precio de todas las películas con precio < 12.
 
UPDATE Peliculas
SET precio = precio + 2
WHERE precio < 12;

--  06) Sube un 10% el precio de las películas con precio < 10.
 
UPDATE Peliculas
SET precio = precio * 1.1
WHERE precio < 10;

--  07) Baja 1 euro el precio de las películas con Agno < 1950.
 
UPDATE Peliculas
SET precio = precio + 1 
WHERE Agno < 1950;

--  08) Ejecuta SET dateformat dmy; y cambia la FechaCompra de una película concreta a '23/01/2010'.
 
SET DATEFORMAT dmy;
UPDATE Peliculas
SET FechaCompra = '23/01/2010'
WHERE Id = 567;


--  09) Establece Director = '(Desconocido)' en las películas donde Director IS NULL.
 
 UPDATE Peliculas
 SET Director = '(Desconocido)'
 WHERE Director IS NULL;

--  10) Establece Director = NULL en las películas donde Director = '' (cadena vacía).
 
    UPDATE Peliculas
    SET Director = NULL
    WHERE Director = '';

--  11) Cambia la Direccion de un socio concreto identificado por NIFNIE.
 
    UPDATE Socios
    SET Direccion = 'Calle Falsa 123'
    WHERE NIFNIE = '65656565E';

--  12) Establece Telefono = NULL en los socios cuyo Telefono sea '' (cadena vacía).
 
    UPDATE Socios
    SET Telefono = NULL
    WHERE Telefono = '';


--  13) Establece precio = 12 en las películas cuyo precio sea distinto de 12.
    
        UPDATE Peliculas
        SET precio = 12
        WHERE precio <> 12;

--  14) Actualiza el precio a 20 para películas que cumplan (Agno >= 1990 Y precio < 10). Usa paréntesis.
    
        UPDATE Peliculas
        SET precio = 20
        WHERE (Agno >= 1990 AND precio < 10);

--  15) Añade el prefijo 'CLÁSICO - ' al título de las películas anteriores a 1960, evitando duplicados (que no empiecen ya por 'CLÁSICO - ').
 
        UPDATE Peliculas
        SET Titulo = 'CLÁSICO - ' + Titulo
        WHERE Agno < 1960 AND Titulo NOT LIKE 'CLÁSICO - %';




SELECT *
FROM Socios;
GO
SELECT *
FROM Peliculas;
GO

-- =====================================================
-- 15 EJERCICIOS DELETE
-- =====================================================

--  01) Borra una película por Id.
 
    -- Delete rows from table 'Peliculas'
    DELETE FROM Peliculas
    WHERE   id = 23;
    GO

--  02) Borra un socio por NIFNIE.
 
    -- Delete rows from table 'Socios'
    DELETE FROM Socios
    WHERE 	NIFNIE = '43996453Y';
    GO
--  03) Borra todas las películas con precio < 5.
 
 DELETE FROM Peliculas
 WHERE precio < 5;

--  04) Borra las películas donde Director IS NULL.
 

 DELETE FROM Peliculas
 WHERE Director IS NULL;

--  05) Borra las películas donde Director = '' (cadena vacía).
 
 DELETE FROM Peliculas
 WHERE Director = '';

--  06) Ejecuta SET dateformat dmy; y borra películas con FechaCompra < '01/01/2010'.
 
 SET DATEFORMAT dmy;
 DELETE FROM Peliculas
 WHERE FechaCompra < '01/01/2010';

--  07) Ejecuta SET dateformat dmy; y borra socios con FechaDeAlta < '01/01/2005'.
 
  SET DATEFORMAT dmy;
  DELETE FROM Socios
  WHERE FechaDeAlta < '01/01/2005'

--  08) Borra socios con Direccion IS NULL.
 
 DELETE FROM Socios
 WHERE Direccion IS NULL;

--  09) Borra socios con Direccion = '' (cadena vacía).
 
 DELETE FROM Socios
 WHERE Direccion = '';

--  10) Borra películas cuyo Titulo contenga la palabra 'Love' (usa LIKE).
 
DELETE FROM Peliculas
WHERE Titulo LIKE '%Love%';

--  11) Borra películas que cumplan (Agno < 1930 Y precio > 10). Usa paréntesis.
 
DELETE FROM Peliculas
WHERE  (Agno < 1930) AND (precio > 10);

--  12) Borra películas que cumplan NOT (precio >= 10). Usa paréntesis.
 
 DELETE FROM Peliculas
 WHERE NOT (precio >= 10);

--  13) Borra socios cuyo apellido contenga 'ez' (usa LIKE '%ez%').
 
 DELETE FROM Socios
 WHERE apellido LIKE '%ez%';

--  14) Borra películas cuyo Titulo contenga el carácter '/' (usa LIKE).
 
 DELETE FROM Peliculas
 WHERE Titulo LIKE '%/%'

--  15) Borra películas cuyo precio sea 3 o 4 (sin usar IN).
 
DELETE FROM Peliculas
WHERE (precio = 3) OR (precio = 4);

-- =====================================================
-- 30 EJERCICIOS SELECT
-- =====================================================

--  01) Muestra Id, Titulo, Director, Agno, FechaCompra y precio de todas las películas.
 
SELECT Id, Titulo,Director,Agno,FechaCompra,Precio
FROM peliculas;

--  02) Muestra NIFNIE, Apellidos, Nombre, Direccion, Telefono y FechaDeAlta de todos los socios.
 
 SELECT NIFNIE, Apellidos, Nombre, Direccion, Telefono y FechaDeAlta
 FROM Socios;

--  03) Muestra Titulo y precio de Peliculas ordenadas por precio ascendente.
 
 SELECT Titulo, precio
 FROM Peliculas
 ORDER BY precio;

--  04) Muestra los Directores distintos (DISTINCT) de Peliculas.
 
 SELECT DISTINCT Director
 FROM Peliculas;
 

--  05) Muestra Titulo como 'Título' y precio como 'Precio (€)' usando alias.
 
 SELECT Titulo as 'Título' , precio AS 'Precio (€)'
 FROM Peliculas;

--  06) Muestra las películas con precio = 10.
 
SELECT *
FROM Peliculas
WHERE precio = 10;

--  07) Muestra las películas con precio <> 10.
 
 SELECT *
FROM Peliculas
WHERE precio <> 10;

--  08) Muestra las películas con precio > 12.
 
SELECT *
FROM Peliculas
WHERE precio > 10;

--  09) Muestra las películas con Agno < 1950.
 
 SELECT *
FROM Peliculas
WHERE Agno < 1950;

--  10) Muestra las películas con Agno >= 1950 y Agno <= 1960.
 
 SELECT *
FROM Peliculas
WHERE (Agno >= 1950) AND (Agno <= 1960);

--  11) Muestra las películas con (Agno < 1950 Y precio <= 10). Usa paréntesis.
 
 SELECT *
FROM Peliculas
WHERE (Agno < 1950) AND (precio <= 10);

--  12) Muestra las películas con (Agno < 1950 O precio <= 5). Usa paréntesis.
 
 SELECT *
FROM Peliculas
WHERE (Agno < 1950) AND (precio <= 5);

--  13) Muestra las películas con NOT (precio = 10). Usa paréntesis.
 
SELECT *
FROM Peliculas
WHERE NOT (precio <= 10);

--  14) Muestra las películas cuyo Director empiece por 'Steven' (usa LIKE).
 
SELECT *
FROM Peliculas
WHERE Director LIKE 'Steven%';

--  15) Muestra las películas cuyo Titulo contenga 'Love' (usa LIKE).
 
SELECT *
FROM Peliculas
WHERE Titulo LIKE '%Love%';

--  16) Muestra las películas cuyo Titulo contenga el carácter '/' (usa LIKE).

SELECT *
FROM Peliculas
WHERE Titulo LIKE '%/%';

--  17) Muestra los socios cuyo Apellidos empiece por 'Pérez' (usa LIKE).
 
SELECT *
FROM Socios
WHERE Apellidos LIKE 'Pérez%';

--  18) Muestra los socios cuyo Apellidos contenga un espacio (usa LIKE '% %').
 
 SELECT *
FROM Socios
WHERE Apellidos LIKE '% %';

--  19) Muestra las películas donde Director IS NULL.

SELECT *
FROM Peliculas
WHERE Director IS NULL;

--  20) Muestra las películas donde Director = '' (cadena vacía).
 
SELECT *
FROM Peliculas
WHERE Director = '';

--  21) Muestra las películas donde FechaCompra IS NULL.
 
SELECT *
FROM Peliculas
WHERE FechaCompra IS NULL;

--  22) Muestra los socios donde Direccion IS NULL.
 
SELECT *
FROM Socios
WHERE Direccion IS NULL;

--  23) Ejecuta SET dateformat dmy; y muestra las películas con FechaCompra = '01/01/2012'.

SET DATEFORMAT dmy;
SELECT *
FROM Peliculas
WHERE FechaCompra = '01/01/2012';

--  24) Ejecuta SET dateformat dmy; y muestra las películas con FechaCompra > '01/01/2012'.

SET DATEFORMAT dmy;
SELECT *
FROM Peliculas
WHERE FechaCompra > '01/01/2012';

--  25) Ejecuta SET dateformat dmy; y muestra los socios con FechaDeAlta = '16/04/2012'.

SET DATEFORMAT dmy;
SELECT *
FROM Socios
WHERE FechaDeAlta = '16/04/2012';

--  26) Muestra el idioma actual del servidor con  @@language.
 
SELECT @@language;

--  27) Cambia el idioma con SET LANGUAGE Spanish; y vuelve a mostrarlo con  @@language.
 
SET LANGUAGE 'Spanish';
SELECT @@language;

--  28) Muestra Titulo y FechaCompra en formato dd/mm/aaaa usando CONVERT (alias 'Fecha compra').

SELECT Titulo, CONVERT(VARCHAR,FechaCompra,103) AS 'Fecha compra'
FROM Peliculas;


--  29) Muestra Apellidos, Nombre y FechaDeAlta en formato dd/mm/aaaa usando CONVERT (alias 'Fecha alta').
 
SELECT Apellidos, Nombre, CONVERT(VARCHAR,FechaDeAlta,103) AS 'Fecha alta'
FROM Socios;

--  30) Muestra Titulo, precio y una columna calculada (precio * 1.21) con alias 'Precio con IVA', ordenando por esa columna de mayor a menor.
SELECT Titulo, precio, (precio * 1.21) AS 'Precio con IVA'
FROM Peliculas;