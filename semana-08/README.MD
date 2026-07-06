# Semana 08 - Proyecto Integrador (Etapa 0)

## Descripción

En esta semana se desarrolló el proyecto integrador de la Etapa 0 del Bootcamp de Bases de Datos utilizando el dominio de una empresa de catering para eventos.

El objetivo fue consolidar los conocimientos adquiridos en las semanas anteriores sobre:

* Creación de bases de datos.
* Diseño de tablas.
* Relaciones entre tablas mediante claves foráneas.
* Restricciones de integridad (constraints).
* Inserción y actualización de datos.
* Consultas de análisis y generación de reportes.

---

## Base de datos utilizada

**catering_db**

La base de datos representa una empresa que organiza eventos y administra pedidos realizados por sus clientes.

---

## Tablas implementadas

### tipos_evento

Almacena las categorías de eventos atendidos por la empresa.

Campos principales:

* id
* nombre

Ejemplos:

* Boda
* Empresarial
* Cumpleaños
* Graduación

---

### pedidos

Tabla principal del sistema.

Campos principales:

* id
* codigo_reserva
* cliente
* telefono
* cantidad_personas
* costo_total
* estado
* tipo_evento_id
* menu_id

Incluye restricciones:

* PRIMARY KEY
* FOREIGN KEY
* UNIQUE
* NOT NULL
* CHECK
* DEFAULT

---

### menus

Tabla creada en esta semana para ampliar el modelo relacional.

Campos principales:

* id
* nombre
* precio_persona
* disponible

Incluye restricciones:

* PRIMARY KEY
* UNIQUE
* CHECK
* DEFAULT

---

## Relaciones implementadas

### tipos_evento → pedidos

Relación 1:N

Un tipo de evento puede estar asociado a muchos pedidos.

---

### menus → pedidos

Relación 1:N

Un menú puede ser asignado a múltiples pedidos.

La relación fue creada mediante:

```sql
FOREIGN KEY (menu_id)
REFERENCES menus(id)
ON DELETE RESTRICT
```

---

## Datos cargados

Se registraron:

* 4 tipos de evento.
* 5 menús.
* 30 pedidos.

Algunos pedidos incluyen valores NULL en el teléfono para practicar el manejo de datos desconocidos.

---

## Consultas desarrolladas

### Reporte de totales globales

Obtiene:

* Total de pedidos.
* Ingresos totales.
* Promedio de ingresos por pedido.

Funciones utilizadas:

* COUNT()
* SUM()
* AVG()

---

### Reporte por categoría

Agrupa los pedidos por tipo de evento.

Cláusulas utilizadas:

* GROUP BY
* ORDER BY

---

### Grupos con umbral mínimo

Muestra únicamente los tipos de evento con más de cinco pedidos.

Cláusulas utilizadas:

* GROUP BY
* HAVING

---

### Manejo de valores NULL

Se utilizaron:

* IS NULL
* COALESCE()

Para identificar clientes sin teléfono registrado y mostrar un valor alternativo.

---

### Búsqueda combinada

Se consultaron pedidos dentro de un rango de costos utilizando:

```sql
BETWEEN
ORDER BY
```

---

## Conceptos reforzados

Durante esta semana se practicaron los siguientes conceptos:

* Diseño relacional.
* Cardinalidad 1:N.
* Claves primarias y foráneas.
* Restricciones de integridad.
* Manejo de valores NULL.
* Consultas analíticas.
* Agrupación de datos.
* Reportes de negocio.

---

## Conclusión

El proyecto permitió consolidar todos los temas estudiados durante las semanas 1 a 8, construyendo una base de datos funcional para una empresa de catering y aplicando buenas prácticas de modelado, integridad y consulta de datos.
