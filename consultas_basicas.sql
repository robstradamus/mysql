CREATE DATABASE Libreria;
USE Libreria;

CREATE TABLE libros(
id int primary key auto_increment,
titulo_libro varchar (100),
autor_libro varchar (100),
anio_publicacion YEAR(4),
genero_libro varchar (50),
precio_libro decimal(5,2)
);

insert into libros(titulo_libro, autor_libro, anio_publicacion, genero_libro, precio_libro) values
('Cien Años de Soledad', 'Gabriel Garcia Marquez', 1967, 'Novela', 150.000),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 1605, 'Novela', 120.000),
('La Sombra del Viento', 'Carlo Ruiz Zafon',2001, 'Novela', 100.000);

select * from libros;
select * from libros where anio_publicacion = 0;
select id from libros where titulo_libro = 'Cien Años de Soledad';
update libros set precio_libro = 10.000 where id = (select id from libros where titulo_libro = 'Cien Años de Soledad');

select id from libros where anio_publicacion >= 0;
update libros set anio_publicacion = 1960 where id = (select id from libros where titulo_libro = 'Don Quijote de la Mancha');
