-- ==========================================================
-- BOOTCAMP SQL - SEMANA 09
-- Tema: INNER JOIN y LEFT JOIN
-- Base de datos: catering_db
-- ==========================================================

USE catering_db;

-- ==========================================================
-- 1. Verificar la base de datos
-- ==========================================================

SHOW TABLES;

DESCRIBE pedidos;
DESCRIBE tipos_evento;
DESCRIBE menus;

-- ==========================================================
-- 2. Verificar los datos existentes
-- ==========================================================

SELECT * FROM pedidos;
SELECT * FROM tipos_evento;
SELECT * FROM menus;

-- ==========================================================
-- CONSULTA 1
-- INNER JOIN
-- Mostrar cada cliente con su tipo de evento
-- ==========================================================

SELECT
    p.cliente,
    t.nombre AS tipo_evento
FROM pedidos p
INNER JOIN tipos_evento t
    ON p.tipo_evento_id = t.id;

-- ==========================================================
-- CONSULTA 2
-- INNER JOIN con tres tablas
-- Cliente + Tipo de evento + Menú
-- ==========================================================

SELECT
    p.cliente,
    t.nombre AS tipo_evento,
    m.nombre AS menu
FROM pedidos p
INNER JOIN tipos_evento t
    ON p.tipo_evento_id = t.id
INNER JOIN menus m
    ON p.menu_id = m.id;

-- ==========================================================
-- CONSULTA 3
-- LEFT JOIN
-- Mostrar todos los pedidos aunque no tengan menú
-- ==========================================================

SELECT
    p.cliente,
    m.nombre AS menu
FROM pedidos p
LEFT JOIN menus m
    ON p.menu_id = m.id;

-- ==========================================================
-- CONSULTA 4
-- LEFT JOIN + IS NULL
-- Mostrar pedidos sin menú asignado
-- ==========================================================

SELECT
    p.cliente
FROM pedidos p
LEFT JOIN menus m
    ON p.menu_id = m.id
WHERE m.id IS NULL;

-- ==========================================================
-- CONSULTA 5
-- LEFT JOIN + COUNT
-- Cantidad de pedidos por menú
-- ==========================================================

SELECT
    m.nombre AS menu,
    COUNT(p.id) AS total_pedidos
FROM menus m
LEFT JOIN pedidos p
    ON p.menu_id = m.id
GROUP BY m.nombre
ORDER BY total_pedidos DESC;