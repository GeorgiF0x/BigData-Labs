-- Lab 04 · Paso 11 · Insertar datos de prueba

-- Insertar alumnos (id_alumno lo genera PostgreSQL: GENERATED ALWAYS AS IDENTITY)
INSERT INTO alumnos (nombre, apellidos)
VALUES
    ('Ana', 'García López'),
    ('Luis', 'Martín Pérez'),
    ('Marta', 'Sánchez Ruiz');

-- Insertar notas (id_alumno indica a qué alumno pertenece cada nota)
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES
    (1, 'Big Data', 8.50),
    (1, 'Python', 9.00),
    (2, 'Big Data', 6.50),
    (3, 'Python', 7.50),
    (3, 'Big Data', 8.00);
