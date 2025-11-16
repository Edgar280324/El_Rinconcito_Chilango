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

--- Creando un usuario llamado homesweethometreat


CREATE USER 'homesweethometreat'@'localhost' IDENTIFIED BY 'Edgar11092022';
GRANT ALL PRIVILEGES ON home_sweet_home_treat_bd.* TO 'homesweethometreat'@'localhost';
FLUSH PRIVILEGES;
ALTER USER 'homesweethometreat'@'localhost' 
IDENTIFIED WITH mysql_native_password BY 'Edgar11092022';
FLUSH PRIVILEGES;



