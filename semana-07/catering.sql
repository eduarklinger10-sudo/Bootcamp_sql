CREATE DATABASE catering_db;

USE catering_db;


CREATE TABLE tipos_evento (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,

    codigo_reserva VARCHAR(20) NOT NULL UNIQUE,

    cliente VARCHAR(100) NOT NULL,

    telefono VARCHAR(20),

    cantidad_personas INT NOT NULL
        CHECK (cantidad_personas > 0),

    costo_total DECIMAL(10,2) NOT NULL
        CHECK (costo_total > 0),

    estado VARCHAR(20) DEFAULT 'Pendiente',

    tipo_evento_id INT NOT NULL,

    FOREIGN KEY (tipo_evento_id)
        REFERENCES tipos_evento(id)
        ON DELETE RESTRICT
);

SHOW TABLES;

INSERT INTO tipos_evento (nombre)
VALUES
('Boda'),
('Empresarial'),
('Cumpleaños'),
('Graduación');


INSERT INTO pedidos
(codigo_reserva, cliente, telefono, cantidad_personas, costo_total, estado, tipo_evento_id)
VALUES

('RES001','Carlos Ruiz',NULL,120,4500000,'Confirmado',1),
('RES002','Laura Gómez','3004567890',50,1800000,'Pendiente',2),
('RES003','Ana Torres',NULL,30,950000,'Confirmado',3),
('RES004','Miguel Díaz','3011234567',150,5500000,'Confirmado',1),
('RES005','Sandra Pérez','3029876543',80,2500000,'Pendiente',2),
('RES006','Juan Herrera',NULL,40,1200000,'Pendiente',3),
('RES007','Camila Rojas','3155555555',200,7800000,'Confirmado',1),
('RES008','Andrés López','3162222222',90,3100000,'Confirmado',1),
('RES009','Diana Morales',NULL,35,800000,'Pendiente',3),
('RES010','Pedro Castillo','3184444444',60,1900000,'Confirmado',2),

('RES011','Natalia Gómez','3201111111',140,5000000,'Confirmado',1),
('RES012','Julio Martínez','3213333333',75,2200000,'Pendiente',2),
('RES013','María Salazar',NULL,25,650000,'Confirmado',3),
('RES014','Felipe Castro','3225555555',180,6700000,'Confirmado',1),
('RES015','Andrea Vargas','3236666666',100,3200000,'Pendiente',2),
('RES016','Sebastián Mora',NULL,45,950000,'Pendiente',3),
('RES017','Valentina Cruz','3247777777',210,8500000,'Confirmado',1),
('RES018','Ricardo León','3258888888',110,3900000,'Confirmado',2),
('RES019','Paula Herrera',NULL,20,500000,'Pendiente',3),
('RES020','Diego Ríos','3269999999',130,4600000,'Confirmado',1),

('RES021','Gabriela Ruiz','3271111111',55,1600000,'Pendiente',2),
('RES022','Esteban Torres',NULL,35,850000,'Confirmado',3),
('RES023','Sofía Mendoza','3282222222',170,6100000,'Confirmado',1),
('RES024','Fernando Lara','3293333333',95,2800000,'Pendiente',2),
('RES025','Laura Sánchez',NULL,28,700000,'Confirmado',3),
('RES026','Daniel Gómez','3104444444',190,7200000,'Confirmado',1),
('RES027','Paola Rojas','3115555555',65,2100000,'Pendiente',2),
('RES028','Jorge Méndez',NULL,50,1300000,'Confirmado',3),
('RES029','Viviana Castro','3126666666',220,9000000,'Confirmado',1),
('RES030','Oscar Duarte','3137777777',85,2700000,'Pendiente',4);

-- ============================================
-- CONSULTA IS NULL
-- ============================================

SELECT
    cliente,
    telefono
FROM pedidos
WHERE telefono IS NULL;

-- ============================================
-- CONSULTA IS NOT NULL
-- ============================================

SELECT
    cliente,
    telefono
FROM pedidos
WHERE telefono IS NOT NULL;

-- ============================================
-- CONSULTA COALESCE
-- ============================================

SELECT
    cliente,
    COALESCE(telefono, 'Sin teléfono registrado') AS telefono_contacto
FROM pedidos;

-- ============================================
-- PRUEBA DE CHECK
-- DEBE GENERAR ERROR
-- ============================================

INSERT INTO pedidos
(codigo_reserva, cliente, cantidad_personas, costo_total, tipo_evento_id)
VALUES
('RES999', 'Error Check', -5, 500000, 1);

-- ============================================
-- PRUEBA DE UNIQUE
-- DEBE GENERAR ERROR
-- ============================================

INSERT INTO pedidos
(codigo_reserva, cliente, cantidad_personas, costo_total, tipo_evento_id)
VALUES
('RES001', 'Registro Duplicado', 50, 800000, 1);