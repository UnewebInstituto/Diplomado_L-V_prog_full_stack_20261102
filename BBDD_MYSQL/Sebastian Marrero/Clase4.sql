create database bd_sebastian_marrero;

-- Ejecutar el restore

-- Ordanamiento de los datos

-- por omisión el ordenamiento es ascendente, pero se puede especificar descendente con la palabra clave DESC.
select * from view_consulta order by precio;

select * from view_consulta order by precio DESC;

-- se puede ordenar por más de una columna, en cuyo caso se ordena primero por la primera columna y luego por la segunda.
select * from view_consulta order by proveedor ASC, precio DESC;
--consulta resumen
select proveedor, 
       sum(existencia) as existencia,
       max(precio) as precio_max,
       min(precio) as precio_min,
       round(avg(precio),2) as precio_promedio
       from view_consulta group by proveedor;

-- creación de vista resumen
create view view_resumen as
select proveedor, 
       sum(existencia) as existencia,
       max(precio) as precio_max,
       min(precio) as precio_min,
       round(avg(precio),2) as precio_promedio
       from view_consulta group by proveedor;

-- Asociacion de muchos a muchos se crea la tabla alumnos
create table alumnos(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    primary key(id)
);


-- se crea la tabla asignaturas
create table asignaturas(
    id integer auto_increment,
    nombre varchar(80),
    primary key(id)
);

-- carga de datos en ambas tablas
insert into alumnos(nombre, apellido) 
values
('Veronica', 'Apolinaria'),
('Erick', 'Matos'),
('Samuel', 'Regardiz'),
('Arnaldo', 'Camacho'),
('Sebastian', 'Marrero');


insert into asignaturas(nombre)
values
('Lógica de programación'),
('HTML'),
('JavaScript'),
('BBDD MySQL');


-- Se crea la tabla intermedia para la relación muchos a muchos
create table alumnos_asignaturas(
    alumno_id integer,
    asignatura_id integer,  
    primary key(alumno_id, asignatura_id),  
    foreign key(alumno_id) references alumnos(id),
    foreign key(asignatura_id) references asignaturas(id)
);

insert into alumnos_asignaturas(alumno_id, asignatura_id)
values
(1, 1),
(1, 2),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(4, 3),
(5, 1),
(5, 4);

-- consulta en donde se combinan los datos de ambas tablas a través de la tabla intermedia.
select alumnos.nombre, 
       alumnos.apellido,
       asignaturas.nombre as asignatura
       from alumnos, asignaturas, alumnos_asignaturas
       where alumnos_asignaturas.alumno_id = alumnos.id and 
             alumnos_asignaturas.asignatura_id = asignaturas.id;

-- cambio de ordenamiento de la consulta anterior, ahora se ordena por asignatura y luego por apellido del alumno.
select asignaturas.nombre as asignatura,
       alumnos.nombre, 
       alumnos.apellido
       from alumnos, asignaturas, alumnos_asignaturas
       where alumnos_asignaturas.alumno_id = alumnos.id and 
             alumnos_asignaturas.asignatura_id = asignaturas.id;

-- definición basada en alias y ordenamiento de los datos
select B.nombre as asignatura,
       A.apellido,
       A.nombre
       from alumnos as A, asignaturas as B, alumnos_asignaturas as C
       where C.alumno_id = A.id and 
         C.asignatura_id = B.id
     ORDER BY A.apellido, A.nombre;

-- Creación de la vista para la consulta anterior
-- Se borra previamente la vista si existe

drop view if exists view_alumnos_asignaturas;

create view view_alumnos_asignaturas as 
select A.apellido,
       A.nombre,
       B.nombre as asignatura
       from alumnos as A, asignaturas as B, alumnos_asignaturas as C
       where C.alumno_id = A.id and 
         C.asignatura_id = B.id
     ORDER BY A.apellido, A.nombre;

