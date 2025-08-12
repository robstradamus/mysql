create database tienda_electronica;
use tienda_electronica;

create table fabricante(
id int primary key auto_increment,
nombre varchar(50)
);

create table producto(
id int auto_increment primary key,
nombre varchar(50),
precio decimal(10,2),
id_fabricante int,
foreign key (id_fabricante) references fabricante(id)
);

insert into fabricante (nombre) values('Asus');
insert into fabricante (nombre) values('Lenovo');
insert into fabricante (nombre) values('Hewlett-Packard');
insert into fabricante (nombre) values('Samsung');
insert into fabricante (nombre) values('Seagate');
insert into fabricante (nombre) values('Crucial');
insert into fabricante (nombre) values('Gigabyte');
insert into fabricante (nombre) values('Huawei');
insert into fabricante (nombre) values('Xiaomi');

insert into producto(nombre, precio, id_fabricante) values
('Disco Duro SATA3 1TB', 68.000, 5),
('Memoria RAM DDR4 8GB', 30.000,6),
('Disco SSD 1TB', 70.000, 4),
('GeForce GTX 1050Ti', 120.000,7),
('GeForce GTX 1080 Xtreme', 320.000, 6),
('Monitor 24 LED FULL HD', 120.000, 1),
('Monitor 27 LED FULL HD', 160.000, 1),
('Portatil Yoga 5200', 30.000, 2),
('Portatil Idepad 320', 620.000, 2),
('Impresora HP Deskhet 3720', 70.000, 3);

-- 1) Lista el Nombre de todos los productos que hay que la tabla producto
select nombre from producto;
--
-- 2) Lista los nombre y los precios de todos los productos de la tabla producto
select nombre, precio from producto;
--
-- 3) Lista todas las columnas de la tabla producto
select * from producto;
--
-- 4) Lista el nombre de los productos y el precio con IVA incluido (0.85)
select nombre, precio * 0.85 as precio_en_ARS from producto;
--
-- 5) Lista el nombre de los productos, el precio en ARS. Utiliza lkos siguientes alias para las columnas: nombre de proucto, ARS
select nombre as nombre_del_prodcuto, precio * 0.85 as ARS from producto;
--
-- 6) Lista los nombres y los precios de todos los productos de la tabla producto conviertiendo los nombres en mayusculas 
select upper(nombre) as nombre_mayus, precio from producto; 
--
-- 7) Lista los nombres y los precios de todos los productos de la tabla producto, convirtiendo los nombres a minusculas
select lower(nombre) as nombre_min, precio from producto;
--
-- 8) Lista el nombre de todos los fabricantes en una columna, y en otra columna obtenga los dos primeros caracteres del nombre fabricante
select nombre as fabricante, upper(substring(nombre, 1, 2)) as dos_caracteres from fabricante;
--
-- 9) Lista los nombres y los precios de todos los productos de la tabla proiducto, redondeando el valor del precio
select nombre, round(precio) as precio_redondeado from producto;
--
-- 10) Lista los nombres y los precios de todos los productos de la tqabla producto, 
--  truncando el valor del precio para mostrarlo sin nunuga cifra decimal
select nombre, truncate(precio,0) as precio_truncado from producto;
--
-- 11) Lista el identificador de los fabricantes que tienen productos en la tabla producto
select id_fabricante from producto;
--
-- 12) Lista el identificador de los fabricantres que tienen los productos en la tabla producto, eliminando los identificadores que aparecen repetidos
select distinct id_fabricante from producto;
--
-- 13) Lista los nombre de los fabriocantes ordenados de formas ascendente
select nombre from fabricante order by nombre asc;
--
-- 14) Lista el nombre de los fabricantes ordenados de forma descendente
select nombre from fabricante order by nombre desc;
--
-- 15) Lista los nombres de los productos ordenados en primer lugar por el nombre de forma ascendente
-- y en segundo lugar por el precio de forma descendente
select nombre from producto order by nombre asc, precio desc;
--
-- 16) Devuelve una lista con las 5 primeras filas de la tabla fabricante
select * from fabricante limit 5;
--
-- 17) Devuelve una lista con dos filas a partire de la cuarta fila de la tabla fabricante. La cuarta fila se debe incluir en la respuesta
select * from fabricante limit 3,2;
--
 -- 18) Lista el nombre y el precio del producto mas barato. (Utilizar solamente clausulas)
 select nombre, precio from producto order by precio asc limit 1;
 --
-- 19) Lista el nombre y el precio del producto mas caro. (Utilize solamente clausulas)
select nombre, precio from producto order by precio desc limit 1;
--
-- 20) Lista el nombre de todos los productos del fabricante cuyo identificador de fabricante es igual a 2
select nombre from producto where id_fabricante = 2;
--
-- 21) Lista el nombre de los productos que tienen un precio menor o igual a 120
select nombre from producto where precio <= 120;
--
-- 22) Lista el nombre delos productos que tienen un precio mayor o igual a 120
select nombre from producto where precio >= 120;
--
-- 23) Lista el nombre de los productos que NO TIENEN un precio mayor o igual a 400
select nombre from producto where precio < 400;
--
-- 24) Lista todos los productos que tengan un precio entre 80 y 300. SIn utilizar el operador between
select nombre from producto where precio > 80 and precio < 300;
--
-- 25) Lista todos los productos que tengan un precio entre 60 y 200. Utilizando el operador BETWEEN
select nombre from producto where precio between 60 and 200;
--
-- 26) Lista todos los productos que tengan un precio mayor que 200 y que el identificador sea igual a 6
select * from producto where precio > 200 and id_fabricante = 6;
--
-- 27) Lista todos los productos donde el identificador de fabricante sea 1, 3, o 5. Sin utilizar el operador insert
select * from producto where id_fabricante = 1 or id_fabricante = 3 or id_fabricante = 5;
--
-- 28) Lista todos los productos donde el identificador de fabricante sea 1, 3, o 5. Utilizar el operador IN
select * from producto where id_fabricante in ( 1,3,5);
--
-- 29) Lista el nombre y el precio de los productos en centimos(Habra que multiplicar por 100 el valor del precio). Cree un alias para
-- la columna que contiene el precio que se llame centimos
select nombre, precio * 100 as centimos from producto;
--
-- 30) Lista los nombres de los fabricantes cuyo nombre empiece por la letra S
select nombre from fabricante where nombre like 'S%';
--
-- 31) Lista los nombres de los fabricantes cuyo nombre termine por la vocal e.
select nombre from fabricante where nombre like '%e';
--
-- 32) Lista los nombres de los fabricantes cuyo nombre contenga el caracter w.
select nombre from fabricante where nombre like '%w%'; 
--
-- 33) Lista los nomrbes de los fabricantes cuyo nombre sea de 4 caracteres
select nombre from fabricante where length(nombre) = 4;
--
-- 34) Devuelve una lista con el nombre de todos los productos que contienen la cadena 'Portatil' en el nombre
select nombre from producto where nombre like '%Portatil%';
--
-- 35) Devuelve una lista con el nombre de todos los productos que contienen la cadena 'Monitor' en el nombre y tienen un precio inferior a 215
select nombre from producto where nombre like '%Monitor%' and precio < 150;
--
-- 36) Lista el nombre y el precio de todos los productos dque tengan un precio mayor o igual a 180. Ordene el resultado en primer lugar por el precio
-- ( en orden descendente) y en segundo lugar por el nombre ( en orden ascendente)
select nombre, precio from producto where precio >= 180 order by precio desc, nombre asc;
--

-- 					--------CONSULTAS MULTITABLAS------
--
-- 1) Devuelve una lista con el nombre del producto, precio y nombre de fabricante de todos los productos de la base de datos
select p.nombre, p.precio, f.nombre as nombre_fabricante from producto p, fabricante f where p.id_fabricante = f.id;
--
-- 2) Devuelve una lista con el nombre del producto, precio y nombre de fabricante de todos los productos de la base de dato
-- Ordene el resultado por el nombre del fabricante, por orden alfabetico
select p.nombre, p.precio, f.nombre as nombre_fabricante from producto p, fabricante f where p.id_fabricante = f.id order by f.nombre asc;
--
-- 3) Devuelve una lista con el identificador del producto, nombre del producto, identificador del fabricante, de todos los productos de la base de datos
select p.id, p.id_fabricante, f.nombre as nombre_fabricante from producto p, fabricante f where p.id_fabricante = f.id;
--
-- 4) Devuelve una lista con el identificador del producto, nombnre del producto, identificador del fabricante y nombre del fabricante, de todos los productos
select p.nombre, p.precio, f.nombre as nombre_fabricante from producto p, fabricante f where p.id_fabricante = f.id and p.precio = (select min(precio) from producto);
--
-- 5) Devuelve el nombre del producto, su precio y el nombre de su fabricante, del producto mas caro
select p.nombre, p.precio, f.nombre as nombre_fabricante from producto p, fabricante f where p.id_fabricante = f.id and p.precio = (select max(precio) from producto);
--
-- 6) Devuelve una lista de todos los productos del fabricante Lenovo
select * from producto where id_fabricante = (select id from fabricante where nombre = 'Lenovo');
--
-- 7) Devuelve una lista de todos los productos del fabricante Crucial que tengan un precio mayor que 200
select * from producto where id_fabricante = (select id from fabricante where nombre = 'Crucial') and precio > 200;
--
-- 8) Devuelve un listado con todos los productos de los fabricantes Asus, Hewlett-Packardy Seagate. Sin utilizar el operador IN
select * from producto where id_fabricante = (select id from fabricante where nombre = 'Asus') or 
id_fabricante = (select id from fabricante where nombre = 'Hewlett-Packard') or
id_fabricante = (select id from fabricante where nombre = 'Seagate');
--
-- 9) Devuelve un listado con todos los productos de los fabricantes Asus, Hewlett-Packardy Seagate. Utilizando el operador IN
select * from producto where id_fabricante in (select id from fabricante where nombre IN('Asus','Hewlett-Packard','Seagate'));
