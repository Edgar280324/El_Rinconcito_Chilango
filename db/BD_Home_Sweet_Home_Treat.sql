CREATE DATABASE HOME_SWEET_HOME_TREAT_BD;
USE HOME_SWEET_HOME_TREAT_BD;

-- Tabla Cliente
CREATE TABLE Cliente (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

-- Tabla Proveedor 
CREATE TABLE Proveedor (
    proveedor_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20)
);

-- Tabla Compras (1:N con Proveedor) 
CREATE TABLE Compras (
    compra_id INT AUTO_INCREMENT PRIMARY KEY,
    proveedor_id INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10,2),
    FOREIGN KEY (proveedor_id) REFERENCES Proveedor(proveedor_id)
);

-- Tabla Ingredientes (1:N con Proveedor)
CREATE TABLE Ingredientes (
    ingrediente_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    unidad_medida VARCHAR(50),
    proveedor_id INT NOT NULL,
    FOREIGN KEY (proveedor_id) REFERENCES Proveedor(proveedor_id)
);

-- Tabla Detalle_Compra (N:M entre Compras e Ingredientes)
CREATE TABLE Detalle_Compra (
    detalle_compra_id INT AUTO_INCREMENT PRIMARY KEY,
    compra_id INT NOT NULL,
    ingrediente_id INT NOT NULL,
    cantidad DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (compra_id) REFERENCES Compras(compra_id),
    FOREIGN KEY (ingrediente_id) REFERENCES Ingredientes(ingrediente_id)
);

-- Tabla Tipo_Postre
CREATE TABLE Tipo_Postre (
    tipo_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(50) NOT NULL
);

-- Tabla Postres
CREATE TABLE Postres (
    postre_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_postre VARCHAR(100) NOT NULL,
    tipo_id INT NOT NULL,
    FOREIGN KEY (tipo_id) REFERENCES Tipo_Postre(tipo_id)
);

-- 🔹 Nueva tabla Postre_Precio
-- Cada postre tiene un precio asociado dependiendo de su tipo
CREATE TABLE Postre_Precio (
    precio_id INT AUTO_INCREMENT PRIMARY KEY,
    postre_id INT NOT NULL,
    tipo_id INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (postre_id) REFERENCES Postres(postre_id),
    FOREIGN KEY (tipo_id) REFERENCES Tipo_Postre(tipo_id)
);

-- Tabla Ventas (1:N con Cliente)
CREATE TABLE Ventas (
    venta_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES Cliente(cliente_id)
);

-- Tabla Personalizacion (1:1 con Ventas)
CREATE TABLE Personalizacion (
    personalizacion_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT UNIQUE NOT NULL,
    mensaje TEXT,
    color_decorativo VARCHAR(50),
    FOREIGN KEY (venta_id) REFERENCES Ventas(venta_id)
);

-- 🔹 Modificación: Tabla Detalle_Venta (ya no incluye tamaño_id)
CREATE TABLE Detalle_Venta (
    detalle_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    postre_id INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    cantidad INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (venta_id) REFERENCES Ventas(venta_id),
    FOREIGN KEY (postre_id) REFERENCES Postres(postre_id)
);

-- Tipos de postres
INSERT INTO Tipo_Postre (nombre_tipo) VALUES
('Pastel'),
('Tarta'),
('Cupcake');

-- Postres
INSERT INTO Postres (nombre_postre, tipo_id) VALUES
('Tres Leches', 1),
('Tiramisú', 1),
('Pastel de Zanahoria', 1),
('Cheesecake', 1),
('Sacher', 2),
('Tatin', 2),
('Selva Negra', 2),
('Magdalena', 3),
('Loca de Vainilla', 3),
('Arcoiris de Betún', 3);

-- 🔹 Nueva tabla Postre_Precio
-- Precios promedio representativos por tipo de postre (sin tamaños)
INSERT INTO Postre_Precio (postre_id, tipo_id, precio) VALUES
-- Pasteles
(1, 1, 420.00), -- Tres Leches
(2, 1, 410.00), -- Tiramisú
(3, 1, 400.00), -- Zanahoria
(4, 1, 430.00), -- Cheesecake
-- Tartas
(5, 2, 440.00), -- Sacher
(6, 2, 420.00), -- Tatin
(7, 2, 410.00), -- Selva Negra
-- Cupcakes
(8, 3, 350.00), -- Magdalena
(9, 3, 360.00), -- Loca de Vainilla
(10, 3, 370.00); -- Arcoiris de Betún

-- Proveedores
INSERT INTO Proveedor (nombre, contacto, telefono) VALUES
('La Castellana', 'Ventas Harinas', '555-1234'),
('Puratos de México', 'Atención Clientes', '555-5678'),
('Dawn Foods México', 'Sergio López', '555-9012'),
('Distribuidora Herdez', 'Contacto Comercial', '555-3456'),
('La Anita Especias', 'Depto Ventas', '555-7890');

-- Ingredientes
INSERT INTO Ingredientes (nombre, unidad_medida, proveedor_id) VALUES
('Harina de Trigo', 'kg', 1),
('Azúcar Refinada', 'kg', 1),
('Chocolate en Polvo', 'kg', 2),
('Mantequilla', 'kg', 3),
('Queso Crema', 'kg', 3),
('Leche Entera', 'L', 4),
('Huevos', 'docena', 4),
('Esencia de Vainilla', 'ml', 5),
('Canela Molida', 'g', 5);

-- Compras
INSERT INTO Compras (proveedor_id, fecha, total) VALUES
(1, '2025-09-01', 2500.00),
(2, '2025-09-05', 1800.00),
(3, '2025-09-07', 2200.00),
(4, '2025-09-09', 3000.00),
(5, '2025-09-11', 1500.00);

-- Detalle de compras
INSERT INTO Detalle_Compra (compra_id, ingrediente_id, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 50, 20.00, 1000.00), -- Harina
(1, 2, 30, 15.00, 450.00), -- Azúcar
(2, 3, 20, 40.00, 800.00), -- Chocolate
(3, 4, 25, 60.00, 1500.00), -- Mantequilla
(3, 5, 10, 70.00, 700.00), -- Queso crema
(4, 6, 100, 10.00, 1000.00), -- Leche
(4, 7, 20, 50.00, 1000.00), -- Huevos
(5, 8, 500, 2.00, 1000.00), -- Vainilla
(5, 9, 200, 2.50, 500.00); -- Canela

-- Clientes
INSERT INTO Cliente (nombre, correo, telefono) VALUES
('Juan Pérez', 'juanperez@gmail.com', '5512345678'),
('Ana Torres', 'ana.torres@hotmail.com', '5523456789'),
('Carlos López', 'carlos.lopez@yahoo.com', '5534567890');

-- Ventas
INSERT INTO Ventas (cliente_id, fecha, total) VALUES
(1, '2025-09-15', 1040.00),
(2, '2025-09-16', 510.00);

-- Personalizaciones
INSERT INTO Personalizacion (venta_id, mensaje, color_decorativo) VALUES
(1, 'Feliz Cumpleaños Juan', 'Azul'),
(2, 'Te amo Ana', 'Rosa');

-- 🔹 Detalles de ventas (sin tamaño)
INSERT INTO Detalle_Venta (venta_id, postre_id, precio_unitario, cantidad, subtotal) VALUES
-- Venta 1: Juan compra un Tres Leches (Pastel) y 2 Cupcakes Arcoiris
(1, 1, 420.00, 1, 420.00),
(1, 10, 370.00, 2, 740.00),
-- Venta 2: Ana compra una Tarta Selva Negra
(2, 7, 410.00, 1, 410.00);

