USE catering_db;

SHOW TABLES;

DESCRIBE pedidos;

SELECT
    id,
    cliente,
    costo_total
FROM pedidos
ORDER BY id;


-- ===============================================
-- CONSULTA 1
-- Comparar cada pedido con el anterior
-- utilizando LAG()
-- ===============================================

SELECT
    id,
    cliente,
    costo_total,

    -- Obtener el costo del pedido anterior
    IFNULL(
        LAG(costo_total) OVER
        (
            ORDER BY id
        ),
        0
    ) AS costo_anterior,

    -- Diferencia respecto al pedido anterior
    costo_total -
    IFNULL(
        LAG(costo_total) OVER
        (
            ORDER BY id
        ),
        0
    ) AS diferencia

FROM pedidos
ORDER BY id;



-- ===============================================
-- CONSULTA 2
-- Mostrar el pedido más costoso y
-- el más económico por tipo de evento
-- ===============================================

SELECT
    cliente,
    tipo_evento_id,
    costo_total,

    FIRST_VALUE(costo_total) OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS costo_maximo,

    LAST_VALUE(costo_total) OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS costo_minimo

FROM pedidos
ORDER BY tipo_evento_id, costo_total DESC;



-- ===============================================
-- CONSULTA 3
-- Crear una vista reutilizable para
-- analizar los pedidos
-- ===============================================

CREATE OR REPLACE VIEW v_analisis_pedidos AS

SELECT
    id,
    cliente,
    tipo_evento_id,
    costo_total,

    -- Pedido anterior
    IFNULL(
        LAG(costo_total) OVER
        (
            PARTITION BY tipo_evento_id
            ORDER BY id
        ),
        0
    ) AS costo_anterior,

    -- Pedido más costoso
    FIRST_VALUE(costo_total) OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS costo_maximo,

    -- Pedido más económico
    LAST_VALUE(costo_total) OVER
    (
        PARTITION BY tipo_evento_id
        ORDER BY costo_total DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS costo_minimo

FROM pedidos;



-- Consultar la vista

SELECT *
FROM v_analisis_pedidos
WHERE tipo_evento_id = 1;