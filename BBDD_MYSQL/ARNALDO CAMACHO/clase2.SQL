-- COMANDO BACKUP Y RESTORE 

--PARA EL BACKUP_:"c:\xampp\mysql\bin\mysqldump.exe" -u root -p bd_arnaldo > "bd_ARNALDOCAMACHO_20261211.sql" 

--PARA EL RESTORE:"c:\xampp\mysql\bin\mysqp.exe -u root -p nombre_de_bbd_donde_efectuar_recuperacion <"nombre_del_backup.sql" 

--NOTA : PARA EFECTUAR LA RECUPERACION , LA BASE DE DATOS DEBE EXISTIR


CREATE DATABASE bd_arnaldo_01;

SHOW TABLE 

SHOW CREATE TABLE contactos1;

INSERT INTO contactos1(cedula,nombre,apellido,telefono,email,direccion) VALUES


CREATE TABLE contactos3 (
id INTEGER auto_increment,
documento_ced char(1),
numero_ced INTEGER,
nombre VARCHAR(80),
apellido VARCHAR (80),
telefono VARCHAR(40),
email VARCHAR(120),
direccion TEXT,
PRIMARY KEY (id)
UNIQUE(domento_ced,numero_ced),
UNIQUE(email)
);




INSERT INTO contactos3(documento_ced,numero_ced, nombre, apellido, telefono, email, direccion)
VALUES
('V','20448234','ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO'),
('V','20448674','YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM', 'CATIA LA MAR'),
('V','33440234','LIBIA','COLS','4149646751','LC@GMAIL.COM', 'GUARENAS'),
('V','06812234','NELLY','CONTRERAS','4141837751','NC@GMAIL.COM', 'LA VEGA');


--VERIFICACION DE ERRO 


INSERT INTO contactos3(documento_ced,numero_ced, nombre, apellido, telefono, email, direccion)

('V','20448234','ANA','PEREZ','4141234567','AP@GMAIL.COM', 'CHACAITO');

--DECLARACION DE DIAGRAMA ENTIDAD RELACION LLEVADO AL MODELO DE DATOS

CREATE TABLE proveedores(
id INTEGER auto_increment,
nombre VARCHAR(80),
direccion text,
telefono VARCHAR (40),
email VARCHAR(80),
PRIMARY KEY(id),
UNIQUE(email)
);


CREATE TABLE productos(
    id INTEGER auto_increment,
    proveedor_id INTEGER,
    nombre VARCHAR(80),
    exitencia INTEGER,
    precio numeric(13,2),
    PRIMARY KEY(id),
    FOREIGN KEY(proveedor_id) REFERENCES proveedores(id)
);

show CREATE TABLE proveedores;
show CREATE TABLE productos;

--CARGA DE DATOS PARA AMBAS TABLAS 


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
       productos.precio,
       productos.nombre,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;