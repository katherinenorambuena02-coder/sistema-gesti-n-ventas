
-- ===============================
-- SISTEMA DE GESTIÓN DE VENTAS
-- ===============================

CREATE TABLE Clientes (
    id_cliente INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    ciudad TEXT,
    email TEXT UNIQUE,
    telefono TEXT
);

CREATE TABLE Productos (
    id_producto INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio REAL NOT NULL,
    categoria TEXT
);

CREATE TABLE Ventas (
    id_venta INTEGER PRIMARY KEY,
    id_cliente INTEGER,
    id_producto INTEGER,
    fecha TEXT,
    cantidad INTEGER,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

INSERT INTO Clientes VALUES
(1, 'Ana Pérez', 'Santiago', 'ana@mail.com', '123456'),
(2, 'Luis Gómez', 'Valparaíso', 'luis@mail.com', '654321'),
(3, 'Carla Díaz', 'Santiago', 'carla@mail.com', '789123');

INSERT INTO Productos VALUES
(1, 'Notebook', 500000, 'Tecnología'),
(2, 'Mouse', 10000, 'Tecnología'),
(3, 'Escritorio', 80000, 'Muebles');

INSERT INTO Ventas VALUES
(1, 1, 1, '2026-02-01', 1),
(2, 1, 2, '2026-02-02', 2),
(3, 2, 3, '2026-02-03', 1),
(4, 3, 1, '2026-02-05', 1);

SELECT c.nombre AS cliente,
       p.nombre AS producto,
       v.fecha,
       v.cantidad
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto;

SELECT c.nombre,
       SUM(p.precio * v.cantidad) AS total_gastado
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto
GROUP BY c.nombre;

SELECT nombre
FROM Clientes
WHERE id_cliente IN (
    SELECT id_cliente
    FROM Ventas
    GROUP BY id_cliente
    HAVING COUNT(*) > 1
);

ALTER TABLE Productos ADD COLUMN stock INTEGER;

UPDATE Productos SET stock = 10 WHERE id_producto = 1;
UPDATE Productos SET stock = 25 WHERE id_producto = 2;
UPDATE Productos SET stock = 15 WHERE id_producto = 3;

UPDATE Productos SET stock = stock - 1 WHERE id_producto = 1;

DELETE FROM Productos WHERE id_producto = 3;
