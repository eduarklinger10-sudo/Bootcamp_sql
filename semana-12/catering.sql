-- ==========================================================
-- BOOTCAMP SQL - SEMANA 12
-- Tema: CTE (WITH) y CASE WHEN
-- Base de datos: catering_db
-- ==========================================================

-- Seleccionar la base de datos
USE catering_db;

-- ==========================================================
-- Verificar las tablas existentes
-- ==========================================================

SHOW TABLES;

-- ==========================================================
-- Verificar la estructura de las tablas
-- ==========================================================

DESCRIBE pedidos;

DESCRIBE menus;

DESCRIBE tipos_evento;

-- ==========================================================
-- Consultar los datos almacenados
-- ==========================================================

SELECT *
FROM pedidos;

SELECT *
FROM menus;

SELECT *
FROM tipos_evento;

-- ==========================================================
-- CONSULTA 1
-- CTE simple + CASE WHEN
-- Clasificar cada menú según su precio y mostrar
-- cuántos pedidos tiene registrados.
-- ==========================================================

WITH menus_con_pedidos AS
(
    -- Crear un CTE que une los menús con los pedidos
    -- y cuenta cuántos pedidos tiene cada menú.

    SELECT

        m.id,
        m.nombre,
        m.precio_persona,

        COUNT(p.id) AS total_pedidos

    FROM menus m

    LEFT JOIN pedidos p
        ON p.menu_id = m.id

    GROUP BY
        m.id,
        m.nombre,
        m.precio_persona
)

SELECT

    nombre,
    precio_persona,
    total_pedidos,

    CASE

        WHEN precio_persona >= 80000 THEN 'Premium'

        WHEN precio_persona >= 50000 THEN 'Estándar'

        ELSE 'Económico'

    END AS categoria_precio

FROM menus_con_pedidos

ORDER BY precio_persona DESC;

-- ==========================================================
-- CONSULTA 2
-- Dos CTEs encadenados
-- Mostrar los tipos de evento con una cantidad de
-- pedidos superior al promedio general.
-- ==========================================================

WITH pedidos_por_tipo AS
(

    -- Primer CTE:
    -- Contar la cantidad de pedidos por tipo de evento.

    SELECT

        t.nombre AS tipo_evento,

        COUNT(p.id) AS total_pedidos

    FROM tipos_evento t

    LEFT JOIN pedidos p
        ON p.tipo_evento_id = t.id

    GROUP BY t.nombre

),

tipos_destacados AS
(

    -- Segundo CTE:
    -- Obtener únicamente los tipos de evento
    -- cuyo número de pedidos supera el promedio.

    SELECT

        tipo_evento

    FROM pedidos_por_tipo

    WHERE total_pedidos >
    (

        SELECT AVG(total_pedidos)

        FROM pedidos_por_tipo

    )

)

SELECT

    ppt.tipo_evento,

    ppt.total_pedidos

FROM pedidos_por_tipo ppt

WHERE ppt.tipo_evento IN
(

    SELECT tipo_evento

    FROM tipos_destacados

)

ORDER BY ppt.total_pedidos DESC;

-- ==========================================================
-- CONSULTA 3
-- CTE + CASE WHEN + COUNT condicional
-- Clasificar los menús por precio y contar cuántos
-- pedidos existen por categoría en cada tipo de evento.
-- ==========================================================

WITH menus_clasificados AS
(

    -- Este CTE une las tablas de pedidos,
    -- menús y tipos de evento.
    -- Además clasifica cada menú según su precio.

    SELECT

        t.nombre AS tipo_evento,

        m.nombre AS menu,

        m.precio_persona,

        CASE

            WHEN m.precio_persona >= 80000 THEN 'Premium'

            WHEN m.precio_persona >= 50000 THEN 'Estándar'

            ELSE 'Económico'

        END AS categoria_precio

    FROM pedidos p

    INNER JOIN menus m
        ON p.menu_id = m.id

    INNER JOIN tipos_evento t
        ON p.tipo_evento_id = t.id

)

SELECT

    tipo_evento,

    COUNT
    (
        CASE

            WHEN categoria_precio = 'Premium'

            THEN 1

        END
    ) AS premium,

    COUNT
    (
        CASE

            WHEN categoria_precio = 'Estándar'

            THEN 1

        END
    ) AS estandar,

    COUNT
    (
        CASE

            WHEN categoria_precio = 'Económico'

            THEN 1

        END
    ) AS economico

FROM menus_clasificados

GROUP BY tipo_evento

ORDER BY tipo_evento;

-- ==========================================================
-- FIN SEMANA 12
-- Temas aplicados:
-- ✔ CTE (WITH)
-- ✔ CTEs encadenados
-- ✔ CASE WHEN
-- ✔ COUNT() condicional
-- ✔ INNER JOIN
-- ✔ LEFT JOIN
-- ✔ GROUP BY
-- ✔ ORDER BY
-- ==========================================================