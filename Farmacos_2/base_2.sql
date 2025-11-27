-- ==========================================
-- CREACIÓN DE LA BASE DE DATOS
-- ==========================================
CREATE DATABASE farmacia;

-- Conexión a la base
\c farmacia;

-- ==========================================
-- TABLA: medicinas (ACTUALIZADA)
-- ==========================================
DROP TABLE IF EXISTS medicinas CASCADE;

CREATE TABLE medicinas (
    id_medicina SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    imagen VARCHAR(255) 
);

-- ==========================================
-- INSERTAR DATOS DE EJEMPLO (CON RUTAS DE IMAGEN)
-- MODIFICA LAS RUTAS A LAS QUE TÚ USES
-- ==========================================
INSERT INTO medicinas (nombre, descripcion, precio, stock, imagen)
VALUES 
('Paracetamol', 'Analgesico para dolor leve a moderado', 15.50, 50, 'C:/imagenes/paracetamol.png'),
('Ibuprofeno', 'Antiinflamatorio no esteroideo', 10.20, 30, 'C:/imagenes/ibuprofeno.jpg'),
('Amoxicilina', 'Antibiotico para infecciones bacterianas', 25.00, 20, 'C:/imagenes/amoxicilina.png'),
('Loratadina', 'Antihistaminico para alergias', 12.75, 40, 'C:/imagenes/loratadina.jpg'),
('Omeprazol', 'Medicamento para úlceras y reflujo', 18.00, 25, 'C:/imagenes/omeprazol.jpg');

-- ==========================================
-- TABLA: compras
-- ==========================================
DROP TABLE IF EXISTS compras;

CREATE TABLE compras (
    id_compra SERIAL PRIMARY KEY,
    id_medicina INT REFERENCES medicinas(id_medicina),
    cantidad INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- TABLA: ventas
-- ==========================================
DROP TABLE IF EXISTS ventas;

CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_medicina INT REFERENCES medicinas(id_medicina),
    cantidad INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- TABLA: inventario
-- ==========================================
DROP TABLE IF EXISTS inventario;

CREATE TABLE inventario (
    id_inventario SERIAL PRIMARY KEY,
    id_medicina INT REFERENCES medicinas(id_medicina),
    cantidad INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
