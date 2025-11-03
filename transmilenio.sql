-- CREAR BASE DE DATOS
CREATE DATABASE sistema_transporte_publico;
USE sistema_transporte_publico;

-- CREAR TABLA USUARIOS
CREATE TABLE usuarios (
    idusuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

-- CREAR TABLA TARJETAS (RELACIONADA CON USUARIOS)
CREATE TABLE tarjetas (
    idtarjeta INT AUTO_INCREMENT PRIMARY KEY,
    idusuario INT NOT NULL,
    saldo DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (idusuario) REFERENCES usuarios(idusuario)
);

-- CREAR TABLA RUTAS
CREATE TABLE rutas (
    idruta INT AUTO_INCREMENT PRIMARY KEY,
    nombre_ruta VARCHAR(100),
    descripcion TEXT
);

-- CREAR TABLA ESTACIONES
CREATE TABLE estaciones (
    idestacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    ubicacion VARCHAR(100)
);

-- CREAR TABLA BUSES (RELACIONADA CON RUTAS)
CREATE TABLE buses (
    idbus INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(20),
    idruta INT,
    capacidad INT,
    FOREIGN KEY (idruta) REFERENCES rutas(idruta)
);

-- CREAR TABLA VIAJES (RELACIONADA CON BUSES)
CREATE TABLE viajes (
    idviaje INT AUTO_INCREMENT PRIMARY KEY,
    idbus INT,
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME,
    FOREIGN KEY (idbus) REFERENCES buses(idbus)
);

-- CREAR TABLA TRANSACCIONES (RELACIONADA CON TARJETAS)
CREATE TABLE transacciones (
    idtransaccion INT AUTO_INCREMENT PRIMARY KEY,
    idtarjeta INT,
    tipo ENUM('recarga', 'pago'),
    monto DECIMAL(10,2),
    fecha DATETIME,
    FOREIGN KEY (idtarjeta) REFERENCES tarjetas(idtarjeta)
);




-- INSERTAR DATOS EN USUARIOS
INSERT INTO usuarios (nombre) VALUES
('Juan Pérez'),
('María López'),
('Carlos Ruiz'),
('Ana Torres'),
('Luis Gómez');

-- INSERTAR TARJETAS RELACIONADAS CON USUARIOS
INSERT INTO tarjetas (idusuario, saldo) VALUES
(1, 45000.00),
(2, 12000.00),
(3, 7800.00),
(4, 32000.00),
(5, 5000.00);

-- INSERTAR RUTAS
INSERT INTO rutas (nombre_ruta, descripcion) VALUES
('Ruta A - Norte a Centro', 'Conecta el Portal Norte con el centro de la ciudad'),
('Ruta B - Sur a Norte', 'Viaje desde Portal Sur hasta Portal Norte'),
('Ruta C - Occidente a Centro', 'Ruta que pasa por las principales avenidas del occidente');

-- INSERTAR ESTACIONES
INSERT INTO estaciones (nombre, ubicacion) VALUES
('Portal Norte', 'Autopista Norte con calle 170'),
('Calle 100', 'Autopista Norte con calle 100'),
('Av. Jiménez', 'Centro histórico'),
('Portal Sur', 'Autopista Sur'),
('Calle 26', 'Centro administrativo');

-- INSERTAR BUSES (RELACIONADOS CON RUTAS)
INSERT INTO buses (placa, idruta, capacidad) VALUES
('ABC123', 1, 80),
('XYZ987', 2, 90),
('LMN456', 3, 75);

-- INSERTAR VIAJES (RELACIONADOS CON BUSES)
INSERT INTO viajes (idbus, fecha, hora_inicio, hora_fin) VALUES
(1, '2025-10-29', '06:00:00', '07:00:00'),
(2, '2025-10-29', '07:30:00', '08:15:00'),
(3, '2025-10-29', '09:00:00', '09:45:00');

-- INSERTAR TRANSACCIONES (RELACIONADAS CON TARJETAS)
INSERT INTO transacciones (idtarjeta, tipo, monto, fecha) VALUES
(1, 'recarga', 10000.00, NOW()),
(2, 'pago', 800.00, NOW()),
(3, 'recarga', 5000.00, NOW()),
(4, 'pago', 2600.00, NOW()),
(5, 'recarga', 10000.00, NOW());

-- NUEVA RELACIÓN ENTRE USUARIOS Y TARJETAS
START TRANSACTION;

-- INSERTAR NUEVO USUARIO
INSERT INTO usuarios (nombre) VALUES ('Camila Herrera');
SET @idusuario = LAST_INSERT_ID();

-- INSERTAR TARJETA RELACIONADA CON EL NUEVO USUARIO
INSERT INTO tarjetas (idusuario, saldo) VALUES (@idusuario, 20000.00);

COMMIT;