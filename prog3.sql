use institucion_academica;
CREATE TABLE alumno (
	id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_y_apellido VARCHAR(50),
    email VARCHAR(50),
    dni INT UNIQUE,
    f_nacimiento DATE,
    sexo VARCHAR(50),
    ciudad VARCHAR(50)
);
INSERT INTO alumno (nombre_y_apellido, email, dni,f_nacimiento,sexo,ciudad)VALUES 
('Robinson','robinson@gmail', 12345678,'2002-05-21','masculino','Rio Grande'),
('Maciel','maciel@gmail',123456789,'2003-02-21','masculino','Rio Grande'),
('Maxi','maxi@gmail',12345689,'2003-02-23','masculino','Rio Grande');

INSERT INTO alumno (nombre_y_apellido, email, dni,f_nacimiento,sexo,ciudad)VALUE
('Maciel','maciel@gmail',1245456789,'2003-02-21','masculino','Rio Grande'),
('Maxi','maxi@gmail',123423689,'2003-02-23','masculino','Rio Grande');

INSERT INTO alumno (nombre_y_apellido, email, dni,f_nacimiento,sexo,ciudad)VALUE
('Emanuel','diskoteka@gmail.com',123123123,'2011-06-26','masculino','Rio Grande');

select * from alumno;

UPDATE alumno SET ciudad='Mendoza' WHERE ciudad='Rio Grande';

DELETE FROM alumno WHERE ciudad='Rio Grande';