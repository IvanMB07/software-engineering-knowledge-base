---
tipo: procedure
ambitos: [datos, bases-de-datos, devops]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 14764-2022]]"
  - "[[Ambler y Sadalage - Refactoring Databases]]"
  - "[[Continuous Delivery]]"
  - "[[Redgate Flyway - Migrations and Undo]]"
---


# Migraciones de esquema

Objetivo

Definir el procedimiento controlado, versionado y repetible para evolucionar la estructura de una base de datos (DDL y, cuando procede, los datos) a lo largo del ciclo de vida del software. Una migración de esquema es un script o conjunto de scripts versionados que transforman una base de datos de un estado a otro de forma controlada y reproducible. Las migraciones suelen ser operaciones de una sola aplicación por versión; la idempotencia solo debe exigirse cuando el diseño y la herramienta permitan repetir la operación sin efectos adicionales. La reversibilidad debe evaluarse: algunos cambios destructivos o transformaciones de datos no admiten una reversión segura. El objetivo es tratar el esquema como un artefacto versionado del software, evitando scripts ad hoc en producción y modificaciones manuales de la base de datos.

Prerequisitos

- Acceso al motor de base de datos con privilegios para ejecutar DDL.
- Repositorio de control de versiones donde vive el código de la aplicación, para versionar el esquema junto al código.
- Herramienta de migraciones instalada (Flyway, Liquibase, Alembic, Django migrations, Entity Framework Core migrations, Rails ActiveRecord migrations, Prisma Migrate) o scripts SQL versionados equivalente.
- Copia de seguridad verificada o estrategia de recuperación probada antes de cambios destructivos o migraciones de datos; evaluar el mecanismo apropiado para cada cambio y no asumir que una copia de seguridad basta por sí sola.
- Entorno de prueba aislado (staging/integración) que refleje la estructura y, idealmente, el volumen de producción.

Pasos

1. Identificar el cambio de esquema necesario (nueva tabla, columna, índice, restricción, vista o procedimiento almacenado) y documentar el motivo del cambio.
2. Crear la migración como un script versionado (numeración secuencial o timestamp, por ejemplo `V1__initial_schema.sql`, `V2__add_email_column.sql`) en la misma rama que el código de la aplicación.
3. Definir el cambio hacia delante y documentar una estrategia de recuperación. Añadir un paso `down`/`rollback` solo cuando sea técnicamente viable y semánticamente seguro; en otros casos, preparar una migración correctiva hacia delante o un procedimiento de restauración.
4. Si la migración afecta a datos existentes, planear el backfill, la conversión de tipos y el manejo de valores nulos, sin perder datos en entornos productivos.
5. Someter la migración a revisión por pares antes de mezclarla en la rama principal.
6. Probar la migración en el entorno aislado (staging) midiendo tiempo de ejecución e impacto; verificar que el esquema destino coincide con el estado esperado.
7. Antes de aplicar el cambio en producción, confirmar que existe un punto de recuperación utilizable (backup verificado, recuperación a un punto en el tiempo u otra estrategia probada) y que su antigüedad satisface el RPO. No asumir que iniciar una copia completa justo antes es viable para cualquier volumen o motor.
8. Aplicar las migraciones en la secuencia estricta registrada en la tabla de historial de esquemas (`schema_version`, `flyway_schema_history`, `django_migrations`, `__EFMigrationsHistory`, etc.) para evitar repeticiones u omisiones en cada entorno.
9. Usar transacciones para agrupar los cambios cuando el motor y las operaciones DDL lo permitan. Aplicar el mecanismo de exclusión o bloqueo de migraciones que ofrezca la herramienta o plataforma; su implementación y alcance dependen del motor.
10. Monitorizar durante y después de la aplicación (errores, latencia, bloqueos) y comunicar la migración aplicada a operaciones.

Verificación

- La tabla de historial de esquemas registra la nueva versión aplicada exactamente una vez.
- El esquema destino coincide con el estado esperado (tablas, columnas, índices, restricciones, vistas).
- La aplicación y sus consultas funcionan contra el nuevo esquema sin errores.
- Los datos existentes se conservaron y el backfill, si procedía, se completó correctamente.
- Una instalación limpia puede reconstruirse aplicando la secuencia completa de migraciones en orden; cada entorno registra las versiones aplicadas y se valida la compatibilidad con los datos y la aplicación.

Recuperación ante errores

- Si una migración falla a mitad, revisar la tabla de historial y los logs para identificar qué versión falló.
- Ejecutar el paso `down`/`rollback` si está definido y es seguro; de lo contrario, restaurar desde la copia de seguridad previa.
- En Flyway, la documentación consultada indica que `undo` está disponible en Teams y requiere un script de reversión correspondiente. No está incluido en Community; verificar la edición y versión contratadas antes de depender de esa capacidad. Si no existe reversión automatizada, preparar una migración correctiva hacia delante o un procedimiento de restauración probado.
- Usar `flyway repair`/`validate` (o el equivalente de la herramienta) para detectar migraciones no aplicadas o checksums alterados antes de volver a ejecutar.
- No modificar una migración que ya se haya aplicado en algún entorno compartido; crear una nueva migración que corrija el estado y mantenga el historial reproducible.

## Enlaces

- [[Transacciones y consistencia]]
- [[Bases de datos relacionales y no relacionales]]
- [[Índices y consultas]]
- [[Modelado de datos]]
- [[MOC - Datos y Persistencia]]
- [[MOC - Operaciones y DevOps]]
