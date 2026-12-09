-- CREACION DE UNA BASE DE DATOS 
CREATE DATABASE BD_ARNALDO;

--VISUALIZAR LAS BD CON FILTRO

SHOW DATABASES LIKE"%BD_%";

--- VISUALIZAR TODAS LAS BD

SHOW DATABASES;

--CONEXION A LA BASE DE DATOS

USE BD_ARNALDO;

--VISUALIZAR CONTENIDO DE LA BASE DE DATOS 

SHOW TABLES;

--CREAR UNA TABLA

CREATE TABLE contactos(

nombre VARCHAR(80),
apellido VARCHAR(80),
telefono VARCHAR ( 40),
email VARCHAR(120),
direccion text

);

--consultar la estructura de una tabla 1forma

DESCRIBE contactos;

--2da forma

show CREATE TABLE  contactos;

--ingreso de datos
INSERT INTO contactos (nombre,apellido,telefono,email,direccion)
VALUES
('ANA','PEREZ','424242356','AP@GMAIL.COM','CHACAO');

--consulta el contenido de una tabla 

SELECT * FROM contactos; 

--algunas columnas en particular 

SELECT nombre,apellido,email FROM contactos;


--ingreso de varios registros 

INSERT INTO contactos (nombre,apellido,telefono,email,direccion)
VALUES
('yole','neREZ','42453356','AsaP@GMAIL.COM','CHACAitO'),
('nole','jeREZ','42433556','AkaP@GMAIL.COM','CHACAo'),
('kore','MEREZ','42456895','AsrwaP@GMAIL.COM','Sanjuan');

--consultar el contenido de la tabla 

SELECT * FROM contactos1;

-- actualizacion de registros  sin condicion 
--TODOS SON AFECTADOS POR LA INSTRUCCION

UPDATE contactos SET direccion = 'CHACAitO';

--actualizacion de registros basados en una condicion

UPDATE contactos SET direccion = 'PARAISO' WHERE email = 'AsaP@gmail.com';

UPDATE contactos SET direccion = 'lima' WHERE email = 'AkaP@gmail.com';
UPDATE contactos SET direccion = 'la california' WHERE email = 'AsrwaP@gmail.com';

-- ELMINACION DE REGISTROS 
--eliminacion total

TRUNCATE contactos;

-- o traves del comando

DELETE FROM  contactos  where direccion ='CHACAitO';

-- modificacion de la  tabla 

ALTER TABLE contactos ADD COLUMN telfhab VARCHAR(40);

-- AÑADIR CAMPO AL PRINCIPIO DE LA TABLA 

ALTER TABLE contactos ADD COLUMN cedula VARCHAR(10) FIRST;

--AÑADIR CAMPO DESPUES DE UN CAMPO PERSISTENTE 

ALTER TABLE contactos ADD COLUMN telfofi VARCHAR(40) AFTER telefono;

--para cambiar el nombre de un campo de la tabla 
ALTER TABLE contactos CHANGE COLUMN telefono  telefcel VARCHAR(40);


-- cambiar el tipo de dato par ael campo cedula , se sigue llamando igual pero pasa de varchar a integer

ALTER TABLE contactos CHANGE COLUMN  cedula cedula INTEGER;

--elimiacion de campo de la table (columna) 

ALTER TABLE contactos DROP COLUMN telfofi;
ALTER TABLE contactos DROP COLUMN telfhab;
ALTER TABLE contactos DROP COLUMN cedula;

--CREACION DE TABLA CON CLAVE PRIMARIA E INDICE y CAMPO numerico auto incremental

CREATE TABLE contactos1(

ID INTEGER auto_increment,
nombre VARCHAR(80),
apellido VARCHAR(80),
telefono VARCHAR ( 40),
email VARCHAR(120),
direccion text,
PRIMARY KEY(id)
);

--carga de registros  en contactos 1 

INSERT INTO contactos1(nombre,apellido,telefono,email,direccion)
VALUES
('yole','NEREZ','42453356','AsaP@GMAIL.COM','CHACAITO'),
('nole','JEREZ','42433556','AkaP@GMAIL.COM','CHACAO'),
('kore','MEREZ','42456895','AsrwaP@GMAIL.COM','LIMA');

--prueba de condiciones de error con id pre existente
delete from contactos1  where id = 5;

--creaion de tablas con campos cuyo valor es unico

CREATE TABLE contactos2(

ID INTEGER auto_increment,
nombre VARCHAR(80),
apellido VARCHAR(80),
telefono VARCHAR ( 40),
email VARCHAR(120),
direccion text,
PRIMARY KEY(id),
unique(cedula),
UNIQUE(email)
);

INSERT INTO contactos2(nombre,apellido,telefono,email,cedula direccion)
VALUES
('yole','NEREZ','42453356','AsaP@GMAIL.COM','v1548986','CHACAITO'),
('nole','JEREZ','42433556','AkaP@GMAIL.COM','v14551688,''CHACAO'),
('kore','MEREZ','42456895','AsrwaP@GMAIL.COM','v1241424','LIMA');
