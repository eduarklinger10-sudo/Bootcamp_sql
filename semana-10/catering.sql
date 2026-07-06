-- ===========================================================
-- BOOTCAMP SQL - SEMANA 10
-- Tema: SELF JOIN
-- Base de datos: catering_db
-- ===========================================================

USE catering_db;

-- ===========================================================
-- 1. Verificar las tablas existentes
-- ===========================================================

SHOW TABLES;

DESCRIBE menus;

-- ===========================================================
-- 2. Agregar una columna que permita relacionar un menú
-- consigo mismo (jerarquía padre -> hijo)
-- ===========================================================

ALTER TABLE menus
ADD COLUMN parent_menu_id INT NULL;

-- ===========================================================
-- 3. Crear la llave foránea auto-referenciada
-- (La tabla menus se relaciona consigo misma)
-- ===========================================================

ALTER TABLE menus
ADD CONSTRAINT fk_parent_menu
FOREIGN KEY (parent_menu_id)
REFERENCES menus(id)
ON DELETE RESTRICT;

-- ===========================================================
-- 4. Verificar que la nueva columna fue creada
-- ===========================================================

DESCRIBE menus;

-- ===========================================================
-- 5. Crear la jerarquía de los menús
-- ===========================================================

-- Menú Premium será un menú principal
UPDATE menus
SET parent_menu_id = NULL
WHERE id = 1;

-- Menú Ejecutivo será otro menú principal
UPDATE menus
SET parent_menu_id = NULL
WHERE id = 2;

-- Menú Empresarial depende del Menú Premium
UPDATE menus
SET parent_menu_id = 1
WHERE id = 3;

-- Menú Gourmet depende del Menú Premium
UPDATE menus
SET parent_menu_id = 1
WHERE id = 5;

-- Menú Infantil depende del Menú Ejecutivo
UPDATE menus
SET parent_menu_id = 2
WHERE id = 4;

-- ===========================================================
-- 6. Verificar la jerarquía creada
-- ===========================================================

SELECT *
FROM menus;

-- ===========================================================
-- CONSULTA 1
-- SELF JOIN (INNER JOIN)
-- Mostrar cada menú hijo junto con su menú padre.
-- Solo aparecen los menús que tienen un padre asignado.
-- ===========================================================

SELECT
    hijo.nombre AS menu_hijo,
    padre.nombre AS menu_padre
FROM menus hijo
INNER JOIN menus padre
    ON hijo.parent_menu_id = padre.id;

-- ===========================================================
-- CONSULTA 2
-- SELF JOIN (LEFT JOIN)
-- Mostrar todos los menús.
-- Si un menú no tiene padre se mostrará como
-- "Menú Principal".
-- ===========================================================

SELECT
    hijo.nombre AS menu,
    COALESCE(
        padre.nombre,
        'Menú Principal'
    ) AS menu_padre
FROM menus hijo
LEFT JOIN menus padre
    ON hijo.parent_menu_id = padre.id
ORDER BY menu_padre, menu;

-- ===========================================================
-- CONSULTA 3
-- Contar cuántos menús hijos tiene cada menú padre.
-- Solo se muestran los menús que tienen al menos un hijo.
-- ===========================================================

SELECT
    padre.nombre AS menu_padre,
    COUNT(hijo.id) AS total_hijos
FROM menus padre
LEFT JOIN menus hijo
    ON hijo.parent_menu_id = padre.id
GROUP BY padre.id, padre.nombre
HAVING COUNT(hijo.id) > 0
ORDER BY total_hijos DESC;

-- ===========================================================
-- CONSULTA 4
-- SELF JOIN de dos niveles
-- Mostrar el menú, su padre y su abuelo.
-- En este ejemplo el abuelo aparecerá NULL porque
-- solo existen dos niveles de jerarquía.
-- ===========================================================

SELECT
    hijo.nombre AS menu,
    padre.nombre AS menu_padre,
    abuelo.nombre AS menu_abuelo
FROM menus hijo
LEFT JOIN menus padre
    ON hijo.parent_menu_id = padre.id
LEFT JOIN menus abuelo
    ON padre.parent_menu_id = abuelo.id
ORDER BY menu_abuelo, menu_padre, menu;
























