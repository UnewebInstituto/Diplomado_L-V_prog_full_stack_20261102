--mysql -u root -p (darle enter)
--password:(enter)
--Creación de una base de datos
CREATE DATABASE BD_ERICKMATOS;

--Visualizar las BBDD con un filtro
SHOW DATABASES LIKE '%BD_%';

--Visualizar todas las bases de datos
SHOW DATABASES;

--Conexión a la base de datos
USE BD_ERICKMATOS;

--Visualizar contenido de la BBDD
SHOW TABLES;

--Crear tabla
CREATE TABLE contactos(
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text
);

--Consultar la estructura de una tabla
--1ra. Forma
DESCRIBE contactos;

--2da. Forma
SHOW CREATE TABLE contactos;

--Ingreso de datos
INSERT INTO contactos(nombre,apellido,telefono,email,direccion)
VALUES('ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO');

--Consultar contenido de una tabla
--Todas las columnas de la tabla
SELECT * FROM contactos;

--Algunas columnas en particular
SELECT nombre, apellido, email FROM contactos;

--Ingreso de varios registros
INSERT INTO contactos(nombre,apellido,telefono,email,direccion)
VALUES('YOLANDA','TORTOZA','4141234567','YT@GMAIL.COM','CATIA LA MAR'),
('RAFAEL','MATOS','4141234568','RM@GMAIL.COM','VALLE ABAJO'),
('CAROLINA','PARRA','4141234565','CP@GMAIL.COM','LOS SIMBOLOS');

--Actualización de registro, sin condición
--Todos son afectados por la instrucción
UPDATE contactos SET direccion = 'CHACAITO';

--Actualización de registros basados en condición
UPDATE contactos SET telefono = '04261234567' WHERE email = 'RM@GMAIL.COM';

--Eliminación de registros
--Eliminación total
TRUNCATE contactos;

--O a través del comando:
DELETE FROM contactos;

--Eliminación a través de filtros
DELETE FROM contactos WHERE direccion = 'SANTA MONICA';

--Modificación de la estructura de una tabla
--Añadir campos al final
ALTER TABLE contactos ADD COLUMN telfhab varchar(40);

--Verificar estructura
DESCRIBE contactos;

--Añadir campo al principio de la tabla
ALTER TABLE contactos ADD COLUMN cedula varchar(10) FIRST;

--Añadir campo despues de campo pre existente
ALTER TABLE contactos ADD COLUMN telfofi varchar(40) AFTER telefono;

--Cambiar nombre de un campo de la tabla
ALTER TABLE contactos CHANGE COLUMN telefono telfcel varchar(40);

--Cambiar el tipo de dato para el campo cedula, se sigue llamando igual, pero pasa de VARCHAR a INTEGER(ENTERO)
ALTER TABLE contactos CHANGE COLUMN dedula cedula INTEGER;

--Eliminación de campo (columna) de la tabla
ALTER TABLE contactos DROP COLUMN telfofi;

--Creación de tabla con clave primaria y campo numerico auto incrementado
CREATE TABLE contactos1(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key (id)
);

--Carga de registros en contactos1
INSERT INTO contactos1(nombre,apellido,telefono,email,direccion)
VALUES('YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),
('RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),
('CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS');

--Prueba con condiciones de error id pre existente

INSERT INTO contactos1(nombre,apellido,telefono,email,direccion)
VALUES(1,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO');

--Creación de tablas con campos cuyo valor es unico

CREATE TABLE contactos2(
    id integer auto_increment,
    cedula varchar (10),
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key (id),
    unique (cedula),
    unique (email)
);

INSERT INTO contactos2(cedula,nombre,apellido,telefono,email,direccion)
VALUES('V11346782','YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),
('V14346782','RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),
('V12346781','CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS');

INSERT INTO contactos2(cedula,nombre,apellido,telefono,email,direccion)
VALUES('V11346788','YOLANDA','TORTOZA','04141234567','JJ@GMAIL.COM','CATIA LA MAR');