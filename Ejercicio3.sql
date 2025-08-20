/*Ejercicio 3
Nivel de dificultad: Difícil
1. Crea una tabla llamada "Productos" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "precio" (numérico).*/
CREATE TABLE Productos(
    id  SERIAL  PRIMARY KEY,
    nombre VARCHAR(255)  NOT NULL,
    precio DECIMAL  NOT NULL
);

/*2. Inserta al menos cinco registros en la tabla "Productos".*/
INSERT INTO Productos (nombre, precio)
VALUES
        ('lapiz', 2),
        ('goma de borrar', 3),
        ('cuaderno', 8),
        ('lapicera', 3),
        ('carpeta', 7),
        ('mochila', 25);

/*3. Actualiza el precio de un producto en la tabla "Productos".*/
UPDATE Productos
SET precio = 15
WHERE id=5;

/*4. Elimina un producto de la tabla "Productos".*/
DELETE FROM Productos
WHERE id=6;

/*5. Realiza una consulta que muestre los nombres de los usuarios junto con los nombres de los productos que han comprado (utiliza un INNER JOIN con la tabla "Productos").*/
''' Asumo que para este ejercicio ya existen las tablas usuarios y pedidos del ejercicio anterior (el 2).'''
SELECT u.nombre AS usuario, p.nombre AS producto
FROM usuarios u
INNER JOIN pedidos pe ON u.id = pe.cliente_id
INNER JOIN Productos p ON pe.producto_id = p.id; 
