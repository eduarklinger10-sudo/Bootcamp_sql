# Semana 9 - JOINs (INNER JOIN y LEFT JOIN)

## Objetivo
Aprender a relacionar información de varias tablas mediante JOINs para generar consultas más completas y útiles.

## Base de datos utilizada
`catering_db`

## Tablas utilizadas
- `pedidos`
- `tipos_evento`
- `menus`

## Temas aprendidos

### INNER JOIN
Permite mostrar únicamente los registros que tienen relación en ambas tablas.

Ejemplo:
- Pedido + Tipo de evento.
- Pedido + Tipo de evento + Menú.

---

### LEFT JOIN
Muestra todos los registros de la tabla izquierda, aunque no exista información relacionada en la tabla derecha.

Ejemplo:
- Mostrar todos los pedidos con su menú.
- Identificar pedidos que no tienen un menú asignado.

---

### Funciones de agregación con JOIN

Uso de:

- `COUNT()`
- `GROUP BY`
- `ORDER BY`

Para obtener reportes como la cantidad de pedidos por cada menú.

## Consultas realizadas

- INNER JOIN entre `pedidos` y `tipos_evento`.
- INNER JOIN entre `pedidos`, `tipos_evento` y `menus`.
- LEFT JOIN para visualizar todos los pedidos y su menú.
- LEFT JOIN con `IS NULL` para detectar pedidos sin menú.
- Reporte de cantidad de pedidos por menú utilizando `COUNT()`.

## Conceptos clave

- `INNER JOIN` → Solo muestra registros relacionados.
- `LEFT JOIN` → Conserva todos los registros de la tabla izquierda.
- `ON` → Define la relación entre tablas.
- `AS` → Crea alias para mejorar la lectura.
- `GROUP BY` → Agrupa registros.
- `COUNT()` → Cuenta registros.
- `ORDER BY` → Ordena el resultado.

## Resultado

Al finalizar esta semana se logró relacionar correctamente las tablas del proyecto (`pedidos`, `tipos_evento` y `menus`), generando consultas más completas y reportes útiles para el sistema de catering.