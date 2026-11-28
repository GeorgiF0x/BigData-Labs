-- Lab 04b · Paso 3 · Ingesta con COPY (Query Tool sobre la base "prueba")
-- COPY lo ejecuta el SERVIDOR: la ruta es la del contenedor (/datos/...),
-- visible gracias al bind mount ./datos:/datos del docker-compose.yml.
-- Orden obligatorio: primero alumnos, después notas (la FK exige que el alumno exista).

-- 1) Cargar los alumnos. Se listan solo las columnas del CSV
--    (id_alumno lo genera PostgreSQL por ser IDENTITY).
COPY alumnos (nombre, apellidos)
FROM '/datos/alumnos.csv'
WITH (FORMAT csv, HEADER true);
-- Resultado: COPY 20

-- 2) Cargar las notas. Incluye id_alumno porque es la clave foránea.
COPY notas (id_alumno, asignatura, nota)
FROM '/datos/notas.csv'
WITH (FORMAT csv, HEADER true);
-- Resultado: COPY 40
