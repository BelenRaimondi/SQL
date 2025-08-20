/* Ejercicio 2
Nivel de dificultad: Fácil
1. Crea una base de datos llamada "MiBaseDeDatos".*/
CREATE DATABASE MiBaseDeDatos;

/* 2. Crea una tabla llamada "Usuarios" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "edad" (entero).*/
CREATE TABLE usuarios(
    id  SERIAL   PRIMARY KEY,
    nombre   VACHAR (255)   NOT NULL,
    edad    INT 
);

/* 3. Inserta dos registros en la tabla "Usuarios".*/
INSERT INTO usuarios (nombre, edad)
VALUES
        ('Mariano',25),
        ('Maria', 27);

/* 4. Actualiza la edad de un usuario en la tabla "Usuarios".*/
UPDATE usuarios
SET edad = 30
WHERE id=2;

/* 5. Elimina un usuario de la tabla "Usuarios".*/
DELETE FROM usuarios
WHERE id=2;



/* Nivel de dificultad: Moderado
1. Crea una tabla llamada "Ciudades" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "pais" (texto).*/
CREATE TABLE Ciudades(
    id SERIAL PRIMARY KEY,
    nombre VACHAR(255) NOT NULL,
    pais   VACHAR(255) NOT NULL 
);

/* 2. Inserta al menos tres registros en la tabla "Ciudades".*/
INSERT INTO Ciudades(nombre, pais)
VALUES
        ('Madrid', 'España'),
        ('Buenos Aires', 'Argentina'),
        ('Miami', 'Estados Unidos'),
        ('Toronto', 'Canada'),
        ('Roma', 'Italia');

/* 3. Crea una foreign key en la tabla "Usuarios" que se relacione con la columna "id" de la tabla "Ciudades".*/
ALTER TABLE usuarios
ADD COLUMN cuidad_id INT,
ADD CONSTRAINT fk_ciudad FOREING KEY (ciudad_id) REFERENCES Ciudades(id);


/* 4. Realiza una consulta que muestre los nombres de los usuarios junto con el nombre de su ciudad y país (utiliza un LEFT JOIN).*/
SELECT (u.nombre, c.nombre, c.pais)
FROM usuarios u
LEFT JOIN Ciudades ON c.id = u.ciudad_id;

/* 5. Realiza una consulta que muestre solo los usuarios que tienen una ciudad asociada (utiliza un INNER JOIN).*/
SELECT u.nombre AS usuario, u.edad, c.nombre AS ciudad, c.pais
FROM usuarios u
INNER JOIN Ciudades c  ON u.ciudad_id = c.id;