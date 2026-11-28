-- Lab 04b · Paso 4 · Verificar la ingesta
-- Con una carga limpia: 20 alumnos (ids 1-20) y 40 notas entre 3.90 y 9.60.

SELECT * FROM alumnos ORDER BY id_alumno;

SELECT count(*) AS notas, min(nota) AS min_nota, max(nota) AS max_nota FROM notas;

-- Incidencia: si la tabla ya tenía filas (3 alumnos y 5 notas de la parte A),
-- COPY añade al final (23 alumnos, 45 notas) y los alumnos del CSV reciben los ids 4-23.
-- Las notas del CSV siguen apuntando a los ids 1-20, así que caen sobre otros alumnos.
-- La clave foránea no lo detecta: esos ids existen. Esta consulta lo deja a la vista:
SELECT alumnos.id_alumno, alumnos.nombre, alumnos.apellidos,
       notas.asignatura, notas.nota
FROM alumnos
INNER JOIN notas
    ON alumnos.id_alumno = notas.id_alumno
WHERE alumnos.id_alumno IN (1, 4)
ORDER BY alumnos.id_alumno, notas.id_nota;
