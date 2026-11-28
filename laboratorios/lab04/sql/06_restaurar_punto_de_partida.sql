-- Lab 04b · Punto de partida
-- La ampliación de la parte A (tabla asignaturas) eliminó notas.asignatura.
-- La guía de ingesta da por hecho el esquema del paso 9, así que se vuelve a él:
-- se borran las tres tablas y se recrean alumnos y notas con sus 3 alumnos y 5 notas.

DROP TABLE IF EXISTS notas, asignaturas, alumnos;

CREATE TABLE alumnos (
    id_alumno INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL
);

CREATE TABLE notas (
    id_nota INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_alumno INTEGER NOT NULL,
    asignatura VARCHAR(80) NOT NULL,
    nota NUMERIC(4,2) NOT NULL
        CHECK (nota >= 0 AND nota <= 10),

    CONSTRAINT fk_notas_alumnos
        FOREIGN KEY (id_alumno)
        REFERENCES alumnos(id_alumno)
);

INSERT INTO alumnos (nombre, apellidos)
VALUES
    ('Ana', 'García López'),
    ('Luis', 'Martín Pérez'),
    ('Marta', 'Sánchez Ruiz');

INSERT INTO notas (id_alumno, asignatura, nota)
VALUES
    (1, 'Big Data', 8.50),
    (1, 'Python', 9.00),
    (2, 'Big Data', 6.50),
    (3, 'Python', 7.50),
    (3, 'Big Data', 8.00);
