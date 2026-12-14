-- Consulta combinada de ambas tablas
-- Creacion de vista
create view view_consulta as
select proveedores.nombre,
    proveedores.email,
    productos.nombre,
    productos.precio,
    productos.existencia
    from proveedores, productos
    where productos.proveedor_id = proveedores.id;

-- Alias por nombres de campos
create view view_consulta as
select proveedores.nombre as proveedor,
    proveedores.email,
    productos.nombre as producto,
    productos.precio,
    productos.existencia
    from proveedores, productos
    where productos.proveedor_id = proveedores.id;

-- Las vistas pueden ser concultadas a traves del comando show table
show tables;

-- Detalles de la creacion de la vista
show create view view_consulta;

-- Ejecutar la vista
select * from view_consulta;

-- Modificacion de la vista para hacer referencia de los nombres de tablas como alias
create view view_consulta as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A, productos as B
    where B.proveedor_id = A.id;

-- Como la vista se encuentra creada, debe ser borrada antes de proceder a su actualizacion en bbdd
drop view view_consulta;

-- Ahora se procede a crear la vista
create view view_consulta as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A, productos as B
    where B.proveedor_id = A.id;

-- Consultar el resultado
select * from view_consulta;

-- INNER JOIN
-- de proveedores hacia productos
select proveedores.nombre as proveedor,
    proveedores.email,
    productos.nombre as producto,
    productos.precio,
    productos.existencia
    from proveedores inner join productos
    on proveedores.id = productos.proveedor_id;

-- o de productos hacia proveedores
select proveedores.nombre as proveedor,
    proveedores.email,
    productos.nombre as producto,
    productos.precio,
    productos.existencia
    from proveedores inner join productos
    on  productos.proveedor_id = proveedores.id;

-- Ahora aplicando alias
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A inner join productos as B
    on  B.proveedor_id = A.id;

-- Creacion de vista basado en el ejemplo con inner join
create view vista_consulta_inner_join as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A inner join productos as B
    on  B.proveedor_id = A.id;

-- borrar vista vista_consulta_inner_join
drop view vista_consulta_inner_join;

-- Se crea la vista
create view view_consulta_inner_join as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A inner join productos as B
    on  B.proveedor_id = A.id;

-- LEFT JOIN
-- Antes de realizar la prueba se anade  3 nuevos proveedores que no van a tener productos
INSERT into proveedores(nombre, direccion, telefono, email)
VALUES
('MABE','AV. PRESIDENTE MEDINA','+584127862547','INFO@MABE.COM'),
('LG','AV. VICTORIA','+584127049847','INFO@VISTORIAE.COM'),
('CONDESA','AV. SANMARTIN','+584120715547','INFO@CONDESA.COM');

select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A left join productos as B
    on  B.proveedor_id = A.id;

-- Creacion de vista de left join
create view view_consulta_left_join as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A left join productos as B
    on  B.proveedor_id = A.id;

-- RIGHT JOIN
-- PARA ESTA PRUEBA SE CREARAN COPIAS DE PROVEEDORES Y PRODUCTOS, LLAMADAS: PROVEDORES1 Y PRODUCTOS1, SE ANADIRAN REGISTROS EN PRODUCTOS1 LOS CUALES CONTRENDAR UN PROVEEDOR_ID, ENEXISTENTE EN PROVEEDORES1

CREATE table proveedores1(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(40),
    email varchar(80),
    primary key(id),
    unique(email)
);

CREATE table productos1(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    existencia integer,
    precio numeric(13,2),
    primary key(id)
);

-- CARGA DE DATOS PARA AMBAS TABLAS
INSERT into proveedores1(nombre, direccion, telefono, email) VALUES 
('GENERAL ELECTRIC', 'AV. LECUNA', '+582122348756', 'INFO@GENERALELECTRIC.COM'),
('WHIRPOOL', 'AV. FCO', '+582122398756', 'INFO@WHIRPOOL.COM'),
('CONDESA', 'AV. SAN MARTIN', '+582122123756', 'INFO@CONDESA.COM'),
('HYUNDAI', 'AV. ROMULO GALLEGO', '+582122582956', 'INFO@HYUNDAI.COM'),
('MABE','AV. PRESIDENTE MEDINA','+584127862547','INFO@MABE.COM'),
('LG','AV. VICTORIA','+584127049847','INFO@LG.COM');

INSERT into productos1(proveedor_id, nombre, existencia, precio) VALUES 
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
(4,'MICROONDAS',12,320.00),
(104,'LAVADORA/SECADORA',12,1550.00),
(104,'COCINA ELECTRICA',24,470.00),
(104,'NEVERA',16,550.00),
(104,'MICROONDAS',24,370.00);

select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores1 as A right join productos1 as B
    on  B.proveedor_id = A.id;
    
-- creacion de vistas de right join
create view view_consulta_right_join as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores1 as A right join productos1 as B
    on  B.proveedor_id = A.id;

-- FULL JOIN
-- NOTA: MySQL/MariaDB, no soporta Full Join, esto se simula a traves de la union de 

select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A left join productos as B
    on  B.proveedor_id = A.id
union
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores1 as A right join productos1 as B
    on  B.proveedor_id = A.id;

-- Creacion de la vista
create view view_consulta_full_jois as
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores as A left join productos as B
    on  B.proveedor_id = A.id
union
select A.nombre as proveedor,
    A.email,
    B.nombre as producto,
    B.precio,
    B.existencia
    from proveedores1 as A right join productos1 as B
    on  B.proveedor_id = A.id;

-- consulta para mostrar proveedores y productos que no estan en la intercepcion

select * from view_consulta_full_jois
where producto is null or proveedor is null;


-- Consultas condicionadas basadas en operadores logicos

-- operador and
select * from view_consulta;
-- Ahora basada en condicion
select * from view_consulta where precio >= 500 and precio <= 1000;
-- Equivalente 
select * from view_consulta where precio between 500 and 1000;

-- Operador or
-- Basado en condicion
select * from view_consulta where producto = 'NEVERA' OR producto = 'COCINA' or producto = 'LAVADORA';
-- Equivalente
select * from view_consulta where producto in('NEVERA','COCINA','LAVADORA');

-- OPERADOR DE NEGACION 
-- CASO negacion AND
select * from view_consulta where NOT(precio >= 500 and precio <= 1000);
-- Equivalente 
select * from view_consulta where NOT(precio between 500 and 1000);

-- CASO negacion OR
select * from view_consulta where NOT(producto = 'NEVERA' OR producto = 'COCINA' or producto = 'LAVADORA');
-- Equivalente
select * from view_consulta where producto NOT in('NEVERA','COCINA','LAVADORA');

-- DISYUNCION EXCLUYENTE XOR
select * from view_consulta where producto ='NEVERA' XOR precio < 700;

-- Columnas calculadas
-- Consiste en la implementacion de funciones sobre los datos contenidos en los campos de las tablas
select sum(campos) from nombre_de_tabla; -- sumatoria
select min(campos) from nombre_de_tabla; -- minimo
select max(campos) from nombre_de_tabla; -- maximo
select avg(campos) from nombre_de_tabla; -- promedio
select count(campos) from nombre_de_tabla; -- contar diferentes a null

select sum(existencia) from view_consulta where producto = 'NEVERA';
select min(precio), proveedor from view_consulta where producto = 'NEVERA';
select max(precio), proveedor from view_consulta where producto = 'NEVERA';
select avg(precio) from view_consulta where producto = 'NEVERA';

select round(avg(precio),2) from view_consulta where producto = 'NEVERA';

-- Help functions
-- You asked for help about help category: "Functions"
-- For more information, type 'help <item>', where <item> is one -- of the following
-- categories:
   -- Bit Functions
   -- Comparison Operators
   -- Control Flow Functions
   -- Date and Time Functions
   -- Dynamic Column Functions
   -- Encryption Functions
   -- Information Functions
   -- JSON Functions
   -- Logical Operators
   -- Miscellaneous Functions
   -- Numeric Functions
   -- Spider Functions
   -- String Functions
   -- Window Functions


-- Distinct
-- Representacion unica de los datos contenidos en una columna
select producto from view_consulta;

select distinct producto from view_consulta;
-- Equivalente
select producto from view_consulta Group by producto;