-- Lab 04 · Paso 9 · Crear las tablas
-- Ejecutar en el Query Tool de la base de datos "prueba".

-- Tabla de alumnos
CREATE TABLE alumnos (
    id_alumno INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL
);

-- Tabla de notas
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
