# Semana 14 - Window Functions

## Objetivo

Aplicar funciones de ventana (Window Functions) para analizar información sin agrupar los registros.

## Temas trabajados

- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- OVER()
- PARTITION BY
- CTE con Window Functions
- Top-N por grupo

## Consultas realizadas

### Consulta 1
Se utilizó `ROW_NUMBER()` para asignar un número consecutivo a los pedidos de cada cliente y mostrar únicamente el primer registro.

### Consulta 2
Se comparó el comportamiento de `ROW_NUMBER()`, `RANK()` y `DENSE_RANK()` clasificando los pedidos según su costo dentro de cada tipo de evento.

### Consulta 3
Se implementó un CTE junto con `DENSE_RANK()` para obtener los dos pedidos de mayor costo por cada tipo de evento.

## Base de datos

`catering_db`

## Archivo

- `catering.sql`