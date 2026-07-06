# Semana 12 - CTE (WITH) y CASE WHEN

## Objetivo

Aplicar el uso de **CTE (Common Table Expressions)** y **CASE WHEN** para organizar consultas complejas, clasificar información y generar reportes analíticos sobre la base de datos del proyecto **Catering**.

---

## Temas trabajados

- CTE (WITH)
- CTEs encadenados
- CASE WHEN
- COUNT() condicional
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY

---

## Consultas desarrolladas

### Consulta 1
Se creó un CTE para obtener la cantidad de pedidos por menú y posteriormente clasificar cada menú según su precio utilizando **CASE WHEN**.

### Consulta 2
Se implementaron dos CTEs encadenados para calcular la cantidad de pedidos por tipo de evento y mostrar únicamente aquellos cuya cantidad supera el promedio general.

### Consulta 3
Se utilizó un CTE junto con **CASE WHEN** y **COUNT()** condicional para clasificar los menús en categorías de precio (Premium, Estándar y Económico) y contar cuántos existen por tipo de evento.

---

## Conceptos aprendidos

- Crear tablas temporales mediante `WITH`.
- Encadenar múltiples CTEs.
- Clasificar datos utilizando `CASE WHEN`.
- Realizar conteos condicionales con `COUNT(CASE WHEN ...)`.
- Mejorar la organización y legibilidad de consultas SQL complejas.

---

## Archivos

- `semana12.sql` → Desarrollo completo de las consultas de la Semana 12.
- `README.md` → Resumen de los conceptos y actividades realizadas.

---

## Base de datos

`catering_db`