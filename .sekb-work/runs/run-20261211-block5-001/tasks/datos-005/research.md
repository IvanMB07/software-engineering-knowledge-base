# Research — Migraciones de esquema

## Síntesis

Las migraciones de esquema son el procedimiento controlado, versionado y repetible de evolucionar la estructura de una base de datos (DDL y, cuando procede, los datos) a lo largo del ciclo de vida del software. La investigación confirma que es una práctica de ingeniería de software de evolución/mantenimiento (SWEBOK v4.0), no una tarea operativa aislada: requiere versionado junto al código, orden determinístico, pruebas en entorno aislado, plan de reversión y copia de seguridad previa.

## 1. Definición clara y precisa

Una **migración de esquema** es un script o conjunto de scripts versionados que transforman una base de datos de un estado (versión N) a otro (versión N+1) de forma predecible, idempotente y reversible cuando sea posible. Incluye cambios de definición (tablas, columnas, índices, restricciones, vistas, procedimientos almacenados) y, cuando es necesario, migración o backfill de datos existentes. Se ejecuta en una secuencia estricta registrada en una tabla de historial de esquemas para evitar repeticiones o omisiones en cada entorno.

## 2. Fuentes autorizadas

Fuentes del repositorio (03-fuentes):
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — áreas de Mantenimiento de software, Evolución y Gestión de configuración (base para tratar el esquema como artefacto versionado del software).
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]] — mantenimiento evolutivo y adaptativo de sistemas de software, aplicable a bases de datos.

Fuentes canónicas externas (títulos y autores verificables; documentos de pago o de proveedor, consultar edición vigente):
- Martin Fowler, *"Evolutionary Database Design"* (martinfowler.com) — esquema versionado junto al código, migraciones pequeñas y reversibles.
- Pramod J. Sadalage & Scott W. Ambler, *"Refactoring Databases: Evolutionary Database Design"* (Addison-Wesley, 2006) — refactorizaciones de esquema, migraciones de datos y estrategias de reversión.
- Humble & Farley, *"Continuous Delivery"* (2010) — migración de bases de datos dentro del pipeline de entrega continua.
- Documentación oficial de herramientas de migración: Flyway, Liquibase, Alembic, Django migrations, Entity Framework Core migrations, Rails ActiveRecord migrations, Prisma Migrate.

## 3. Nivel de confianza: alta

Es una práctica estándar y bien documentada en ingeniería de software y operaciones de bases de datos. El nivel de detalle y las herramientas dependen del motor y del marco, pero los principios (versionado, orden, pruebas, reversión, respaldo) son universales.

## 4. Elementos clave que debe contener la nota final

- Definición y alcance: qué es una migración, qué no es (no es un script ad hoc en producción, no es modificar la BD manualmente).
- Versionado del esquema: numeración secuencial/timestamps, tabla de historial (`schema_version` / `flyway_schema_history`), migraciones inmutables una vez aplicadas.
- Estructura de una migración: `up`/`forward` (aplicar) y `down`/`rollback` (deshacer) cuando sea posible; idempotencia.
- Flujo de trabajo: creación en rama → revisión por pares → prueba en staging/integración → aplicación en producción con ventana o zero-downtime.
- Datos: backfill, conversión de tipos, manejo de datos nulos, datos sensibles, no perder datos en entornos productivos.
- Seguridad operativa: copia de seguridad previa, transacción atómica cuando el motor lo permita, bloqueo de esquema para evitar migraciones concurrentes, monitorización durante y después.
- Casos en los que no aplica: bases de datos sin esquema (algunas NoSQL), esquemas gestionados por ORM sin control explícito (riesgo), cambios que requieren tiempo de parada prolongado.
- Herramientas representativas: Flyway, Liquibase, Alembic, Django migrations, EF Core migrations, Sequelize, Prisma Migrate.

## 5. Posibles wikilinks internos a otras notas de la SEKB

- [[Transacciones y consistencia]] (atomicidad de migraciones)
- [[Bases de datos relacionales y no relacionales]] (motor y tipo de esquema)
- [[Índices y consultas]] (impacto de índices en migraciones)
- [[Modelado de datos]] (origen del esquema)
- [[Evolución y mantenimiento del software]] (contexto de evolución)
- [[Control de versiones y colaboración]] (versionado junto al código)
- [[Entornos y configuración]] (staging/producción)
- [[MOC - Datos y Persistencia]]
- [[MOC - Operaciones y DevOps]]

## 6. Ejemplos prácticos aplicables

- Flyway (SQL versionado): `V1__initial_schema.sql`, `V2__add_email_column.sql`; ejecución con `flyway migrate`; historial en `flyway_schema_history`.
- Alembic (Python/SQLAlchemy): `alembic revision -m "add_orders"`, `alembic upgrade head`, `alembic downgrade -1`.
- Django: `makemigrations` → `migrate`; estado en tabla `django_migrations`.
- Entity Framework Core: `Add-Migration`, `Update-Database`; historial en `__EFMigrationsHistory`.
- Ejemplo de migración con datos: añadir columna `email` NOT NULL con valor por defecto, backfill de correos existentes, luego quitar el default.
- Reversión: `flyway repair`/`validate` para detectar migraciones no aplicadas o checksums alterados; evitar `undo` en Flyway Community (no soportado) — planear `down` manual o restaurar desde respaldo.

## Alcance y cautelas

Esta síntesis se utiliza como base de la nota de conocimiento asociada (`02-conocimiento/procedimientos/Migraciones de esquema.md`). No sustituye la lectura íntegra de normas de pago ni constituye una revisión independiente del contenido. Las recomendaciones dependientes de producto o proveedor se presentan como ejemplos contextuales, no como reglas universales.
