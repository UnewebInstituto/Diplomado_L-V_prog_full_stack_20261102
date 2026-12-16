-- CONSULTA COMBINADA DE AMBAS TABLAS
-- CREACIÓN DE VISTA
create view view_consulta as
SELECT proveedores.nombre,
       proveedores.email,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;

-- ALIAS por nombre de campos
create view view_consulta as
SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;

-- Las vista pueden ser consultadas a través del
-- comando show tables
show tables;

-- Detalles de la creación de la vista
show create view view_consulta;

-- Ejecución de la vista
select * from view_consulta;

-- Modificación de la vista para hacer referencia de los
-- nombre de tabla como alias
create view view_consulta as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- Como la vista se encuentra creada, debe ser borrada
-- antes de proceder a su actualización en bbdd
drop view view_consulta;

-- Ahora se procede a crear la vista:
create view view_consulta as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- consultar el resultado:
select * from view_consulta;

-- https://www.w3schools.com/sql/default.asp
-- INNER JOIN
-- https://www.w3schools.com/sql/sql_join_inner.asp

-- de proveedores hacia productos
SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores inner join productos
       on proveedores.id = productos.proveedor_id;

-- o de productos hacia proveedores

SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores inner join productos
       on productos.proveedor_id = proveedores.id;

-- Ahora aplicando alias

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos as B
       on B.proveedor_id = A.id;

-- Creación de vista basado en el ejemplo con inner join
create view view_consulta_inner_join as 
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos as B
       on B.proveedor_id = A.id;

-- Borrar vista view_consulta_inner_join
drop view view_consulta_inner_join;

-- Se crea la vista:
create view view_consulta_inner_join as 
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos as B
       on B.proveedor_id = A.id;


-- LEFT JOIN
-- Antes de realizar la prueba se añaden 3 nuevos proveedores
-- que no van a tener productos
INSERT INTO proveedores(nombre, direccion, telefono, email)
VALUES 
('MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),
('LG','AV. VICTORIA','+582126431212','info@lg.com'),
('CONDESA','AV. SAN MARTIN','+582124431212','info@condesa.com');


INSERT INTO proveedores(nombre, direccion, telefono, email)
VALUES 
('MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),
('LG','AV. VICTORIA','+582126431212','info@lg.com');

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id;

-- CREACIÓN DE VISTA DEL LEFT JOIN
CREATE VIEW view_consulta_left_join as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id;


-- RIGHT JOIN
-- Para esta prueba se crearán copias de proveedores y productos, 
-- llamadas: proveedores1 y productos1, se añadirán registros en
-- productos1, los cuales contendrán un proveedor_id inexistente
-- en proveedores1.

create table proveedores1(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

create table productos1(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id)
);

-- Carga de datos para ambas tablas
INSERT INTO proveedores1(nombre, direccion, telefono,   email) values
('GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),
('WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543', 'info@whirpool.com'),
('CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),
('HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com');
INSERT INTO proveedores1(nombre, direccion, telefono, email)
VALUES 
('MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),
('LG','AV. VICTORIA','+582126431212','info@lg.com');

INSERT INTO productos1(proveedor_id, nombre, existencia, precio)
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
(4,'MICRONDAS'         ,12  ,320.00),
(104,'LAVADORA/SECADORA' ,12   ,1550.00),
(104,'COCINA ELECTRICA'  ,24  ,470.00),
(104,'NEVERA'            ,16   ,550.00),
(104,'MICRONDAS'         ,24  ,370.00);

-- APLICACIÓN DEL RIGHT JOIN
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;

-- CREACIÓN DE VISTA DEL RIGHT JOIN
CREATE VIEW view_consulta_right_join as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;
    

-- FULL JOIN
-- Nota: MySQL/MariDB, no soporta full join, esto se simula
-- a través de la unión de left join y right join

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id
UNION
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;

-- Creación de la vista
create view view_consulta_full_join as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id
UNION
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;

-- Consulta para mostrar proveedores y productos que no están 
-- en la intercepción
select * from view_consulta_full_join 
where producto is null or proveedor is null;

-- CONSULTAS CONDICIONADAS BASADAS EN OPERADORES LÓGICOS

select * from view_consulta;
-- OPERADOR AND
-- AHORA BASADA EN CONDICIÓN
select * from view_consulta WHERE precio >= 500 and precio <= 1000;
-- EQUIVALENTE
select * from view_consulta WHERE precio between 500 and 1000;

-- OPERADOR OR
-- BASADO EN CONDICIÓN
select * from view_consulta WHERE producto = 'NEVERA' OR producto = 'COCINA' OR producto = 'LAVADORA';
-- EQUIVALENTE
select * from view_consulta WHERE producto IN('NEVERA','COCINA','LAVADORA');

-- OPERADOR DE NEGACIÓN
-- CASO NAGACIÓN AND
select * from view_consulta WHERE NOT(precio >= 500 and precio <= 1000);
-- EQUIVALENTE
select * from view_consulta WHERE NOT precio between 500 and 1000;

-- CASO OR
select * from view_consulta WHERE NOT (producto = 'NEVERA' OR producto = 'COCINA' OR producto = 'LAVADORA');
-- EQUIVALENTE
select * from view_consulta WHERE producto NOT IN('NEVERA','COCINA','LAVADORA');

-- Disyunción excluyente XOR
SELECT * from view_consulta where producto = 'NEVERA' XOR precio < 700;

-- COLUMNAS CALCULADAS
-- Consiste en la implementación de funciones sobre los datos 
-- contenidos en los campos de las tablas
SELECT SUM(campo) from nombre_de_tabla; -- sumatoria
SELECT MIN(campo) from nombre_de_tabla; -- mínimo 
SELECT MAX(campo) from nombre_de_tabla; -- máximo
SELECT AVG(campo) from nombre_de_tabla; -- promedio
SELECT COUNT(campo) from nombre_de_tabla; -- contar diferentes de null

select sum(existencia) from view_consulta where producto = 'NEVERA';
select min(precio), proveedor from view_consulta where producto = 'NEVERA';
select max(precio), proveedor from view_consulta where producto = 'NEVERA';
select avg(precio) from view_consulta where producto = 'NEVERA';

select round(avg(precio),2) from view_consulta where producto = 'NEVERA';


-- help functions
-- You asked for help about help category: "Functions"
-- For more information, type 'help <item>', where <item> is one of the -- -- following
-- categories:
--    Bit Functions
--    Comparison Operators
--    Control Flow Functions
--    Date and Time Functions
--    Dynamic Column Functions
--    Encryption Functions
--    Information Functions
--    JSON Functions
--    Logical Operators
--    Miscellaneous Functions
--    Numeric Functions
--    Spider Functions
--    String Functions
--    Window Functions

-- help Numeric Functions
select pow(2,3);
select sqrt(9);
select pi();
select sin(pi()/2);

-- DISTINCT
-- Representación unica de los datos contenidos en una columna
SELECT producto from view_consulta;

SELECT distinct producto from view_consulta;

-- EQUIVALENTE

SELECT producto from view_consulta GROUP BY producto;


-- interface gráfica
-- http://localhost/phpmyadmin/



