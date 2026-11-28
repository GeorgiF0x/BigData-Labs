-- Lab 04b · Incidencia: filas duplicadas · Recarga limpia

-- Vacía las dos tablas a la vez; CASCADE respeta la FK y RESTART IDENTITY
-- devuelve los contadores a 1.
TRUNCATE TABLE notas, alumnos RESTART IDENTITY CASCADE;

-- Y de nuevo la carga limpia:
COPY alumnos (nombre, apellidos)
FROM '/datos/alumnos.csv' WITH (FORMAT csv, HEADER true);   -- COPY 20

COPY notas (id_alumno, asignatura, nota)
FROM '/datos/notas.csv' WITH (FORMAT csv, HEADER true);     -- COPY 40
