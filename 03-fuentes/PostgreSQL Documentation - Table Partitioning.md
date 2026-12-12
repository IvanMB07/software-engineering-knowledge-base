---
tipo: source
ambitos: [datos, bases-de-datos, rendimiento]
estado: draft
autor: "PostgreSQL Global Development Group"
titulo: "PostgreSQL Documentation — Table Partitioning"
url: https://www.postgresql.org/docs/current/ddl-partitioning.html
fecha_consulta: 2026-12-12
tipo_fuente: documentation
aliases:
  - "PostgreSQL partition maintenance"
---

# PostgreSQL Documentation — Table Partitioning

## Referencia bibliográfica

PostgreSQL Global Development Group. *PostgreSQL Documentation*, capítulo 5.13, Table Partitioning, versión documentada en la rama current.

## Afirmaciones respaldadas

- Las particiones pueden retirarse como tablas, evitando borrar individualmente todas sus filas.
- ALTER TABLE ... DETACH PARTITION separa una partición y la deja como tabla independiente.
- Las operaciones de mantenimiento tienen requisitos de bloqueo y restricciones que deben revisarse antes de ejecutarse en producción.

## Límites

La sintaxis y el comportamiento descritos son específicos de PostgreSQL y pueden variar entre versiones y motores.

## Fuente primaria

- https://www.postgresql.org/docs/current/ddl-partitioning.html
