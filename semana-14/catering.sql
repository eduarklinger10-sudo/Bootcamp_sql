-- ===============================================
-- BOOTCAMP SQL - SEMANA 14
-- Tema: Window Functions
-- Base de datos: catering_db
-- ===============================================

USE catering_db;

-- ===============================================
-- Verificar las tablas de la base de datos
-- ===============================================

SHOW TABLES;

-- ===============================================
-- Mostrar la estructura de la tabla pedidos
-- ===============================================

DESCRIBE pedidos;

-- ===============================================
-- Mostrar todos los pedidos ordenados por
-- tipo de evento y costo
-- ===============================================

SELECT
    id,
    cliente,
    costo_total,
    tipo_evento_id
FROM pedidos
ORDER BY
    tipo_evento_id,
    costo_total DESC;


-- ===============================================
-- Contar la cantidad de pedidos por tipo de evento
-- ===============================================

SELECT
    tipo_evento_id,
    COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY tipo_evento_id;


-- ===============================================
-- CONSULTA 1
-- Eliminar registros duplicados utilizando
-- ROW_NUMBER()
-- ===============================================

WITH pedidos_unicos AS
(
    -- Asignar un número consecutivo
    -- a cada pedido del mismo cliente

    SELECT
        id,
        cliente,
        costo_total,
        tipo_evento_id,

        ROW_NUMBER() OVER
        (
            PARTITION BY cliente
            ORDER BY id
        ) AS fila

    FROM pedidos
)

-- Mostrar únicamente el primer pedido
-- registrado para cada cliente

SELECT
    id,
    cliente,
    costo_total,
    tipo_evento_id
FROM pedidos_unicos
WHERE fila = 1
ORDER BY cliente;


-- ===============================================
-- Verificar si existen costos repetidos
-- para demostrar empates en los rankings
-- ===============================================

SELECT
    costo_total,
    COUNT(*) AS cantidad
FROM pedidos
GROUP BY costo_total
HAVING COUNT(*) > 1;


-- ===============================================
-- CONSULTA 2
-- Comparar ROW_NUMBER(), RANK() y DENSE_RANK()
-- dentro de cada tipo de evento
-- ===============================================

SELECT
    cliente,
    tipo_evento_id,
    costo_total,

    ROW_NUMBER() OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
    ) AS fila,

    RANK() OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
    ) AS ranking,

    DENSE_RANK() OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
    ) AS ranking_denso

FROM pedidos

ORDER BY
    tipo_evento_id,
    costo_total DESC;


-- ===============================================
-- CONSULTA 3
-- Mostrar los dos pedidos con mayor costo
-- por cada tipo de evento
-- ===============================================

WITH ranking_pedidos AS
(
    -- Calcular el ranking de costos
    -- para cada tipo de evento

    SELECT
        id,
        cliente,
        tipo_evento_id,
        costo_total,

        DENSE_RANK() OVER
        (
            PARTITION BY tipo_evento_id
            ORDER BY costo_total DESC
        ) AS posicion

    FROM pedidos
)

-- Mostrar únicamente los dos primeros
-- lugares de cada tipo de evento

SELECT
    cliente,
    tipo_evento_id,
    costo_total,
    posicion
FROM ranking_pedidos
WHERE posicion <= 2
ORDER BY
    tipo_evento_id,
    posicion,
    costo_total DESC;