# Semana 11 - Subqueries

## Objetivo

Aprender a utilizar subconsultas (Subqueries) para obtener información más específica y generar reportes utilizando consultas anidadas.

## Temas vistos

- Subquery en `WHERE`
- Subquery en `SELECT`
- `NOT EXISTS`
- Subquery en `FROM` (Tabla derivada)

## Consultas realizadas

### 1. Subquery en WHERE

Se mostraron los pedidos cuyo costo es mayor al promedio de su mismo tipo de evento.

### 2. Subquery en SELECT

Se mostró el costo de cada pedido junto con el promedio general de todos los pedidos registrados.

### 3. NOT EXISTS

Se identificaron los menús que no tienen ningún pedido asociado.

### 4. Tabla derivada (FROM)

Se creó una tabla temporal mediante una subconsulta para mostrar los tipos de evento con más de cinco pedidos.

## Conceptos aprendidos

- Una subquery es una consulta dentro de otra consulta.
- Las subqueries pueden utilizarse en `WHERE`, `SELECT` y `FROM`.
- `NOT EXISTS` permite encontrar registros sin relación con otra tabla.
- Una tabla derivada es una tabla temporal creada por una subconsulta que solo existe durante la ejecución de la consulta.