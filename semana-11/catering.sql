-- ==========================================================
-- BOOTCAMP SQL - SEMANA 11
-- Tema: Subqueries (Subconsultas)
-- Base de datos: catering_db
-- ==========================================================

USE catering_db;

-- Verificar las tablas existentes
SHOW TABLES;

-- Revisar la estructura de las tablas
DESCRIBE pedidos;
DESCRIBE menus;
DESCRIBE tipos_evento;

-- Visualizar la información almacenada
SELECT * FROM pedidos;
SELECT * FROM menus;
SELECT * FROM tipos_evento;

-- ==========================================================
-- CONSULTA 1
-- Subquery en WHERE
-- Mostrar los pedidos cuyo costo supera el promedio
-- de su mismo tipo de evento.
-- ==========================================================

SELECT
    cliente,
    costo_total,
    tipo_evento_id
FROM pedidos p
WHERE costo_total >
(
    SELECT AVG(p2.costo_total)
    FROM pedidos p2
    WHERE p2.tipo_evento_id = p.tipo_evento_id
)
ORDER BY tipo_evento_id,
         costo_total DESC;

-- ==========================================================
-- CONSULTA 2
-- Subquery en SELECT
-- Mostrar cada pedido junto al promedio general
-- de todos los pedidos registrados.
-- ==========================================================

SELECT
    cliente,
    costo_total,
    (
        SELECT ROUND(AVG(costo_total), 2)
        FROM pedidos
    ) AS promedio_general
FROM pedidos
ORDER BY costo_total DESC;

-- ==========================================================
-- CONSULTA 3
-- NOT EXISTS
-- Mostrar los menús que actualmente no están
-- asociados a ningún pedido.
-- ==========================================================

SELECT
    m.nombre AS menu_sin_pedidos
FROM menus m
WHERE NOT EXISTS
(
    SELECT 1
    FROM pedidos p
    WHERE p.menu_id = m.id
);

-- Agregar un menú nuevo para comprobar el funcionamiento
-- de la consulta anterior.
INSERT INTO menus
(nombre, precio_persona, disponible)
VALUES
('Menu Vegetariano', 65000, TRUE);

-- Ejecutar nuevamente la consulta anterior para verificar
-- que el nuevo menú aparece como "sin pedidos".

-- ==========================================================
-- CONSULTA 4
-- Subquery en FROM (Tabla derivada)
-- Mostrar los tipos de evento que tienen
-- más de cinco pedidos registrados.
-- ==========================================================

SELECT
    resumen.tipo_evento,
    resumen.total_pedidos
FROM
(
    SELECT
        t.nombre AS tipo_evento,
        COUNT(p.id) AS total_pedidos
    FROM tipos_evento t
    LEFT JOIN pedidos p
        ON p.tipo_evento_id = t.id
    GROUP BY t.nombre
) AS resumen
WHERE resumen.total_pedidos > 5
ORDER BY resumen.total_pedidos DESC;