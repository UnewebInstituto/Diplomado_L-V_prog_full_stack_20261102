CREATE DATABASE BD_samuel_01,

use bd_samuel;

show tables;

show create table contanctos2;

select * from contactos2;

insert into contactos2(cedula,nombre,apellido,telefono,email,direccion) values
('v19012','ana','vazquez','4144577854','avasquez@gmail.com','santa fe');


create table contactos3(
    id integer auto_increment,
    documento_ced char(1),
    numero_ced integer,
    nombre varchar (80),
    apellido varchar (80),
    telefono varchar(40),
    email varchar (120),
    direccion text,
    primary key (id),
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


show create table proveedores;
show create table productos

insert into proveedores(nombre,direccion,telefono,email)values
('general electric','av.lecuna','+58212323243','info@gmail.com'),
('whirpool','av,fco. de miranda','+5820130190','info@whipool.com'),
('condesa','av.san martin','+58234782304','info@condesa'),
('hyundai','av.romulo gallegos','+58298130','hyuandai@gmail.com');

insert into productos(proveedor_id, nombre, existencia, precio) values
(1,'nevera' ,6,  550.75),
(1,'cocina' ,12, 320.50),
(1,'lavadora'   ,3,    800.25),
(1,'secadora'   ,4,    500.00),
(2,'aire acondiionado',9,   450.50),
(2,'lavadora'   ,8,    700.00),
(2,'nevera' ,3,   700.00),
(2,'cocina',8,  420.50),
(3,'horno eletrico',6,  490.50),
(3,'horno de gas',3,    300.75),
(3,'aire acondicionado',6,  600.00),
(4,'lavadora secadora',3,   15000.00),
(4,'cocina electrica',12,   370.00),
(4,'nevera',8,  800.00);


insert into productos(proveedor_id, nombre, existencia, precio)values
(7,"nevera"         ,6   ,550.75);

delete from proveedores where id = 1;


update proveedores set id=id11 where id = 1;

update productos where proveedor_id =3;

delete from productos where proveedor_id= 3;

update proveedores set id = 33 where id = 33;

delete from proveedores where id = 33;


select proveedores.nombre,
        proveedores.email,
        productos.nombre,
        productos.precio,
        productos.existencia
        from proveedores, productos
        where productos.proveedor_id = proveedores.id;