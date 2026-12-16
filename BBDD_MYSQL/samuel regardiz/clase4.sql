--ordenamiento de los datos


--

--por omision el ordenamiento es ascendente, pero se puede especificar desc para descendente
    select * from consulta order by precio;
    select * from consulta order by precio desc;

--se puede ordenar por mas de una columna, en ese caso se ordena primero por la primera columna y luego por la segunda
    select * from consulta order by proveedor, precio;
    select * from consulta order by proveedor desc, precio;
 

 --dame una consulta resumen

 select proveedor, 
 sum(existencia), 
 max(precio), 
 min(precio), 
 round(avg(precio), 2) 
 from view_consulta group by proveedor;

 --creacion de vista resumen

 create view v_resumen as
 select proveedor, 
 sum(existencia) as total_existencia, 
 max(precio) as max_precio, 
 min(precio) as min_precio, 
 round(avg(precio), 2) as avg_precio
 from view_consulta group by proveedor;

 --asosiacion de muchos  a muchos
 --se crea la tabla alummnos


 --se crea la tabla asignaturas

 create table alumnos(
    id int auto_increment,
    nombre varchar(50),
    apellido varchar(80),
    primary key (id)
 );


 create table asignaturas(
    id int auto_increment,
    nombre varchar(50),
    descripcion varchar(80), 
    primary key (id)
 );


 --carga de datos en ambas tablas

 insert into alumnos(nombre, apellido) 
 values 
 ('veronica', 'apolinar'),
 ('samuel', 'regardiz'),
 ('erick', 'matos'),
 ('arnaldo', 'camacho'),
 ('sebastian', 'marreno');


 insert into asignaturas(nombre)
 values
 ("logica de programacion"),
 ("html"),
 ("javascript"),
 ("bbdd mysql");


 create table alumnos_asignaturas (
    alumno_id int,
    asignatura_id int,
    primary key (alumno_id, asignatura_id),
    foreign key (alumno_id) references alumnos(id),
    foreign key (asignatura_id) references asignaturas(id)
);


 insert into alumnos_asignaturas (alumno_id, asignatura_id)
 values
 (1,1),
 (1,2),
 (2,4),
 (3,1),
 (3,2),
 (3,3),
 (4,3),
 (5,1),
 (5,4);


--consulta,donde se convinan los datos de ambas tablas a traves de la tabla intermedia.

select alumnos.nombre, 
       alumnos.apellido,
       asignaturas.nombre as asignatura
       from alumnos, asignaturas, alumnos_asignaturas
       where alumnos_asignaturas.alumno_id = alumnos.id and 
             alumnos_asignaturas.asignatura_id = asignaturas.id;
       


--definicion basada en alias
select B.nombre as asignatura,
       A.apellido,
       A.nombre
       from alumnos as A, asignaturas as B, alumnos_asignaturas as C
       where C.alumno_id = A.id and 
         C.asignatura_id = B.id
     ORDER BY A.apellido, A.nombre;


--creacion de una vista para la consulta anterior
create view v_alumnos_asignaturas as
select B.nombre as asignatura,
       A.apellido,
       A.nombre
       from alumnos as A, asignaturas as B, alumnos_asignaturas as C
       where C.alumno_id = A.id and 
         C.asignatura_id = B.id
     ORDER BY A.apellido, A.nombre;