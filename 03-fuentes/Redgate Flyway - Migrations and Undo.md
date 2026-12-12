---
tipo: source
ambitos: [datos, bases-de-datos, devops]
estado: draft
autor: "Redgate Software"
titulo: "Flyway Documentation — Migrations and Undo"
url: https://documentation.red-gate.com/flyway/reference/commands/undo
fecha_consulta: 2026-12-12
tipo_fuente: official_documentation
aliases:
  - "Flyway migrations documentation"
  - "Flyway undo"
---

# Flyway Documentation — Migrations and Undo

## Referencia bibliográfica

Redgate Software. *Flyway Product Documentation*, documentación de migraciones y comando undo, consultada el 12 de diciembre de 2026.

## Afirmaciones respaldadas

- Las migraciones versionadas registran cambios incrementales y se aplican en orden en los entornos.
- El comando undo deshace migraciones versionadas cuando existe un script de reversión correspondiente.
- La documentación vigente consultada indica que undo está disponible en Flyway Teams; no debe asumirse que está incluido en Community.
- Las migraciones repetibles no disponen del mismo mecanismo undo; revertirlas requiere restaurar el contenido anterior y volver a ejecutar la migración.
- Un undo no sustituye una estrategia probada de backup y recuperación, especialmente si el cambio ha destruido datos.

## Límites

La disponibilidad de comandos y licencias puede cambiar. Verificar edición, versión y documentación vigente antes de diseñar el procedimiento operativo.

## Fuentes primarias

- https://documentation.red-gate.com/flyway/flyway-concepts/migrations
- https://documentation.red-gate.com/flyway/reference/commands/undo
