--Ordenamiento de los datos.
--Por omisión el ordenamiento es ascendente, pero se puede especificar descendente con la palabra clave DESC.
SELECT * FROM view_consulta ORDER BY precio;

SELECT * FROM view_consulta ORDER BY precio DESC;

--Se puede ordenar mas de una columna, en cuyo caso se ordena primero por la primera columna y luego por la segunda.
SELECT * FROM view_consulta ORDER BY proveedor ASC, precio DESC;

--Consulta resumen
SELECT proveedor, 
    sum(existencia) as existencia, 
    max(precio) as precio_max,
    min(precio) as precio_min, 
    round(avg(precio),2) as precio_promedio 
    FROM view_consulta GROUP BY proveedor;

--Creación de vista resumen.
CREATE VIEW view_resumen as
SELECT proveedor, 
    sum(existencia) as existencia, 
    max(precio) as precio_max,
    min(precio) as precio_min, 
    round(avg(precio),2) as precio_promedio 
    FROM view_consulta GROUP BY proveedor;

--ASOCIACIÓN DE MUCHOS A MUCHOS

--Se crea la tabla alumnos
CREATE TABLE alumnos(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    primary key(id)
);

--Se crea la tabla asignaturas
CREATE TABLE asignaturas(
    id integer auto_increment,
    nombre varchar(80),
    primary key (id)
);

--Carga de datos

INSERT INTO alumnos(nombre,apellido) VALUES
('VERONICA','APOLINAR'),
('ERICK','MATOS'),
('SAMUEL','REGARDIZ'),
('ARNALDO','CAMACHO'),
('SEBASTIAN','MARRERO');


INSERT INTO asignaturas(nombre) VALUES
('LOGICA DE PROGRAMACIÓN'),
('HTML'),
('JAVASCRIPT'),
('BASE DE DATOS MYSQL');

--Creación de tabla intermedia para la relación muchos a muchos entre alumnos y asignaturas.
CREATE TABLE alumnos_asignaturas(
    alumno_id integer,
    asignatura_id integer,
    primary key (alumno_id, asignatura_id),
    foreign key (alumno_id) references alumnos(id),
    foreign key (asignatura_id) references asignaturas(id)
);

INSERT INTO alumnos_asignaturas(alumno_id, asignatura_id) VALUES
(1,1),
(1,2),
(2,4),
(3,1),
(3,2),
(3,3),
(3,4),
(4,3),
(5,1),
(5,4);

--Consulta donde se combinan las tablas alumnos y asignaturas a través de la tabla intermedia alumnos_asignaturas.

SELECT alumnos.nombre,alumnos.apellido,asignaturas.nombre as asignatura
FROM alumnos, asignaturas, alumnos_asignaturas
WHERE alumnos_asignaturas.alumno_id = alumnos.id AND alumnos_asignaturas.asignatura_id = asignaturas.id;

--Definición basada en alias para la consulta anterior.

SELECT A.apellido, A.nombre, B.nombre as asignatura
FROM alumnos A, asignaturas B, alumnos_asignaturas C
WHERE C.alumno_id = A.id AND C.asignatura_id = B.id;

--Creación de vista para la consulta anterior.
CREATE VIEW view_alumnos_asignaturas as
SELECT A.apellido, A.nombre, B.nombre as asignatura
FROM alumnos A, asignaturas B, alumnos_asignaturas C
WHERE C.alumno_id = A.id AND C.asignatura_id = B.id;