--CLASE 2
--Comandos de backup y restore
--BACKUP: "c:\xampp\mysql\bin\mysqldump.exe" -u root -p bd_erickmatos > "bd_erickmatos_20261211.sql"
--RESTORE: "c:\xampp\mysql\bin\mysql.exe" -u root -p nombre_de_bbdd_donde_efectuar_recuperacion < "nombre_del_backup.sql"

--NOTA: Para efectuar la recuperación, la base de datos donde se efectuara debe existir.

CREATE DATABASE BD_erickmatos_01;

USE BD_ERICKMATOS;

SHOW TABLES;

SHOW CREATE TABLE CONTACTOS2;
SELECT * FROM CONTACTOS2;

--Prueba de ingreso de registros cuyos valores seran verificados como claves unicas

INSERT INTO contactos2(cedula,nombre,apellido,telefono,email,direccion) VALUES
('V189782','ANA','VASQUEZ','4141234567','VASQUEZ@GMAIL.COM','SANTA FE');

--Tabla 3
--Para verificar letra del documento (V,E) 
CREATE TABLE contactos3(
    id integer auto_increment,
    documento_ced char (1),
    numero_ced integer,
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key (id),
    unique (documento_ced, numero_ced),
    unique (email)
);

--Carga de registros

INSERT INTO contactos3(documento_ced,numero_ced,nombre,apellido,telefono,email,direccion)
VALUES('V',1234,'YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),
('V',8907,'RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),
('V',7861,'CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS'),
('V',7651,'JESUS','PEREZ','04141234565','JESUSP@GMAIL.COM','LOS SIMBOLOS');

--VERIFICAR CONTENIDO
SELECT * FROM CONTACTOS3;

--VERIFICACIÓN DE ERROR
INSERT INTO contactos3(documento_ced,numero_ced,nombre,apellido,telefono,email,direccion)
VALUES('V',1234,'YOLANDA','TORTOZA','04141234567','YOLI@GMAIL.COM','CATIA LA MAR');

--**************************************************

--DECLARACIÓN DE DIAGRAMA ENTIDAD RELACIÓN LLEVADI AL MODELO DE DATOS

CREATE TABLE proveedores(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

CREATE TABLE productos(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id),
    foreign key(proveedor_id) references proveedores(id)
);

--Verificar ambas estructuras en la BBDD

SHOW CREATE TABLE PROVEEDORES;
SHOW CREATE TABLE PRODUCTOS;

--CARGA DE DATOS PARA AMBAS TABLAS

INSERT INTO proveedores(nombre,direccion,telefono,email) VALUES
('General Electric','Av. Lecuna','02127786543','GeneralE@gmail.com'),
('Whirpool','Av. Fco. de Miranda','02126815642','Whirpool1@gmail.com'),
('Condesa','Av. San Martin','02124587216','condesainfo@gmail.com'),
('Hyundai','Av. Romulo Gallegos','02126694527','hyundaicar@gmail.com');

INSERT INTO productos(proveedor_id,nombre,existencia,precio) VALUES
(1,'NEVERA',6,550.75),
(1,'COCINA',12,320.50),
(1,'LAVADORA',3,800.25),
(1,'SECADORA',4,500.00),
(2,'AIRE ACONDICIONADO',9,450.50),
(2,'LAVADORA',8,780.00),
(2,'NEVERA',3,700.00),
(2,'COCINA',8,420.50),
(3,'HORNO ELECTRICO',6,490.50),
(3,'HORNO A GAS',3,300.75),
(3,'MICROONDAS',6,200.75),
(3,'AIRE ACONDICIONADO',6,600.00),
(4,'LAVADORA/SECADORA',3,1500.00),
(4,'COCINA ELECTRICA',12,270.00),
(4,'NEVERA',8,450.00),
(4,'MICROONDAS',12,320.00);

--Nota: ningun producto puede ser registrado sin que su proveedor exista, por ejemplo
INSERT INTO productos(proveedor_id,nombre,existencia,precio) VALUES
(7,'NEVERA',6,550.75);


--No se puede borrar un registro de proveedores, si el mismo tiene registros dependientes en la tabla de productos.

DELETE FROM proveedores WHERE id = 1;

--No se puede actualizar un registro de proveedores, si el mismo tiene registros dependientes en la tabla de productos.

UPDATE proveedores SET id = 11 WHERE id = 1;

--Se intenta borrar al proveedor 3
DELETE FROM proveedores WHERE id = 3;

--Se intenta actualizar el id del proveedor = 3
UPDATE proveedores SET id = 33 WHERE id = 3; 

--Se borran los productos del proveedor 3
DELETE FROM productos WHERE proveedor_id = 3;

--Se intenta nuevamente actualizar el id del proveedor 3

UPDATE proveedores set id = 33 where id = 3;

--Se intenta nuevamente borrar al proveedor id = 33

DELETE FROM proveedores WHERE id = 33;

--Consulta combinada de ambas tablas

SELECT proveedores.nombre, proveedores.email, productos.nombre, productos.precio, productos.existencia FROM proveedores,productos WHERE productos.proveedor_id = proveedores.id;