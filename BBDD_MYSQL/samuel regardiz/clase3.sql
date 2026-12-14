
create view view_consulta as
select proveedores.nombre,
        proveedores.email,
        productos.nombre as producto,
        productos.precio,
        productos.existencia
        from proveedores, productos
        where productos.proveedor_id = proveedores.id;

 -- ALIAS por nombres de campos
 
        show table;

--

        show create viww view_consulta 

--

        select * from view_consulta;

-- modificacion de la vista para hacer referencia de  los nombres de tabla como alias


create view view_consulta as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;


        Drop view view_consulta;

        create view view_consulta as
SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

       select * from view_consulta;


SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores inner join productos
       on productos.proveedor_id = proveedores.id;

--creacion de vista basado en el ejemplo con inner join
create view view_consulta_inner_join as
SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores inner join productos
       on productos.proveedor_id = proveedores.id;


--borrar vista view_consulta_inner_join 

drop view view_consulta_inner_join;


--left join
--antes de prueba se añade 3 nuevos produtos
--que no van a tener productos

insert into provedores (nombre, direccion, telefono, email)
values
("mabe","av.presidente medina","+5891297432787","info@mabe.info")
('LG','AV. VICTORIA','+582126431212','info@lg.com'),
('CONDESA','AV. SAN MARTIN','+582124431212','info@condesa.com');


SELECT proveedores.nombre as proveedor,
       proveedores.email,
       productos.nombre as producto,
       productos.precio,
       productos.existencia
       from proveedores as A left join productos
       on productos.proveedor_id = proveedores.id;




--RIGHT NOW
       --PARA ESTA PRUEBA SE CREARAN COPIAS DE PROVEEDORES Y PRODUCTOS
       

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
INSERT INTO proveedores(nombre, direccion, telefono,   email) values
('GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),
('WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543', 'info@whirpool.com'),
('CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),
('HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com');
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
(2,'COCINA'            ,9   ,420.50),
(3,'HORNO ELECTRICO'   ,5   ,490.50),
(3,'HORNO A GAS'       ,9   ,300.75),
(3,'MICRONDAS'         ,25   ,200.75),
(3,'AIRE ACONDICIONADO',6   ,600.00),
(4,'LAVADORA/SECADORA' ,12   ,1500.00),
(4,'COCINA ELECTRICA'  ,12  ,370.00),
(4,'NEVERA'            ,17  ,450.00),
(4,'MICRONDAS'         ,12  ,320.00);



SELECT A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores1 as A right join productos1 as B
       on B.proveedor_id = A.id;

--creacion de vista del right join

-- full join 
--nota: mysql/mariDB. no soportafull join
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

select * from view_consulta_full_join
where producto is null or proveedor is null;
-- creacion de la vista



--consultas condicionadas basadas en operadores logicos

--operador and
select * from  view_consulta;
--ahora basada en condicion
select * from  view_consulta where precio >= 500 and precio <=1000;

--equivalente 

select * from  view_consulta where precio between 500 and 100;

--operador or
--basada en condicion

select * from view_consulta where producto = "nevera" or producto = "cocina" or producto = "lavadora";

--equivalente 

select * from view_consulta where producto in("never","cocina","lavadora");


--operador de negacion

-- caso and

select * from  view_consulta where not (precio >= 500 and precio <=1000);

select * from view_consulta WHERE NOT precio between 500 and 1000;


select * from view_consulta where producto = "nevera" or producto = "cocina" or producto = "lavadora";

select * from view_consulta where producto ="nevera" xor precio < 700;


--colummnas calculadas 
--consiste en la implementacion de funciones sobre los datos
--contenidos en los campos de las tablas

select sum(campo) from tabla;
select min(campo) from tabla;
select avg(campo) from tabla;
select max(campo) from tabla
select count(campo) from tabla;

select sum(existencia) from view_consulta where producto = "nevera";
select min(precio) from view_consulta where producto = "nevera";
select max(precio) from view_consulta where producto = "nevera";
select avg (precio) from view_consulta where producto = "nevera";
select round(avg (precio),2) from view_consulta where producto = "nevera";