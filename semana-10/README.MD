# Semana 10 - SELF JOIN

## Objetivo

Aprender a relacionar una tabla consigo misma mediante **SELF JOIN** para representar estructuras jerárquicas, como relaciones de padre e hijo.

## Base de datos utilizada

`catering_db`

## Tabla utilizada

- `menus`

## Modificaciones realizadas

Se agregó una nueva columna para almacenar la referencia al menú padre.

```sql
parent_menu_id INT
```

También se creó una llave foránea que apunta a la misma tabla `menus`, permitiendo construir una jerarquía entre los registros.

## Temas aprendidos

### SELF JOIN

Permite relacionar una tabla consigo misma utilizando diferentes alias para representar distintos roles.

Ejemplo:

- Menú hijo
- Menú padre

---

### INNER JOIN en SELF JOIN

Muestra únicamente los registros que tienen un menú padre asignado.

---

### LEFT JOIN en SELF JOIN

Muestra todos los menús, incluso aquellos que no tienen un menú padre.

---

### COALESCE()

Reemplaza los valores `NULL` por un texto más descriptivo.

Ejemplo:

```sql
COALESCE(padre.nombre, 'Menú Principal')
```

---

### GROUP BY + COUNT()

Permite contar cuántos menús hijos tiene cada menú padre.

---

### HAVING

Filtra los grupos después del `GROUP BY`.

Se utilizó para mostrar únicamente los menús que tienen al menos un hijo.

## Consultas realizadas

- Crear una relación jerárquica entre los menús.
- Mostrar cada menú junto con su menú padre mediante `SELF JOIN`.
- Mostrar todos los menús incluyendo los principales usando `LEFT JOIN`.
- Contar la cantidad de menús hijos por cada menú padre.
- Mostrar una jerarquía de dos niveles (menú → padre → abuelo).

## Conceptos clave

- `SELF JOIN` → Una tabla se relaciona consigo misma.
- `parent_menu_id` → Llave foránea auto-referenciada.
- `INNER JOIN` → Solo muestra registros relacionados.
- `LEFT JOIN` → Incluye todos los registros.
- `COALESCE()` → Reemplaza valores `NULL`.
- `COUNT()` → Cuenta registros.
- `GROUP BY` → Agrupa datos.
- `HAVING` → Filtra grupos después de agrupar.

## Resultado

Al finalizar esta semana se implementó una jerarquía dentro de la tabla `menus`, permitiendo relacionar menús principales con sus submenús mediante **SELF JOIN**, además de generar consultas para visualizar la jerarquía y obtener estadísticas sobre la cantidad de menús hijos.