USE catering_db;

SHOW TABLES; -- Aqui validamos las tablas que llevamos en la misma base de tados hasta el momento--

DESCRIBE pedidos;  -- verificamos la tabla pedidos --


CREATE TABLE menus (
    id INT PRIMARY KEY AUTO_INCREMENT,
    
    nombre VARCHAR(100) NOT NULL UNIQUE,

    precio_persona DECIMAL(10,2)
        CHECK(precio_persona > 0),

    disponible BOOLEAN DEFAULT TRUE
);

ALTER TABLE pedidos
ADD COLUMN menu_id INT;

ALTER TABLE pedidos
ADD CONSTRAINT fk_menu
FOREIGN KEY (menu_id)
REFERENCES menus(id)
ON DELETE RESTRICT;


DESCRIBE menus;


INSERT INTO menus
(nombre, precio_persona, disponible)
VALUES
('Menu Premium', 85000, TRUE),
('Menu Ejecutivo', 60000, TRUE),
('Menu Empresarial', 70000, TRUE),
('Menu Infantil', 35000, TRUE),
('Menu Gourmet', 120000, TRUE);

SELECT * FROM menus;

UPDATE pedidos
SET menu_id = 1
WHERE id BETWEEN 1 AND 8;

UPDATE pedidos
SET menu_id = 2
WHERE id BETWEEN 9 AND 15;

UPDATE pedidos
SET menu_id = 3
WHERE id BETWEEN 16 AND 22;

UPDATE pedidos
SET menu_id = 4
WHERE id BETWEEN 23 AND 27;

UPDATE pedidos
SET menu_id = 5
WHERE id BETWEEN 28 AND 30;

SELECT
    id,
    cliente,
    menu_id
FROM pedidos;

SELECT
    COUNT(*) AS total_pedidos,
    SUM(costo_total) AS ingresos_totales,
    AVG(costo_total) AS promedio_pedido
FROM pedidos;

SELECT
    tipo_evento_id,
    COUNT(*) AS total_pedidos,
    AVG(costo_total) AS promedio
FROM pedidos
GROUP BY tipo_evento_id
ORDER BY total_pedidos DESC;

SELECT
    tipo_evento_id,
    COUNT(*) AS total
FROM pedidos
GROUP BY tipo_evento_id
HAVING COUNT(*) > 5;

SELECT
    cliente,
    COALESCE(
        telefono,
        'Sin teléfono registrado'
    ) AS telefono_contacto
FROM pedidos
WHERE telefono IS NULL;


SELECT
    cliente,
    costo_total
FROM pedidos
WHERE costo_total BETWEEN 2000000 AND 5000000
ORDER BY costo_total DESC;