# Semana 15 - Análisis Temporal con Window Functions y Vistas

## Objetivo

Aplicar funciones de ventana para comparar registros entre sí y crear una vista reutilizable para el análisis de pedidos del sistema de catering.

## Consultas desarrolladas

### Consulta 1
Se utilizó la función `LAG()` para obtener el costo del pedido anterior y calcular la diferencia entre pedidos consecutivos.

### Consulta 2
Se implementaron las funciones `FIRST_VALUE()` y `LAST_VALUE()` para identificar el pedido de mayor y menor costo dentro de cada tipo de evento.

### Consulta 3
Se creó la vista `v_analisis_pedidos`, la cual reúne el costo anterior, el costo máximo y el costo mínimo por tipo de evento, facilitando futuras consultas.

## Tecnologías utilizadas

- MariaDB 10.4
- MySQL Workbench
- SQL Window Functions
- CREATE VIEW

## Autor

Eduar Castillo Klinger
Bootcamp SQL - Semana 15