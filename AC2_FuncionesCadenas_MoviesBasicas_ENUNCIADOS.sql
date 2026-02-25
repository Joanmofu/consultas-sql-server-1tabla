USE MoviesBasicas;
GO

-- ================================================
-- UT5 - Funciones de cadenas (MoviesBasicas)
-- 30 consultas SELECT
-- Responde debajo de cada enunciado
-- ================================================

-- 01) Muestra el título y los 5 primeros caracteres usando SUBSTRING.
 
 -- Select rows from a Table or View 'Peliculas' in schema ''
SELECT SUBSTRING(Titulo,1,5)
FROM Peliculas;

 GO

-- 02) Muestra el título y 4 caracteres empezando en la posición 3 usando SUBSTRING.
 
SELECT Titulo,SUBSTRING(Titulo,3,4)
FROM Peliculas;


-- 03) Muestra los apellidos y sus 3 primeros caracteres usando SUBSTRING.
 
 SELECT Apellidos,SUBSTRING(Apellidos,1,3)
 FROM Socios;

-- 04) Muestra el nombre y sus 2 últimos caracteres usando SUBSTRING y LEN.
 
SELECT nombre,SUBSTRING(nombre,LEN(Nombre)-1,LEN(Nombre))
FROM Socios;

SELECT nombre
FROM Socios;
-- 05) Muestra el título y los 4 primeros caracteres usando LEFT.

SELECT titulo,LEFT(titulo,4)
FROM Peliculas;


-- 06) Muestra el título y los 4 últimos caracteres usando RIGHT.
 
 SELECT titulo,RIGHT(titulo,4)
 FROM Peliculas;

-- 07) Muestra los apellidos y su inicial usando LEFT.
 
SELECT Apellidos,LEFT(Apellidos,3)
FROM Socios;

-- 08) Muestra los apellidos y sus 2 últimos caracteres usando RIGHT.
 
 SELECT Apellidos,RIGHT(Apellidos,2)
 FROM Socios;

-- 09) Muestra el título y su longitud usando LEN.
 
 SELECT Titulo,LEN(Titulo)
 FROM Peliculas;

-- 10) Muestra el apellido y la longitud del apellido usando LEN.

SELECT Apellidos,LEN(Apellidos)
FROM Socios; 

-- 11) Muestra el nombre en minúsculas usando LOWER.
 
 SELECT Nombre,LOWER(Nombre)
 FROM Socios;

-- 12) Muestra el nombre en mayúsculas usando UPPER.
 
 SELECT Nombre,UPPER(Nombre)
 FROM Socios;

-- 13) Muestra la dirección sin espacios a la izquierda usando LTRIM.
 
 SELECT * 
 FROM Socios;

SELECT Direccion, LTRIM(Direccion)
FROM Socios;

-- 14) Muestra la dirección sin espacios a la derecha usando RTRIM.
 
SELECT Direccion, RTRIM(Direccion)
FROM Socios;

-- 15) Muestra la dirección sin espacios a ambos lados usando LTRIM y RTRIM.
 
SELECT Direccion, TRIM(Direccion)
FROM Socios;

-- 16) Reemplaza en el título la letra 'a' por '@' usando REPLACE.
 
 SELECT Titulo, REPLACE(Titulo,'a','@')
 FROM Peliculas;

-- 17) Reemplaza en los apellidos los espacios por guiones usando REPLACE.
 
 SELECT Apellidos,REPLACE(Apellidos,' ','-')
 FROM Socios;

-- 18) Muestra el título invertido usando REVERSE.
 
SELECT Titulo,REVERSE(Titulo)
FROM Peliculas;

-- 19) Muestra el nombre invertido usando REVERSE.
 
SELECT Nombre,REVERSE(Nombre)
FROM Socios;


-- 20) Muestra el título y la posición de la palabra 'Love' usando CHARINDEX.
 
SELECT Titulo,CHARINDEX('Golpe',Titulo)
FROM Peliculas;


-- 21) Muestra los apellidos y la posición del primer espacio usando CHARINDEX.
 
SELECT Apellidos, CHARINDEX(' ',Apellidos)
FROM Socios;



-- 22) Muestra los títulos que contengan 'Love' (usa CHARINDEX en el WHERE).

SELECT Titulo
FROM Peliculas
WHERE CHARINDEX('Golpe',Titulo) <> 0;

-- 23) Muestra un ejemplo de uso de CHAR con un código ASCII que sea una letra mayúscula.
 
 SELECT CHAR(65);

-- 24) Muestra el carácter ASCII 65 usando CHAR (debe salir 'A').
 
 SELECT CHAR(65);


-- 25) Muestra el año (Agno) convertido a texto con STR.
 
 SELECT Agno, STR(Agno)
 FROM Peliculas;

-- 26) Muestra el precio convertido a texto con STR (ancho 10 y 2 decimales).
 
SELECT STR(Precio,10,2)
FROM Peliculas;

-- 27) Muestra el título y sustituye 3 caracteres desde la posición 2 por '***' usando STUFF.
 
 SELECT Titulo,STUFF(Titulo,3,2,'***')
 FROM Peliculas;

-- 28) En los apellidos, elimina el primer carácter sustituyéndolo por cadena vacía usando STUFF.
 
SELECT Apellidos,STUFF(Apellidos,1,1,'')
FROM Socios;

-- 29) Genera un separador de 20 guiones usando REPLICATE.
 
SELECT REPLICATE('-',20);

-- 30) Muestra un “ticket” concatenando Titulo + ' - ' + precio (como texto con STR) y añade puntos de relleno con REPLICATE.
 
SELECT Titulo + ' - ' + STR(Precio,2,2) + REPLICATE('.', 40 -    LEN(Titulo + ' - ' + STR(Precio,2,2) ) )
FROM Peliculas;