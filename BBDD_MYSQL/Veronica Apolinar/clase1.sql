-- Entrar 
mysql -u root -p

--  CREACION DE UNA BASE DE DATOS
CREATE DATABASE BD_VERONICA;

-- VISUALIZAR LAS BBDD CON UN FILTTRO
SHOW DATABASES LIKE '%BD_%';

-- VISUALIZAR TODAS LAS BBDD
SHOW DATABASES;

-- CONEXION A LA BBDD
USE BD_VERONICA;

-- VISUALIZAR EL CONTENIDO BBDD
SHOW TABLES;

-- CREAR TABLA
CREATE TABLE contactos(
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text
);

-- CONSULTAR LA ESTRUCTURA DE UNA TABLA
-- 1ra. Forma:
DESCRIBE contactos;

-- 2da. Forma:
SHOW CREATE TABLE contactos;

-- INGRESOS DE DATOS
INSERT INTO contactos(nombre, apellido, telefono, email, direccion)
VALUES
('ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO');

-- CONSULTAR CONTENIDO DE UNA TABLA
-- Todas las columnas de la tabla
SELECT * FROM contactos;

-- Algunas columnas en particular
SELECT nombre, apellido, email from contactos;

--INGRESO DE VARIOS REGISTROS
INSERT INTO contactos(nombre, apellido, telefono, email, direccion)
VALUES
('YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM', 'CATIA LA MAR'),
('LIBIA','COLS','4149646751','LC@GMAIL.COM', 'GUARENAS'),
('NELLY','CONTRERAS','4141837751','NC@GMAIL.COM', 'LA VEGA');

--- CONSULTAR EL CONTENIDO DE LA TABLA
SELECT * FROM   contactos;

-- ACTUALIZACION DE REGISTRO
-- TODOS SON AFECTADO POR LA INSTRUCION
UPDATE contactos SET direccion = 'CHACAITO';

-- ACTUALIZACION DE REGISTROS BASADOS EN CONDICION
UPDATE contactos SET direccion = 'EL PARAISO' WHERE email = 'NC@GMAIL.COM';

-- ELIMINACION DE REGISTROS
-- ELIMINACION TOTAL
TRUNCATE contactos;
-- o a traves del comando:
DELETE FROM contactos;

-- ELIMINACION A TRAVES DE UN FILTRO
DELETE FROM contactos WHERE DIRECCION = 'CHACAITO';

-- MODIFICACION DE LA ESTRUCTURA DE UNA TABLA
-- ANADIR CAMPOS
ALTER TABLE contactos ADD COLUMN telfhab varchar(40);
-- VERIFICAR ESTRUCTURA
DESCRIBE contactos;

-- ANADIR AL INICIO DE LA TABLA
ALTER TABLE contactos ADD COLUMN cedula varchar(10) FIRST;

-- ANADIR CAMPO DESPUES DE CAMPO PRE EXISTENTE
ALTER TABLE contactos ADD COLUMN telfofi varchar(40) AFTER telefono;

-- CAMBIAR EL NOMBRE DE UN CAMPO DE LA TABLA
ALTER TABLE contactos CHANGE COLUMN telefono telfcel varchar(40);

-- CAMBIAR EL TIPO DE DATO PARA EL CAMBIO CEDULA 
-- cedula, SE SIGUE LLAMANDO 
ALTER TABLE contactos CHANGE COLUMN cedula cedula INTEGER;

-- ELIMINACION DE CAMPO (COLUMNA) DE LA TABLA
ALTER TABLE contactos DROP COLUMN telfofi;
ALTER TABLE contactos DROP COLUMN telfhab;
ALTER TABLE contactos DROP COLUMN cedula;

-- COMANDOS
HELP
?

-- SUB COMANDOS
HELP ALTER
HELP ALTER TABLE

-- PAGINA CON COMANDOS
https://mariadb.com/kb/en/alter-table/

-- CREACION DE TABLA CON CLAVE PRIMARIA Y CAMPO NUMERICO AUTO INCREMENTAL

CREATE TABLE contactos1(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key(id)
);

-- CARGA DE REGISTROS EN contactos1
INSERT INTO contactos1(nombre, apellido, telefono, email, direccion)
VALUES
('ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO'),
('YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM', 'CATIA LA MAR'),
('LIBIA','COLS','4149646751','LC@GMAIL.COM', 'GUARENAS'),
('NELLY','CONTRERAS','4141837751','NC@GMAIL.COM', 'LA VEGA');

-- PRUEBA CON CONDICIONES DE ERROR id PRE EXISTENTE
INSERT INTO contactos2(nombre, apellido, telefono, email, direccion)
VALUES
(1,'ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO');

-- ELIMINACION DEL REGISTRO A TRAVES DEL ID
DELETE FROM contactos1 WHERE id = 1;

-- CREACION DE TABLAS CON CAMPOS CUYO VALOR ES UNICO

CREATE TABLE contactos2(
    id integer auto_increment,
    cedula varchar(10),
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key(id),
    unique(cedula),
    unique(email)
);

INSERT INTO contactos2(cedula, nombre, apellido, telefono, email, direccion)
VALUES
('V20448234','ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO'),
('V20448674','YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM', 'CATIA LA MAR'),
('V33440234','LIBIA','COLS','4149646751','LC@GMAIL.COM', 'GUARENAS'),
('V06812234','NELLY','CONTRERAS','4141837751','NC@GMAIL.COM', 'LA VEGA');

INSERT INTO contactos2(cedula, nombre, apellido, telefono, email, direccion)
VALUES
('V20445600','MARIA','PEREZ','4141234567','MP@GMAIL.COM', 'LA PAZ');