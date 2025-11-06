DROP DATABASE IF exists proveedores;
create database proveedores;
use proveedores;


CREATE TABLE proveedor(
	codigo int PRIMARY KEY auto_increment,
    direccion VARCHAR(150), 
    provincia VARCHAR (20),
    ciudad VARCHAR (20)
);

CREATE TABLE categoria(
	codigo int PRIMARY KEY auto_increment,
    nombre varchar (100) not null

);

CREATE TABLE pieza (
codigo int PRIMARY KEY auto_increment,
nombre varchar (100) not null,
color varchar(50),
precio decimal(10,2),
categoria int,
FOREIGN KEY (categoria)
REFERENCES CATEGORIA(codigo)
);

Create table proveedor_suministra_pieza (
id_proveedor int,
id_pieza int,
cantidad int not null,
primary key (id_proveedor,id_pieza,fecha),
foreign key (id_proveedor)references PROVEEDOR(codigo)



);

 /*
 VARCHAR es un String en mysql
 
 
 */