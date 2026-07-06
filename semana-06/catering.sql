CREATE DATABASE catering_db;

USE catering_db;

CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente VARCHAR(100) NOT NULL,
    tipo_evento VARCHAR(50) NOT NULL,
    cantidad_personas INT NOT NULL,
    costo_total DECIMAL(10,2) NOT NULL,
    fecha_evento DATE NOT NULL
);



INSERT INTO pedidos (cliente, tipo_evento, cantidad_personas, costo_total, fecha_evento)
VALUES
-- Predominancia de Bodas (15 registros)
('Sofía Alcázar', 'Boda', 150, 5200000, '2026-06-01'),
('Miguel Torres', 'Boda', 100, 3800000, '2026-06-05'),
('Elena Rivas', 'Boda', 200, 7500000, '2026-06-12'),
('Javier Ortiz', 'Boda', 80, 2900000, '2026-06-15'),
('Lucía Méndez', 'Boda', 130, 4100000, '2026-06-20'),
('Fernando Soler', 'Boda', 180, 6200000, '2026-06-25'),
('Adriana Luna', 'Boda', 110, 3500000, '2026-07-02'),
('Roberto Sanz', 'Boda', 250, 9000000, '2026-07-10'),
('Paola Duarte', 'Boda', 90, 3100000, '2026-07-15'),
('Gabriel Vega', 'Boda', 140, 4800000, '2026-07-22'),
('Victoria Paz', 'Boda', 160, 5500000, '2026-08-01'),
('Raúl Castro', 'Boda', 70, 2500000, '2026-08-05'),
('Mónica Reyes', 'Boda', 220, 8000000, '2026-08-12'),
('Isabel Ferro', 'Boda', 125, 4300000, '2026-08-20'),
('Oscar Wilde', 'Boda', 115, 3900000, '2026-08-28'),

-- Eventos Empresariales (9 registros)
('Tech Solutions', 'Empresarial', 50, 1500000, '2026-06-03'),
('Banco Central', 'Empresarial', 200, 5000000, '2026-06-18'),
('Logística S.A.', 'Empresarial', 40, 1200000, '2026-07-05'),
('Minera del Norte', 'Empresarial', 300, 8500000, '2026-07-20'),
('Publicidad X', 'Empresarial', 25, 800000, '2026-08-02'),
('Consultores Asociados', 'Empresarial', 60, 1800000, '2026-08-10'),
('Seguros Vida', 'Empresarial', 100, 3000000, '2026-08-15'),
('Ferretería Global', 'Empresarial', 35, 1100000, '2026-08-22'),
('Importaciones ABC', 'Empresarial', 80, 2400000, '2026-08-30'),

-- Cumpleaños (4 registros)
('Beatriz Soto', 'Cumpleaños', 30, 950000, '2026-06-10'),
('Camilo Daza', 'Cumpleaños', 20, 600000, '2026-07-08'),
('Diana Prince', 'Cumpleaños', 45, 1300000, '2026-08-04'),
('Esteban Quito', 'Cumpleaños', 15, 450000, '2026-08-25'),

-- Graduaciones (2 registros para acentuar la desigualdad)
('Colegio San José', 'Graduación', 100, 2500000, '2026-11-20'),
('Promo 2026 Uni', 'Graduación', 150, 3800000, '2026-12-15');


SELECT * FROM pedidos;


SELECT
    COUNT(*) AS total_pedidos,
    SUM(costo_total) AS ingresos_totales,
    AVG(costo_total) AS promedio_pedidos
FROM pedidos;


SELECT
    MIN(costo_total) AS pedido_mas_barato,
    MAX(costo_total) AS pedido_mas_costoso
FROM pedidos;


SELECT
    tipo_evento,
    COUNT(*) AS total_pedidos,
    AVG(costo_total) AS promedio_ingresos
FROM pedidos
GROUP BY tipo_evento
ORDER BY total_pedidos DESC;


SELECT
    tipo_evento,
    COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY tipo_evento
HAVING COUNT(*) > 5;




