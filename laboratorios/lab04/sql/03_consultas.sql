-- Lab 04 · Pasos 12 y 13 · Consultas
-- Ejecutar cada consulta por separado (seleccionarla y pulsar F5).

-- Paso 12 · Todos los alumnos (3 filas)
SELECT *
FROM alumnos;

-- Paso 12 · Todas las notas (5 filas)
SELECT *
FROM notas;

-- Paso 12 · Solo algunas columnas
SELECT nombre, apellidos
FROM alumnos;

-- Paso 12 · Notas de mayor a menor
SELECT *
FROM notas
ORDER BY nota DESC;

-- Paso 13 · Combinar las dos tablas relacionadas
SELECT
    alumnos.nombre,
    alumnos.apellidos,
    notas.asignatura,
    notas.nota
FROM alumnos
INNER JOIN notas
    ON alumnos.id_alumno = notas.id_alumno
ORDER BY alumnos.nombre, notas.asignatura;
