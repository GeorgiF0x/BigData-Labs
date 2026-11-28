-- Lab 04 · Propuesta práctica · Tercera tabla: asignaturas
-- Ejecutar sobre la base de datos "prueba" con las tablas de los pasos anteriores.

-- 1. Crear la tabla. UNIQUE impide dar de alta dos veces la misma asignatura.
CREATE TABLE asignaturas (
    id_asignatura INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre_asignatura VARCHAR(80) NOT NULL UNIQUE
);

-- 2. Insertar las dos asignaturas
INSERT INTO asignaturas (nombre_asignatura)
VALUES
    ('Big Data'),
    ('Python');

-- 3. Añadir id_asignatura a notas como clave foránea.
--    Se crea admitiendo NULL porque las notas que ya existen aún no tienen valor.
ALTER TABLE notas
    ADD COLUMN id_asignatura INTEGER,
    ADD CONSTRAINT fk_notas_asignaturas
        FOREIGN KEY (id_asignatura)
        REFERENCES asignaturas(id_asignatura);

-- 4. Asociar cada nota a su asignatura usando el texto que ya guardaba
UPDATE notas
SET id_asignatura = asignaturas.id_asignatura
FROM asignaturas
WHERE asignaturas.nombre_asignatura = notas.asignatura;

-- Todas las notas tienen asignatura: a partir de ahora es obligatoria
ALTER TABLE notas
    ALTER COLUMN id_asignatura SET NOT NULL;

-- La columna de texto ya está duplicada en asignaturas: se elimina
ALTER TABLE notas
    DROP COLUMN asignatura;

-- 5. Nombre del alumno, asignatura y nota (tres tablas)
SELECT
    alumnos.nombre,
    alumnos.apellidos,
    asignaturas.nombre_asignatura AS asignatura,
    notas.nota
FROM notas
INNER JOIN alumnos
    ON alumnos.id_alumno = notas.id_alumno
INNER JOIN asignaturas
    ON asignaturas.id_asignatura = notas.id_asignatura
ORDER BY alumnos.nombre, asignaturas.nombre_asignatura;
