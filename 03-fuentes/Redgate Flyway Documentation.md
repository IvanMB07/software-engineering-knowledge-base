---
tipo: source
ambitos: [datos, bases-de-datos, devops]
estado: draft
autor: "Redgate"
titulo: "Flyway — Product Documentation"
url: https://documentation.red-gate.com/flyway/
fecha_consulta: 2026-12-12
tipo_fuente: documentacion
aliases:
  - "Flyway Documentation"
  - "Redgate Flyway"
---

# Flyway — Product Documentation

## Alcance

Documentación oficial de Redgate Flyway para versionado y despliegue de cambios de esquema y datos mediante migraciones.

## Afirmaciones respaldadas

- Las migraciones versionadas se registran en una tabla de historial y se aplican en orden; `migrate` aplica las migraciones pendientes.
- `validate` comprueba la correspondencia entre los scripts disponibles y el historial de migraciones aplicado.
- `repair` modifica metadatos de la tabla de historial (por ejemplo, checksums o entradas fallidas); no revierte por sí mismo cambios DDL ni repara el estado real de la base de datos.
- La ejecución del comando `undo` requiere Flyway Teams o Enterprise; Community no puede ejecutar migraciones undo.
- Las migraciones undo tienen limitaciones, especialmente para cambios destructivos o transformaciones de datos.

## Límites

Las capacidades dependen de la edición, versión y motor de base de datos. Consultar la documentación de la versión desplegada antes de diseñar procedimientos de recuperación.

## Fuentes primarias

- https://documentation.red-gate.com/flyway/reference/commands
- https://documentation.red-gate.com/flyway/reference/commands/undo
- https://documentation.red-gate.com/flyway/learn-more-about-flyway/feature-summary
