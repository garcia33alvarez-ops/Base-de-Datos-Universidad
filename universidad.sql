CREATE DATABASE universidad;
USE universidad;

-- Tabla alumnos
CREATE TABLE alumnos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    edad INT,
    carrera VARCHAR(100),
    correo VARCHAR(100)
);

-- Tabla cursos
CREATE TABLE cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    creditos INT,
    descripcion VARCHAR(255)
);

-- Tabla alumnos_cursos (relaciona alumnos con cursos)
CREATE TABLE alumnos_cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_alumno INT,
    id_curso INT,
    fecha_inscripcion DATE,
    nota DECIMAL(4,2),
    FOREIGN KEY (id_alumno) REFERENCES alumnos(id),
    FOREIGN KEY (id_curso) REFERENCES cursos(id)
);

-- Datos de prueba alumnos
INSERT INTO alumnos (nombre, apellido, edad, carrera, correo) VALUES ("Juan", "Garcia", 20, "Ingenieria", "juan@uni.edu");
INSERT INTO alumnos (nombre, apellido, edad, carrera, correo) VALUES ("Maria", "Lopez", 22, "Medicina", "maria@uni.edu");
INSERT INTO alumnos (nombre, apellido, edad, carrera, correo) VALUES ("Carlos", "Perez", 21, "Derecho", "carlos@uni.edu");
INSERT INTO alumnos (nombre, apellido, edad, carrera, correo) VALUES ("Ana", "Martinez", 19, "Arquitectura", "ana@uni.edu");
INSERT INTO alumnos (nombre, apellido, edad, carrera, correo) VALUES ("Luis", "Ramirez", 23, "Ingenieria", "luis@uni.edu");

-- Datos de prueba cursos
INSERT INTO cursos (nombre, creditos, descripcion) VALUES ("Matematicas", 4, "Calculo diferencial e integral");
INSERT INTO cursos (nombre, creditos, descripcion) VALUES ("Programacion", 3, "Fundamentos de programacion");
INSERT INTO cursos (nombre, creditos, descripcion) VALUES ("Fisica", 4, "Mecanica clasica");
INSERT INTO cursos (nombre, creditos, descripcion) VALUES ("Historia", 2, "Historia universal");
INSERT INTO cursos (nombre, creditos, descripcion) VALUES ("Ingles", 3, "Ingles intermedio");

-- Datos de prueba alumnos_cursos
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (1, 1, "2025-01-10", 85.50);
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (1, 2, "2025-01-10", 90.00);
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (2, 3, "2025-01-11", 78.00);
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (3, 2, "2025-01-12", 92.50);
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (4, 5, "2025-01-12", 88.00);
INSERT INTO alumnos_cursos (id_alumno, id_curso, fecha_inscripcion, nota) VALUES (5, 1, "2025-01-13", 76.50);

SELECT * FROM alumnos;
SELECT * FROM cursos;
SELECT * FROM alumnos_cursos;