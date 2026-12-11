-- Comandos de backup y restore
-- Para el backup
-- "c:\xampp\mysql\bin\mysqldump.exe" -u root -p bd_profesor > "bd_profesor_20261211.sql"

-- Para el restore
-- "c:\xampp\mysql\bin\mysql.exe" -u root -p nombre_de_bbdd_donde_efectuar_recuperacion < "nombre_del_backup.sql"

-- Nota: Para efectuar la recuperación, la base de datos
-- donde se efectuará tal recuperación debe existir.

CREATE DATABASE BD_PROFESOR_01;

use bd_profesor;

show tables;

show create table contactos2;

select * from contactos2;

-- Prueba de ingreso de registros cuyos valores 
-- serán verificados como claves únicas

insert into contactos2(cedula,nombre,apellido,
telefono,email,direccion) values
('V19012','ANA','VASQUEZ','4146667788','AVASQUEZ@GMAIL.COM','SANTA FE');

create table contactos3(
    id integer auto_increment,
    documento_ced char(1),
    numero_ced integer,
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key(id),
    unique(documento_ced,numero_ced),
    unique(email)
);

INSERT INTO contactos3(documento_ced, numero_ced,nombre,
apellido,telefono,email,direccion)
VALUES
('V',1234,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),
('V',5678,'YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),
('V',9012,'LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),
('V',3456,'NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA');

-- VERIFICAR EL CONTENIDO DE LA TABLA
select * from contactos3;

-- VERIFICACIÓN DE ERROR:
INSERT INTO contactos3(documento_ced, numero_ced,nombre,
apellido,telefono,email,direccion)
VALUES
('V',1234,'ANA','PEREZ','4141234567','APEREZ@GMAIL.COM','CHACAITO');

-- Declaración de Diagrama Entidad Relación llevado 
-- al modelo de datos

create table proveedores(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

create table productos(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id),
    foreign key(proveedor_id) references proveedores(id)
);

-- verificar ambas estructuras en la BBDD
show create table proveedores;
show create table productos;

-- Carga de datos para ambas tablas

INSERT INTO proveedores(nombre, direccion, telefono,   email) values
('GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),
('WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543', 'info@whirpool.com'),
('CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),
('HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com');

INSERT INTO productos(proveedor_id, nombre, existencia, precio)
VALUES
(1,'NEVERA'            ,6   ,550.75),
(1,'COCINA'            ,12  ,320.50),
(1,'LAVADORA'          ,3   ,800.25),
(1,'SECADORA'          ,4   ,500.00),
(2,'AIRE ACONDICIONADO',9   ,450.50),
(2,'LAVADORA'          ,8   ,780.00),
(2,'NEVERA'            ,3   ,700.00),
(2,'COCINA'            ,8   ,420.50),
(3,'HORNO ELECTRICO'   ,6   ,490.50),
(3,'HORNO A GAS'       ,3   ,300.75),
(3,'MICRONDAS'         ,6   ,200.75),
(3,'AIRE ACONDICIONADO',6   ,600.00),
(4,'LAVADORA/SECADORA' ,3   ,1500.00),
(4,'COCINA ELECTRICA'  ,12  ,370.00),
(4,'NEVERA'            ,8   ,450.00),
(4,'MICRONDAS'         ,12  ,320.00);


-- Nota: Ningún producto puede ser registrado
-- sin que su proveedor exista. Por ejemplo:

INSERT INTO productos(proveedor_id, nombre, existencia, precio)
VALUES
(7,'NEVERA'            ,6   ,550.75);

-- No se puede borrar un registro de proveedores
-- si el mismo tiene registros dependientes en la
-- tabla de productos.

DELETE FROM proveedores WHERE id = 1;

-- No se puede actualizar un registro de proveedores
-- si el mismo tiene registros dependientes en la
-- tabla de productos.

UPDATE proveedores set id=11 WHERE id = 1;

-- Se intenta borrar al proveedor id = 3
DELETE FROM proveedores where id = 3;

-- Se intenta actualizar el id del proveedor = 3
UPDATE proveedores set id = 33 where id = 3;

-- Se borran los productos del proveedor_id = 3
DELETE FROM productos WHERE proveedor_id = 3;

-- Se intenta nuevamente actualizar el id del proveedor = 3
UPDATE proveedores set id = 33 where id = 3;

-- Se intenta nuevamente borrar al proveedor id = 33
DELETE FROM proveedores where id = 33;

-- CONSULTA COMBINADA DE AMBAS TABLAS
SELECT proveedores.nombre,
       proveedores.email,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;