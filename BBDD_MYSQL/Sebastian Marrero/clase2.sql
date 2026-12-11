-- Comandos de backup y restore
-- Para el backup
"c:\xampp\mysql\bin\mysqldump.exe" -u root -p bd_Sebastian_Marrero > "bd_Sebastian_Marrero20261211.sql"
-- Para el restore
"c:\xampp\musql\bin\mysql.exe" -u root -p
nombre_de_bbdd_donde_efectuar_recuperacion <"nombre_del_backup.sql"

--NOTA: para efectuar la recuperacion, la base de datos
-- dodne se efectuara tal recuperacion debe existir

create database BD_Sebastian_Marrero_01;

use bd_sebastian_marrero;

show tables;

show create table contactos2;

select * from contactos2;

-- prueba de ingreso de registros cuyos valores 
-- seran verificados como claves unicas

insert into contactos2(cedula,nombre,apellido,telefono,email,direccion) values
("v19012","ana","vazquez","4144577854","avasquez@gmail.com","santa fe");


create table contactos3(
  id integer AUTO_INCREMENT, 
  documento_ced char(1),
  numero_ced integer,
  nombre varchar(80), 
  apellido varchar(80), 
  telefono varchar(40), 
  email varchar(120),
  direccion text,
  PRIMARY KEY(id),
  UNIQUE KEY(documento_ced,numero_ced),
  UNIQUE KEY(email)
);

--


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

-- Declaracion de diagrama entiadad relacion llevado al modelo de datos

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
(4,'COCINA ELECTRICA',12,370.00),
(4,'NEVERA',8,450.00),
(4,'MICROONDAS',12,320.00);

--nota: ningun producto puede ser registrado sin q su proveedor 

insert into productos(proveedor_id, nombre,existencia,precio)
values
(8,'NEVERA',8,450.00),

-- no se puede borrar un registro de provedores si el mismo tiene registro dependient es en la tabla de proveedores

delete from proveedores where id = 1;

-- no se puede actualizar un registro de provedores si el mismo tiene registro dependient es en la tabla de proveedores

update proveedores set id = 11 where id = 1;

-- se intenta borrar al proveedor 3
delete from proveedores where id = 3;

-- se intenta actualizar el id del proveedor = 3
update proveedores set id == 33 where id = 3;

-- se borra los productos del proveedor 3
delete from productos where proveedor_id == 3;

-- se intenta nuevamente actualizar el id del proveedor = 3
update proveedores set id = 33 where id = 3;

-- se intenta borrar nuevamente  al proveedor id = 33
delete from productos where proveedor_id = 33;

-- consulta combinada de ambas tablas
select proveedores.nombre,
proveedores.email,
productos.nombre,
productos.precio,
productos.existencia
from proveedores , productos
where productos.proveedor_id = proveedores.id;