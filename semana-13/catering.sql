-- ===============================================
-- BOOTCAMP SQL - SEMANA 13
-- Tema: CTE Recursivas (WITH RECURSIVE)
-- Base de datos: catering_db
-- ===============================================

USE catering_db;

SHOW TABLES;

DESCRIBE menus;

SELECT *
FROM menus;

-- ===============================================
-- CONSULTA 1
-- Recorrer toda la jerarquía de menús utilizando
-- una CTE recursiva para mostrar el nivel y la ruta
-- completa de cada menú.
-- ===============================================

WITH RECURSIVE arbol AS
(
    -- Caso base:
    -- Obtener los menús principales (no tienen padre)

    SELECT
        id,
        nombre,
        parent_menu_id,
        1 AS nivel,
        nombre AS ruta
    FROM menus
    WHERE parent_menu_id IS NULL

    UNION ALL

    -- Caso recursivo:
    -- Buscar los hijos del menú encontrado anteriormente

    SELECT
        m.id,
        m.nombre,
        m.parent_menu_id,
        a.nivel + 1,
        CONCAT(a.ruta,' > ',m.nombre)
    FROM menus m
    INNER JOIN arbol a
        ON m.parent_menu_id = a.id
)

SELECT
    nivel,
    nombre,
    ruta
FROM arbol
ORDER BY ruta;

-- ===============================================
-- CONSULTA 2
-- Mostrar únicamente los menús del nivel 2
-- (Menús hijos)
-- ===============================================

WITH RECURSIVE jerarquia_menus AS
(
    -- Caso base: menús principales
    SELECT
        id,
        nombre,
        parent_menu_id,
        1 AS nivel,
        nombre AS ruta
    FROM menus
    WHERE parent_menu_id IS NULL

    UNION ALL

    -- Caso recursivo: menús hijos
    SELECT
        m.id,
        m.nombre,
        m.parent_menu_id,
        jm.nivel + 1,
        CONCAT(jm.ruta, ' > ', m.nombre)
    FROM menus m
    INNER JOIN jerarquia_menus jm
        ON m.parent_menu_id = jm.id
)

SELECT
    nombre AS menu,
    nivel,
    ruta
FROM jerarquia_menus
WHERE nivel = 2
ORDER BY ruta;


-- ===============================================
-- CONSULTA 3
-- Mostrar los menús que no tienen submenús
-- (Nodos hoja del árbol)
-- ===============================================

SELECT
    m.id,
    m.nombre AS menu
FROM menus m
WHERE NOT EXISTS
(
    SELECT 1
    FROM menus hijo
    WHERE hijo.parent_menu_id = m.id
)
ORDER BY m.nombre;