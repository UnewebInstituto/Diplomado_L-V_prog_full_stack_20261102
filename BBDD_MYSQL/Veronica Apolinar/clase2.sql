-- BACKUP
"c:\xampp\mysql\bin\mysqldump.exe" -u root -p BD_VERONICA > "BD_VERONICA_20261211.sql"

-- RESTORE
"c:\xampp\mysql\bin\mysql.exe" -u root -p nombre_de_BBDD_donde_efectuar_recuperacion < "nombre_del
_backup.sql"


-- Nota: Para efectuar la recuperacion, la base de datos donde se efectuara tal recuperacion debe existir

CREATE DATABASE BD_VERONICA_01;

USE BD_VERONICA;

SHOW TABLES;

SHOW CREATE TABLE contactos2;

SELECT * FROM contactos2;

-- Prueba de ingreso de registros cuyo valorees seran verificados como clave unica

INSERT INTO contactos2(cedula, nombre, apellido, telefono, email, direccion) VALUES
('V33991234','TERESA','VALLES','04126658422','AP@GMAIL.COM', 'VALLE');

CREATE TABLE contactos3(
    id integer auto_increment,
    documento_cedula char(1),
    numero_cedula integer,
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(40),
    email varchar(120),
    direccion text,
    primary key(id),
    unique(documento_cedula,numero_cedula),
    unique(email)
);

INSERT INTO contactos3(documento_cedula, numero_cedula, nombre, apellido, telefono, email, direccion)
VALUES
('V',20448234,'ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO'),
('V',20448674,'YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM', 'CATIA LA MAR'),
('V',33440234,'LIBIA','COLS','4149646751','LC@GMAIL.COM', 'GUARENAS'),
('V',06812234,'NELLY','CONTRERAS','4141837751','NC@GMAIL.COM', 'LA VEGA');

-- Verificar el contenido de la tabla
SELECT * from contactos3

-- Verificacion de error:
INSERT INTO contactos3(documento_cedula, numero_cedula, nombre, apellido, telefono, email, direccion)
VALUES
('V',20448234,'ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO');

-- Declaracion de Diagrama Entidad Relacion llevado al modelo de datos

CREATE table proveedores(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

CREATE table productos(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id),
    foreign key(proveedor_id) references proveedores(id)
);

-- verificar estructura 
show CREATE table proveedores;
show CREATE table productos;

-- carga de datos para ambas tablas

INSERT into proveedores(nombre, direccion, telefono, email) VALUES 
('GENERAL ELECTRIC', 'AV. LECUNA', '+582122348756', 'INFO@GENERALELECTRIC.COM'),
('WHIRPOOL', 'AV. FCO', '+582122398756', 'INFO@WHIRPOOL.COM'),
('CONDESA', 'AV. SAN MARTIN', '+582122123756', 'INFO@CONDESA.COM'),
('HYUNDAI', 'AV. ROMULO GALLEGO', '+582122582956', 'INFO@HYUNDAI.COM');

INSERT into productos(proveedor_id, nombre, existencia, precio) VALUES 
(1,'NEVERA',6,550.75),
(1,'COCINA',12,320.50),
(1,'LAVADORA',3,800.25),
(1,'SECADORA',4,500.00),
(2,'AIRE ACONDICIONADO',9,450.00),
(2,'LAVADORA',8,780.00),
(2,'NEVERA',3,700.00),
(2,'COCINA',8,420.50),
(3,'HORNIO ELECTRICO',6,490.50),
(3,'HORNIO A GAS',3,300.75),
(3,'MICROONDAS',6,200.75),
(3,'AIRE ACONDICIONADO',6,600.00),
(4,'LAVADORA/SECADORA',3,1500.00),
(4,'COCINA ELECTRICA',12,370.00),
(4,'NEVERA',8,450.00),
(4,'MICROONDAS',12,320.00);

-- NOTA: Ningun producto puede ser registrado sin que su proveedor exista. Por ej.:

INSERT into productos(proveedor_id, nombre, existencia, precio) VALUES 
(7,'NEVERA',6,550.75);

-- No se puede borrar un registro de proveedores si el mismo tiene registros de pendientes en la tabla de productos.

DELETE FROM proveedores WHERE id = 1;

-- No se puede actualizar un registro de proveedores si el mismo tiene registros de pendientes en la tabla de productos.

update proveedores set id = 11 where id = 1;

-- Se intenta borrar al proveedor = 3
DELETE FROM proveedores WHERE id = 3;

-- Se intenta actualizar el id del proveedor = 3
update proveedores set id = 33 where id = 3;

-- Se borran los productos del proveedor 3
DELETE FROM productos where proveedor_id = 3;

-- Se intenta nuevamente actualizar el id del proveedor = 3
update proveedores set id = 33 where id = 3;

-- Se intenta nuevamente borrar al proveedor = 33
DELETE FROM proveedores WHERE id = 33;

-- Consulta combinada de ambas tablas
select proveedores.nombre,
    proveedores.email,
    productos.nombre,
    productos.precio,
    productos.existencia
    from proveedores, productos
    where productos.proveedor_id = proveedores.id;