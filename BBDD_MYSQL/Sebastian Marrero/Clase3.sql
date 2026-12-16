
-- CONSULTA COMBINADA DE AMBAS TABLAS
-- CREACION DE VISTA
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

-- Las vista pueden ser consultadas a traves del
-- comando show tables
show tables;

-- Detalles de la creacion de la vista
show create view view_consulta;

-- Ejecucion de la vista
select * from view_consulta;

-- Modificacion de la vista para hacer referencia de los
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
-- antes de proceder a su actualizacion en bbdd
drop view view_consulta;

-- consultar el resultado
select * from view_consulta

-- INNER JOIN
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

-- aplicando alias 

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos AS B
       on B.proveedor_id = A.id;

-- Creacion de vista basado en el ejemplo con inner join
create view view_consulta_inner_join as 
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos as B
       on B.proveedor_id = A.id;

drop view view_consulta_inner_join;

create view view_consulta_inner_join as 
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A inner join productos as B
       on B.proveedor_id = A.id;

-- left join
-- antesde realizar la prueba se añaden 3 nuevos proveedores que no van a tener productos 
INSERT INTO proveedores(nombre,direccion,telefono,email) VALUES
('MABE','Av. PRESIDENTE MEDINA','02127733333','INFO@MABE.com'),
('LG','Av. FCO DE MIRABN','02126222222','INFO@LG.com'),
('Condesa','Av. San Martin','02124424216','condesa@gmail.com'),

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id;

-- RIGHT JOIN
-- PARA ESTA PRUEBA SE CREARAN COPIAS DE PROVEEDORES Y PRODUCTOS, LLAMADAS: PROVEDORES1 Y PRODUCTOS1, SE ANADIRAN REGISTROS EN PRODUCTOS1 LOS CUALES CONTRENDAR UN PROVEEDOR_ID, ENEXISTENTE EN PROVEEDORES1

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

-- Carga de datos de amabas tablas 

INSERT INTO proveedores1(nombre,direccion,telefono,email) VALUES
('General Electric','Av. Lecuna','02127786543','GeneralE@gmail.com'),
('Whirpool','Av. Fco. de Miranda','02126815642','Whirpool1@gmail.com'),
('Condesa','Av. San Martin','02124587216','condesainfo@gmail.com'),
('MABE','Av. PRESIDENTE MEDINA','02127733333','INFO@MABE.com'),
('LG','Av. FCO DE MIRABN','02126222222','INFO@LG.com'),
('Hyundai','Av. Romulo Gallegos','02126694527','hyundaicar@gmail.com');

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
(4,'COCINA ELECTRICA',12,370.00),
(4,'NEVERA',8,450.00),
(4,'MICROONDAS',12,320.00),
(104,'LAVADORA/SECADORA',31,2500.00),
(104,'COCINA ELECTRICA',14,670.00),
(104,'NEVERA',32,550.00),
(104,'MICROONDAS',42,370.00);

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as productos,
       B.precio,
       B.existencia
       from proveedores1 as A RIGHT join productos1 as B
       on B.proveedor_id = A.id;

-- full 
-- nota mysql mariabd no soporta full join esto se simula en la union de left y right

SELECT A.nombre as proveedor,
       A.email,
       B.nombre as productos,
       B.precio,
       B.existencia
       from proveedores1 as A left join productos1 as B
       on B.proveedor_id = A.id
union
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as productos,
       B.precio,
       B.existencia
       from proveedores1 as A RIGHT join productos1 as B
       on B.proveedor_id = A.id;

--
--

create view view_consulta_left_join as 
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A left join productos as B
       on B.proveedor_id = A.id;

--
--

create view view_consulta_right_join as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;

--
create view view_consulta_full_join as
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

    --

select * from view_consulta_full_join
where producto is null or proveedor is null;



-- Consultas condicionadas basadas en operadores logicos
-- operador and
select * from view_consulta;
select * from view_consulta where precio >= 500 and precio <= 1000;
-- Equivalente 
select * from view_consulta where precio between 500 and 1000;

-- OPERADOR OR
-- BASADO EN CONDICION 
select * from view_consulta where producto = "nevera" or producto = 'cocina' or producto = "lavadora";
-- EQUIVALENTE
select * from view_consulta where producto in('nevera', 'cocina', 'lavadora')


--operador de negacion and
--caso negacion and
select * from view_consulta where NOT(precio >= 500 and precio <= 1000);
-- Equivalente 
select * from view_consulta where not precio between 500 and 1000;

select * from view_consulta where not (producto = "nevera" or producto = 'cocina' or producto = "lavadora")
-- EQUIVALENTE
select * from view_consulta where producto not in('nevera', 'cocina', 'lavadora')

--
--

select * from view_consulta where producto = 'nevera' XOR precio < 600; 

--
-- consiste ddgsaafiybfdbdfBFSGSF
SELECT SUm(CAMPO) from table; -- sumatoria 
SELECT min(CAMPO) from table; -- minimo
SELECT max(CAMPO) from table; -- maximo 
SELECT avg(CAMPO) from table; -- promedio 
SELECT count(CAMPO) from table; -- contar diferentes de null

select sum(existencia) from view_consulta where producto = 'NEVERA';
select min(precio), proveedor from view_consulta where producto = 'NEVERA';
select max(existencia), proveedor from view_consulta where producto = 'NEVERA';
select avg(existencia) from view_consulta where producto = 'NEVERA';
select count(existencia) from view_consulta where producto = 'NEVERA';

select round(avg(existencia),2) from view_consulta where producto = 'NEVERA';


--
help 
--


select distinct producto from view_consulta;
--
select producto from view_consulta Group by producto;

-- interface gráfica
-- http://localhost/phpmyadmin/