# Semana 07 - NULL y Constraints

## Dominio

Servicio de Catering

## Objetivo

Aplicar restricciones de integridad y manejo de valores NULL para garantizar la calidad y consistencia de los datos almacenados en la base de datos.

## Conceptos aplicados

### NOT NULL

Se utilizó para asegurar que campos obligatorios como cliente, código de reserva, cantidad de personas y costo total siempre tengan un valor.

### UNIQUE

Se aplicó sobre la columna codigo_reserva para evitar registros duplicados.

### CHECK

Se implementaron validaciones para garantizar que:

* cantidad_personas sea mayor que 0.
* costo_total sea mayor que 0.

### DEFAULT

La columna estado recibe automáticamente el valor 'Pendiente' cuando no se especifica uno.

### FOREIGN KEY

Se estableció una relación entre la tabla pedidos y la tabla tipos_evento para mantener la integridad referencial.

### NULL

Se permitieron valores NULL en la columna telefono para representar información de contacto desconocida.

### IS NULL

Se realizó una consulta para identificar clientes sin teléfono registrado.

### COALESCE

Se utilizó para reemplazar valores NULL por el texto "Sin teléfono registrado" durante las consultas.

## Resultados

Se verificó el correcto funcionamiento de los constraints mediante pruebas de inserción:

* Inserción con cantidad_personas negativa → rechazada por CHECK.
* Inserción con codigo_reserva duplicado → rechazada por UNIQUE.

Estas pruebas demostraron que las reglas de negocio fueron implementadas correctamente.
