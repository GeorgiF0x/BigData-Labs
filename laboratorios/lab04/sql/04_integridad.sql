-- Lab 04 · Paso 14 · Comprobar que la relación funciona
-- Las dos sentencias DEBEN fallar: el error es el resultado esperado.
-- Ejecutarlas por separado.

-- Rechazada por la clave foránea fk_notas_alumnos: no existe el alumno 999
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES (999, 'Big Data', 10.00);

-- Rechazada por la restricción CHECK: la nota debe estar entre 0 y 10
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES (1, 'Big Data', 12.00);
