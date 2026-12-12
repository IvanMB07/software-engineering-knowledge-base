---
tipo: source
ambitos: [datos, bases-de-datos, rendimiento]
estado: draft
autor: "PostgreSQL Global Development Group"
titulo: "PostgreSQL Documentation — Indexes and EXPLAIN"
url: https://www.postgresql.org/docs/current/indexes.html
fecha_consulta: 2026-12-12
tipo_fuente: documentation
aliases:
  - "PostgreSQL indexes documentation"
  - "PostgreSQL EXPLAIN documentation"
---

# PostgreSQL Documentation — Indexes and EXPLAIN

## Referencia bibliográfica

PostgreSQL Global Development Group. PostgreSQL Documentation, capítulos sobre índices y EXPLAIN, versión documentada en la rama current.

## Resumen

Documentación oficial sobre tipos de índices disponibles en PostgreSQL, diseño de índices, mantenimiento y lectura de planes de ejecución.

## Afirmaciones respaldadas

- Los índices pueden acelerar determinadas consultas, pero introducen coste de almacenamiento y mantenimiento en escrituras.
- La selección del índice depende de la consulta, distribución de datos, estadísticas y decisiones del planificador.
- EXPLAIN permite inspeccionar el plan elegido; EXPLAIN ANALYZE ejecuta la sentencia y recoge medidas reales.

## Límites

La documentación de PostgreSQL no debe generalizarse a todos los motores SQL. Las capacidades y el comportamiento del planificador dependen de la versión y configuración del motor.

## Enlaces

- [[Índices y consultas]]
