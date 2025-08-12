create database ejercicio;

CREATE TABLE departamentos(
	id_departamentos INT AUTO_INCREMENT PRIMARY KEY,
    nombre varchar(100) NOT NULL UNIQUE
);

CREATE TABLE profesores(
	id_profesor INT AUTO_INCREMENT PRIMARY KEY,
    nombre_profesor VARCHAR(100) NOT NULL,
    apellido_profesor VARCHAR(100) NOT NULL,
    id_departamentos INT,
    FOREIGN KEY(id_departamentos) REFERENCES departamentos(id_departamentos)
);

CREATE TABLE estudiantes(
	id_estudiantes INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estudiante VARCHAR(100) NOT NULL,
    apellido_estudiante VARCHAR(100) NOT NULL,
    dni_estudiante VARCHAR(10) UNIQUE NOT NULL
);

CREATE TABLE cursos(
	id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL,
    id_profesor INT,
    FOREIGN KEY (id_profesor) REFERENCES profesores(id_profesor)
);
 
CREATE TABLE inscripciones(
	id_inscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT,
    id_curso INT,
    fecha_inscripcion DATE NOT NULL,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiantes),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

/* INSERTAR DATOS Departamentos */
INSERT INTO departamentos (nombre) VALUES ('Matemáticas');
INSERT INTO departamentos (nombre) VALUES ('Ciencias');
INSERT INTO departamentos (nombre) VALUES ('Historia');

/*INSERTAR DATOS EN PROFESORES*/
INSERT INTO profesores (nombre_profesor, apellido_profesor, id_departamentos) VALUES 
('Juan', 'Pérez', 1);
INSERT INTO profesores (nombre_profesor, apellido_profesor, id_departamentos) VALUES
 ('Ana', 'Gómez', 2);
INSERT INTO profesores (nombre_profesor, apellido_profesor, id_departamentos) VALUES 
('Carlos', 'Rodríguez', 3);

/*INSERTAR DATOS DE ESTUDIANTES*/
INSERT INTO estudiantes (nombre_estudiante, apellido_estudiante, dni_estudiante) VALUES
 ('Pedro', 'García', '12345678');
INSERT INTO estudiantes (nombre_estudiante, apellido_estudiante, dni_estudiante) VALUES 
('Lucía', 'Martínez', '23456789');
INSERT INTO estudiantes (nombre_estudiante, apellido_estudiante, dni_estudiante) VALUES 
('Mario', 'López', '34567890');

/*INSERTAT DATOS EN CURSOS*/
INSERT INTO cursos (nombre_curso, id_profesor) VALUES ('Álgebra', 1);
INSERT INTO cursos (nombre_curso, id_profesor) VALUES ('Biología', 2);
INSERT INTO cursos (nombre_curso, id_profesor) VALUES ('Historia Antigua', 3);

/*INSERTAR DATOS EN INSCRIPCIONES*/
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion) VALUES (1, 1, '2025-03-01');
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion) VALUES (2, 2, '2025-03-02');
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion) VALUES (3, 3, '2025-03-03');
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion) VALUES (1, 2, '2025-03-05');





