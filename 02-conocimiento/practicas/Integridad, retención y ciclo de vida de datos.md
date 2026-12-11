---
tipo: practice
ambitos: [datos, seguridad, calidad]
estado: draft
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[ISO-IEC 25010 - Calidad de sistemas y software]]
  - [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
  - [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
  - ISO/IEC 27001 — seguridad de la información, control de integridad, clasificación de datos y gestión de activos
  - Reglamento (UE) 2016/679 (GDPR) — Art. 5, Art. 17, Art. 32
  - NIST (SP 800-53, SP 800-88) — sanitización/borrado de medios y control de integridad
  - DAMA DMBOK — gobernanza de datos, ciclo de vida, calidad y metadatos
  - Ralph Kimball, "The Data Warehouse Lifecycle Toolkit"
  - Documentación de motores: restricciones SQL, particionamiento por tiempo, políticas de retención
---

# Integridad, retención y ciclo de vida de datos

Objetivo

Garantizar que los datos sean precisos, consistentes y válidos (integridad), que se conserven solo el tiempo necesario (retención) y que se gestionen desde su creación hasta su eliminación (ciclo de vida). Combina restricciones de base de datos, validación de entrada, clasificación de datos, copias de seguridad, calendarios de retención, borrado seguro y cumplimiento normativo (p. ej. GDPR).

Cuándo aplicarla

Cuando el sistema persista datos de valor para el negocio o sujetos a obligaciones legales, y se requiera garantizar su calidad, gobierno y eliminación oportuna. Aplicable a bases de datos operativas, almacenes de datos, archivos, copias de seguridad y cualquier repositorio persistente. Especialmente relevante cuando exista normativa de protección de datos (GDPR, sector financiero, sanitario) o requisitos de auditoría.

Cómo aplicarla

Integridad: aplicar restricciones de entidad (clave primaria), referencial (claves foráneas con acciones ON DELETE/UPDATE), de dominio (CHECK, tipos, rangos, unicidad); validar entrada en la capa de aplicación; usar checksums para integridad de archivos; envolver operaciones en transacciones para atomicidad.

Retención: definir calendarios de retención por categoría de dato, considerando obligaciones legales (plazos mínimos y máximos). Gestionar legal hold (suspensión de borrado por litigio o auditoría). Archivar datos antiguos en almacenamiento frío. Anonimizar o pseudonimizar antes del borrado o reuso. Aplicar borrado seguro (sanitización, sobrescritura, destrucción de claves de cifrado) al eliminar.

Ciclo de vida: gobernar los estados —creación/ingesta, almacenamiento, uso/acceso, compartido, archivado y eliminación/destrucción—. Asignar roles (dueño de datos, data steward, custodio). Mantener trazabilidad y auditoría (quién, qué, cuándo).

Clasificación de datos: clasificar en públicos, internos, confidenciales y restringidos; aplicar controles de acceso y cifrado asociados (en reposo y en tránsito), por ejemplo Row Level Security para aislar datos por cliente.

Copias de seguridad y recuperación: definir frecuencia de backup, retención de backups, punto de recuperación (RPO) y tiempo de recuperación (RTO); probar restauraciones periódicamente.

Cumplimiento legal: aplicar GDPR (derecho al olvido/supresión, portabilidad, limitación del plazo de conservación) y normativa sectorial; mantener registros de tratamiento y remitir al asesoramiento legal correspondiente según jurisdicción.

Ejemplos prácticos

- SQL integridad: `CREATE TABLE orders (... FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE, email VARCHAR NOT NULL UNIQUE, total DECIMAL CHECK (total >= 0))`.
- Retención por tiempo: tabla particionada por mes y `DELETE FROM events WHERE created_at < now() - interval '90 days'` como job programado, o `DROP PARTITION` para particiones antiguas.
- GDPR derecho al olvido: script que anonimiza o borra datos de un `user_id` al recibir solicitud de supresión, salvo obligación legal de retención (facturas, contratos).
- Borrado seguro: `shred`/sobrescritura de medios, criptoborrado (destruir la clave de cifrado), políticas NIST SP 800-88.
- Clasificación y acceso: Row Level Security en PostgreSQL; cifrado de datos sensibles.
- Backup: `pg_dump` diario + backup semanal completo, retención de backups 30 días, prueba de restauración trimestral.
- Archiving: mover filas antiguas a tabla de historial o almacenamiento frío (S3 Glacier) antes de eliminar de la tabla operativa.

Señales de que funciona

Datos sin huérfanos ni inconsistencias referenciales; restricciones activas y validadas; backups probados con restauración exitosa; retención cumplida (datos eliminados o anonimizados tras su plazo); borrado de datos de usuarios dados de baja; registros de auditoría completos; no hay retención indefinida sin justificación.

## Enlaces

- [[Transacciones y consistencia]]
- [[Bases de datos relacionales y no relacionales]]
- [[01-mapas/MOC - Seguridad]]
- [[01-mapas/MOC - Datos y Persistencia]]
