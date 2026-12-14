--CONSULTA COMBINADA DE AMBAS TABLAS
--CREACION DE VISTA

CREATE VIEW view_consulta AS
SELECT proveedores.nombre, proveedores.email, productos.nombre, productos.precio, productos.existencia FROM proveedores,productos WHERE productos.proveedor_id = proveedores.id;

--ALIAS por nombre de campos
CREATE VIEW view_consulta AS
SELECT proveedores.nombre AS proveedor,
proveedores.email,
productos.nombre AS producto,
productos.precio,
productos.existencia
FROM proveedores,productos WHERE productos.proveedor_id = proveedores.id;

--Las vistas puede ser consultadas a traves del comando show tables

show tables;

--Detalles de la creacion de la vista

show create view view_consulta;

--Ejecucion de la vista 

SELECT * FROM view_consulta;

--Modificacion de la vista para hacer referencia de los nombres de tabla como ALIAS

CREATE VIEW view_consulta AS
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A,productos AS B 
WHERE B.proveedor_id = A.id;

--Como la vista se encuentra creada, deber ser borrada antes de proceder a su actualización en BBDD 

DROP VIEW view_consulta;

--Creación de la vista modificada


CREATE VIEW view_consulta AS
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A,productos AS B 
WHERE B.proveedor_id = A.id;

--Consulta de la vista

SELECT * FROM view_consulta;

--INNER JOIN 
--De productos hacia proveedores
SELECT proveedores.nombre as proveedor,
proveedores.email,
productos.nombre as producto,
productos.precio,
productos.existencia
FROM proveedores INNER JOIN productos 
on productos.proveedor_id = proveedores.id;

-- o al revez
SELECT proveedores.nombre as proveedor,
proveedores.email,
productos.nombre as producto,
productos.precio,
productos.existencia
FROM proveedores INNER JOIN productos 
on proveedores.id = productos.proveedor_id;

--Ahora aplicando alias

SELECT A.nombre as proveedor,
A.email,
B.nombre as producto,
B.precio,
B.existencia
FROM proveedores as A INNER JOIN productos as B 
on A.id = B.proveedor_id;

--Creacion de vista basado en el ejemplo con inner join

CREATE VIEW view_consulta_inner_join AS
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A INNER JOIN productos AS B 
ON A.id = B.proveedor_id;

--Consulta

SELECT * FROM view_consulta_inner_join;


--LEFT JOIN
--Antes de realizar la prueba se añaden 3 nuevos proveedores que no van a tener prodcutos

INSERT INTO proveedores(nombre, direccion, telefono, email)
VALUES
('MABE','AV. PRESIDENTE MEDINA','02127896532','infomabe@gmail.com'),
('LG','AV. VICTORIA','02128763412','infolg@gmail.com'),
('CONDESA','AV. SAN MARTIN','+582124431212','info@condesa.com');

--Consulta
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A LEFT JOIN productos AS B
ON A.id = B.proveedor_id;

--CREACION DE VISTA DEL LEFT JOIN

CREATE VIEW view_consulta_left_join as
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A LEFT JOIN productos AS B
ON A.id = B.proveedor_id;


--RIGHT JOIN
--Para esta prueba se crearan copias de proveedores y productos, proveedores1 y productos1, se añadiran registros en productos1 los cuales contendran un proveedor_id, inexistente en proveedores1.


CREATE TABLE proveedores1(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

CREATE TABLE productos1(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id)
);

--Carga de datos para ambas tablas


INSERT INTO proveedores1(nombre,direccion,telefono,email) VALUES
('General Electric','Av. Lecuna','02127786543','GeneralE@gmail.com'),
('Whirpool','Av. Fco. de Miranda','02126815642','Whirpool1@gmail.com'),
('Condesa','Av. San Martin','02124587216','condesainfo@gmail.com'),
('Hyundai','Av. Romulo Gallegos','02126694527','hyundaicar@gmail.com'),
('MABE','AV. PRESIDENTE MEDINA','02127896532','infomabe@gmail.com'),
('LG','AV. VICTORIA','02128763412','infolg@gmail.com');

INSERT INTO productos1(proveedor_id,nombre,existencia,precio) VALUES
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
(4,'MICROONDAS',12,320.00),
(104,'LAVADORA/SECADORA',5,1500.00),
(104,'COCINA ELECTRICA',6,270.00),
(104,'NEVERA',5,450.00),
(104,'MICROONDAS',7,320.00);


--Aplicación del right join
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores1 AS A RIGHT JOIN productos1 AS B
ON A.id = B.proveedor_id;

--CREACION DE VISTA DEL RIGHT JOIN
CREATE VIEW view_consulta_right_join as
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores1 AS A RIGHT JOIN productos1 AS B
ON A.id = B.proveedor_id;


--FULL JOIN
--Nota: Mysql/MariaDB no soporta full join, esto se simula a traves de la union de left join y right join


SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A LEFT JOIN productos AS B
ON B.proveedor_id = A.id
UNION
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores1 AS A RIGHT JOIN productos1 AS B
ON A.id = B.proveedor_id;


--Creacion de vista
CREATE VIEW view_consulta_full_join AS
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores AS A LEFT JOIN productos AS B
ON B.proveedor_id = A.id
UNION
SELECT A.nombre AS proveedor,
A.email,
B.nombre AS producto,
B.precio,
B.existencia
FROM proveedores1 AS A RIGHT JOIN productos1 AS B
ON A.id = B.proveedor_id;

--CONSULTA PARA MOSTRAR PROVEEDORES Y PRODUCTOS QUE NO ESTAN QUE NO ESTAN EN LA INTERSECCIÓN
SELECT * FROM view_consulta_full_join WHERE producto is null or proveedor is null;


--CONSULTAS CONDICIONADAS BASADAS EN OPERADORES LOGICOS
--
--OPERADOR AND
--
SELECT * FROM view_consulta;

--Ahora basado en condición

SELECT * FROM view_consulta WHERE precio >= 500 AND precio <= 1000;

--Equivalente

SELECT * FROM view_consulta WHERE precio BETWEEN 500 AND 1000;
--
--OPERADOR OR
--
--Basado en condición

SELECT * FROM view_consulta WHERE producto = 'NEVERA' OR producto = 'COCINA' OR producto = 'LAVADORA';

--EQUIVALENTE

SELECT * FROM view_consulta WHERE producto IN('NEVERA','COCINA','LAVADORA');

--
--OPERADOR DE NEGACIÓN
--
--Caso negación and

SELECT * FROM view_consulta WHERE NOT(precio >= 500 AND precio <= 1000);

--Equivalente

SELECT * FROM view_consulta WHERE NOT precio BETWEEN 500 AND 1000;

--CASO NEGACION OR

SELECT * FROM view_consulta WHERE NOT(producto = 'NEVERA' OR producto = 'COCINA' OR producto = 'LAVADORA');

--EQUIVALENTE

SELECT * FROM view_consulta WHERE producto NOT IN('NEVERA','COCINA','LAVADORA');

--DISYUNCIÓN EXCLUYENTE

SELECT * FROM view_consulta WHERE producto = 'NEVERA' XOR precio < 700;

--Columnas calculadas
--Consiste en la implementación de funciones sobre los datos contenidos en los campos de las tablas

SELECT SUM(CAMPO) FROM NOMBRE DE TABLA; -- SUMATORIA
SELECT MIN(CAMPO) FROM NOMBRE DE TABLA; -- MÍNIMO
SELECT MAX(CAMPO) FROM NOMBRE DE TABLA; -- MAXIMO
SELECT AVG(CAMPO) FROM NOMBRE DE TABLA; -- PROMEDIO
SELECT COUNT(CAMPO) FROM NOMBRE DE TABLA; -- CONTAR DIFERENTES DE NULL

--

SELECT sum(existencia) FROM view_consulta WHERE producto = 'NEVERA';
SELECT min(precio),proveedor FROM view_consulta WHERE producto = 'NEVERA';
SELECT max(precio),proveedor FROM view_consulta WHERE producto = 'NEVERA';
SELECT avg(precio) FROM view_consulta WHERE producto = 'NEVERA';
SELECT round(avg(precio),2) FROM view_consulta WHERE producto = 'NEVERA';

--DISTINCT
--Representación unica de los datos contenidos en una columna

SELECT DISTINCT producto from view_consulta;

--EQUIVALENTE

SELECT producto FROM view_consulta GROUP BY producto;