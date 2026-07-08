# Semana 13 - CTE Recursivas (WITH RECURSIVE)

## Objetivo

Aplicar CTEs recursivas para recorrer estructuras jerárquicas dentro de una misma tabla utilizando MySQL 8.

## Consultas realizadas

### Consulta 1
Recorre la jerarquía completa de los menús utilizando `WITH RECURSIVE`, mostrando el nivel y la ruta desde el menú principal.

### Consulta 2
Filtra únicamente los menús que pertenecen al segundo nivel de la jerarquía.

### Consulta 3
Identifica los menús que no tienen submenús utilizando `NOT EXISTS`, es decir, los nodos hoja del árbol.

## Conceptos aprendidos

- WITH RECURSIVE
- Caso base y caso recursivo
- UNION ALL
- Jerarquías de datos
- Nivel de profundidad (depth)
- Construcción de rutas (path)
- NOT EXISTS