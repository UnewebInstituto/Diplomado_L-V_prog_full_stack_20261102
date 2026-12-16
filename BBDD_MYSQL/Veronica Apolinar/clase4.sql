create database bd_veronica;

-- ejecutar el restore

-- Ordenamiento de los datos

-- Por omision el ordenamiento es ascendente, pero se puede especificar  descendente con la palabra clave DESC
select * from view_consulta order by precio;

select * from view_consulta order by precio Desc;

-- Se puede ordenar por mas de una columna, en cuyo caso se ordena primero por la primera columna y luego la segunda
select * from view_consulta order by proveedor ASC, precio DESC;

-- Consulta resumen
select proveedor, 
       sum(existencia) as existencia, 
       max(precio) as precio_max, 
       min(precio) as precio_min, 
       round(avg(precio),2) as precio_promedio
       from view_consulta group by proveedor;

-- Creacion de vista resumen
create view view_resumen as
select proveedor, 
       sum(existencia) as existencia, 
       max(precio) as precio_max, 
       min(precio) as precio_min, 
       round(avg(precio),2) as precio_promedio
       from view_consulta group by proveedor;

-- asociacion de muchos a muchos (4ta forma normal)
-- Se crea la tabla alumnos
create table alumnos(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    primary key(id)
);


-- Se crea la tabla asignaturas
create table asignaturas(
    id integer auto_increment,
    nombre varchar(80),
    primary key(id)
);

-- carga de datos en ambas ctablas
insert into alumnos(nombre,apellido)
values
('veronica','apolinar'),
('erick','mata'),
('sebastian','marrero'),
('samuel','barrios'),
('arnaldo','rodriguez');

insert into asignaturas(nombre)
values
('logica'),
('html'),
('js'),
('base de datos');

-- Se crea la tabla asignaturas
create table alumnos_asignaturas(
    alumno_id integer,
    asignatura_id integer,
    primary key(alumno_id, asignatura_id),
    foreign key(alumno_id) references alumnos(id),
    foreign key(asignatura_id) references asignaturas(id)
);

insert into alumnos_asignaturas(alumno_id, asignatura_id)
values
('1','1'),
('1','2'),
('2','4'),
('3','1'),
('3','2'),
('3','3'),
('3','4'),
('4','3'),
('5','1'),
('5','2');

-- Consulta, donde se combinan los datos de ambas tablas a traves de la tabla intermedia

select  alumnos.nombre,
    alumnos.apellido,
    asignaturas.nombre as asignatura
    from alumnos, asignaturas, alumnos_asignaturas
    where alumnos_asignaturas.alumno_id = alumnos.id and
          alumnos_asignaturas.asignatura_id = asignaturas.id;

select asignaturas.nombre as asignatura, 
       alumnos.nombre,
       alumnos.apellido
    from alumnos, asignaturas, alumnos_asignaturas
    where alumnos_asignaturas.alumno_id = alumnos.id and
          alumnos_asignaturas.asignatura_id = asignaturas.id;

-- Definicion basada en alias
select B.nombre as asignatura, 
       A.apellido,
       A.nombre
    from alumnos as A, asignaturas as B, alumnos_asignaturas as C
    where C.alumno_id = A.id and
          C.asignatura_id = B.id
    order by A.apellido, A.nombre;

-- Creacion view consulta
create view view_alumnos_asignaturas as
select A.apellido,
       A.nombre,
       B.nombre as asignatura
    from alumnos as A, asignaturas as B, alumnos_asignaturas as C
    where C.alumno_id = A.id and
          C.asignatura_id = B.id
    order by A.apellido, A.nombre;

-- interface grafica
-- http://localhost/phpmyadmin/