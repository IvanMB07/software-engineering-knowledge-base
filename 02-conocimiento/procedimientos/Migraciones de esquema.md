---
tipo: procedure
ambitos: [datos, persistencia, operaciones]
estado: draft
version: ""
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
  - Martin Fowler, "Evolutionary Database Design" (martinfowler.com)
  - Pramod J. Sadalage & Scott W. Ambler, "Refactoring Databases: Evolutionary Database Design" (Addison-Wesley, 2006)
  - Humble & Farley, "Continuous Delivery" (2010)
  - Documentación oficial de herramientas de migración: Flyway, Liquibase, Alembic, Django migrations, Entity Framework Core migrations, Rails ActiveRecord migrations, Prisma Migrate.
---

# Migraciones de esquema

Objetivo

Definir el procedimiento controlado, versionado y repetible para evolucionar la estructura de una base de datos (DDL y, cuando procede, los datos) a lo largo del ciclo de vida del software. Una migración de esquema es un script o conjunto de scripts versionados que transforman una base de datos de un estado (versión N) a otro (versión N+1) de forma predecible, idempotente y reversible cuando sea posible. El objetivo es tratar el esquema como un artefacto versionado del software, evitando scripts ad hoc en producción y modificaciones manuales de la base de datos.

Prerequisitos

- Acceso al motor de base de datos con privilegios para ejecutar DDL.
- Repositorio de control de versiones donde vive el código de la aplicación, para versionar el esquema junto al código.
- Herramienta de migraciones instalada (Flyway, Liquibase, Alembic, Django migrations, Entity Framework Core migrations, Rails ActiveRecord migrations, Prisma Migrate) o scripts SQL versionados equivalente.
- Copia de seguridad verificada del entorno destino antes de aplicar cualquier cambio.
- Entorno de prueba aislado (staging/integración) que refleje la estructura y, idealmente, el volumen de producción.

Pasos

1. Identificar el cambio de esquema necesario (nueva tabla, columna, índice, restricción, vista o procedimiento almacenado) y documentar el motivo del cambio.
2. Crear la migración como un script versionado (numeración secuencial o timestamp, por ejemplo `V1__initial_schema.sql`, `V2__add_email_column.sql`) en la misma rama que el código de la aplicación.
3. Incluir el paso `up`/`forward` (aplicar) y, cuando sea posible, el paso `down`/`rollback` (deshacer). Hacer la migración idempotente para que pueda reaplicarse sin efectos duplicados.
4. Si la migración afecta a datos existentes, planear el backfill, la conversión de tipos y el manejo de valores nulos, sin perder datos en entornos productivos.
5. Someter la migración a revisión por pares antes de mezclarla en la rama principal.
6. Probar la migración en el entorno aislado (staging) midiendo tiempo de ejecución e impacto; verificar que el esquema destino coincide con el estado esperado.
7. Realizar una copia de seguridad de la base de datos destino inmediatamente antes de aplicar la migración en producción.
8. Aplicar las migraciones en la secuencia estricta registrada en la tabla de historial de esquemas (`schema_version`, `flyway_schema_history`, `django_migrations`, `__EFMigrationsHistory`, etc.) para evitar repeticiones u omisiones en cada entorno.
9. Ejecutar dentro de una transacción atómica cuando el motor lo permita y con bloqueo de esquema para evitar migraciones concurrentes.
10. Monitorizar durante y después de la aplicación (errores, latencia, bloqueos) y comunicar la migración aplicada a operaciones.

Verificación

- La tabla de historial de esquemas registra la nueva versión aplicada exactamente una vez.
- El esquema destino coincide con el estado esperado (tablas, columnas, índices, restricciones, vistas).
- La aplicación y sus consultas funcionan contra el nuevo esquema sin errores.
- Los datos existentes se conservaron y el backfill, si procedía, se completó correctamente.
- La migración puede repetirse en un entorno limpio desde cero hasta la última versión sin fallos.

Recuperación ante errores

- Si una migración falla a mitad, revisar la tabla de historial y los logs para identificar qué versión falló.
- Ejecutar el paso `down`/`rollback` si está definido y es seguro; de lo contrario, restaurar desde la copia de seguridad previa.
- En Flyway Community (sin `undo` soportado), planear una migración `down` manual o restaurar desde respaldo en lugar de confiar en una reversión automática.
- Usar `flyway repair`/`validate` (o el equivalente de la herramienta) para detectar migraciones no aplicadas o checksums alterados antes de volver a ejecutar.
- Nunca editar una migración ya aplicada; crear una nueva migración que corrija el estado.

## Enlaces

- [[Transacciones y consistencia]]
- [[Bases de datos relacionales y no relacionales]]
- [[Índices y consultas]]
- [[Modelado de datos]]
- [[01-mapas/MOC - Datos y Persistencia]]
- [[01-mapas/MOC - Operaciones y DevOps]]
