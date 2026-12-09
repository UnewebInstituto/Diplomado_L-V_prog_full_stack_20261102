-- CREACIÓN DE UNA BASE DE DATOS
CREATE DATABASE BD_PROFESOR;

-- VISUALIZAR LAS BBDD CON UN FILTRO
SHOW DATABASES LIKE '%BD_%';

-- VISUALIZAR TODAS LAS BBDD
SHOW DATABASES;

-- CONEXIÓN A LA BASE DE DATOS
USE BD_PROFESOR;

-- VISUALIZAR EL CONTENIDO DE LA BBDD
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

-- INGRESO DE DATOS
INSERT INTO contactos(nombre,
apellido,telefono,email,direccion)
VALUES
('ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO');

-- CONSULTAR EL CONTENIDO DE UNA TABLA
-- Todas las columnas de la tabla
SELECT * FROM contactos;

-- Algunas columnas en partícular
SELECT nombre, apellido, 
email from contactos;

-- INGRESO DE VARIOS REGISTROS
INSERT INTO contactos(nombre,
apellido,telefono,email,direccion)
VALUES
('YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),
('LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),
('NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA');

-- CONSULTAR EL CONTENIDO DE LA TABLA
SELECT * FROM contactos;

-- ACTUALIZACIÓN DE REGISTROS SIN CONDICIÓN
-- TODOS SON AFECTADOS POR LA INSTRUCCIÓN
UPDATE contactos SET direccion = 'CHACAITO';

-- ACTUALIZACIÓN DE REGISTROS BASADOS EN CONDICIÓN
UPDATE contactos SET direccion = 'EL PARAISO' WHERE email = 'NC@GMAIL.COM';
UPDATE contactos SET direccion = 'LOS CORALES' WHERE email = 'YT@GMAIL.COM';
UPDATE contactos SET direccion = 'GUATIRE' WHERE email = 'LC@GMAIL.COM';
UPDATE contactos SET direccion = 'PLAZA VENEZUELA' WHERE email = 'AP@GMAIL.COM';

-- ELIMINACIÓN DE REGISTROS
-- ELIMINACIÓN TOTAL
TRUNCATE contactos;
-- o a través del comando:
DELETE FROM contactos;

-- ELIMINACIÓN A TRAVÉS DE FILTROS
DELETE FROM contactos WHERE DIRECCION = 'PLAZA VENEZUELA';

-- MODIFICACIÓN DE LA ESTRUCTURA DE UNA TABLA
-- AÑADIR CAMPOS AL FINAL
ALTER TABLE contactos ADD COLUMN telfhab varchar(40);
-- VERFICAR ESTRUCTURA
DESCRIBE contactos;

-- AÑADIR CAMPO AL INICIO DE LA TABLA
ALTER TABLE contactos ADD COLUMN cedula varchar(10) FIRST;

-- AÑADIR CAMPO DESPUÉS DE CAMPO PRE EXISTENTE
ALTER TABLE contactos ADD COLUMN telfofi varchar(40) AFTER telefono;

-- CAMBIAR EL NOMBRE DE UN CAMPO DE LA TABLA
ALTER TABLE contactos CHANGE COLUMN telefono telfcel varchar(40);

-- CAMBIAR EL TIPO DE DATO PARA EL CAMPO cedula, SE SIGUE
-- LLAMANDO IGUAL, PERO PASA DE VARCHAR A INTEGER
ALTER TABLE contactos CHANGE COLUMN cedula cedula INTEGER;

-- ELIMINACIÓN DE CAMPO (COLUMNA) DE LA TABLA
ALTER TABLE contactos DROP COLUMN telfofi;
ALTER TABLE contactos DROP COLUMN telfhab;
ALTER TABLE contactos DROP COLUMN cedula;


-- CREACIÓN DE TABLA CON CLAVE PRIMARIA Y CAMPO 
-- NUMÉRICO AUTO INCREMENTAL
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
INSERT INTO contactos1(nombre,
apellido,telefono,email,direccion)
VALUES
('ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),
('YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),
('LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),
('NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA');

-- PRUEBA CON CONDICIONES DE ERROR id PRE EXISTENTE
INSERT INTO contactos1(nombre,
apellido,telefono,email,direccion)
VALUES
('ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO');

-- ELIMINACIÓN DE REGISTRO A TRAVÉS DEL ID
DELETE FROM contactos1 WHERE ID = 5;

-- CREACIÓN DE TABLAS CON CAMPOS CUYO VALOR ES ÚNICO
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

INSERT INTO contactos2(cedula,nombre,
apellido,telefono,email,direccion)
VALUES
('V1234','ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),
('V5678','YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),
('V9012','LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),
('V3456','NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA');

-- VERIFICACIÓN DE CONDICIONES DE ERROR
INSERT INTO contactos2(cedula,nombre,
apellido,telefono,email,direccion)
VALUES
('V2234','SUSANA','GASTON','4149234567','SG@GMAIL.COM','SAN LUIS');