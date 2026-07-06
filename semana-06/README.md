# Semana 06 - Funciones de Agregación

## Dominio

Servicio de Catering

## Objetivo

Generar reportes de resumen a partir de los pedidos registrados en la base de datos utilizando funciones de agregación, agrupamiento de datos y filtros sobre grupos.

## Estructura utilizada

Se creó la tabla `pedidos` para almacenar información relacionada con los servicios de catering contratados por diferentes clientes.

Campos principales:

* id
* cliente
* tipo_evento
* cantidad_personas
* costo_total
* fecha_evento

Se registraron más de 30 pedidos distribuidos entre diferentes tipos de eventos:

* Bodas
* Eventos empresariales
* Cumpleaños
* Graduaciones

La distribución de datos fue desigual para permitir el análisis mediante GROUP BY y HAVING.

## Conceptos aplicados

### COUNT()

Se utilizó para contar el número total de pedidos registrados.

Ejemplo:

* Total de pedidos almacenados en la tabla.

### SUM()

Se utilizó para calcular los ingresos totales generados por los servicios de catering.

Ejemplo:

* Suma de todos los valores de la columna costo_total.

### AVG()

Se utilizó para calcular el valor promedio de los pedidos.

Ejemplo:

* Promedio de ingresos por pedido.

### MIN() y MAX()

Se utilizaron para identificar:

* El pedido con menor valor.
* El pedido con mayor valor.

### GROUP BY

Se utilizó para agrupar los pedidos según el tipo de evento.

Esto permitió obtener estadísticas individuales para cada categoría.

Ejemplo:

* Cantidad de pedidos por tipo de evento.
* Promedio de ingresos por tipo de evento.

### HAVING

Se utilizó para filtrar grupos después del agrupamiento.

Ejemplo:

* Mostrar únicamente los tipos de evento con más de cinco pedidos registrados.

## Resultados obtenidos

Mediante las funciones de agregación fue posible:

* Conocer el total de pedidos realizados.
* Calcular los ingresos totales generados.
* Obtener el promedio de ingresos por pedido.
* Identificar los pedidos más costosos y más económicos.
* Comparar el comportamiento de los distintos tipos de eventos.
* Filtrar categorías con suficiente volumen de registros para análisis.

## Conclusión

Las funciones de agregación permiten transformar grandes cantidades de datos en información útil para la toma de decisiones. El uso de COUNT, SUM, AVG, MIN, MAX, GROUP BY y HAVING facilitó la generación de reportes de negocio sobre los servicios de catering, permitiendo identificar tendencias, ingresos y distribución de eventos de manera eficiente.
