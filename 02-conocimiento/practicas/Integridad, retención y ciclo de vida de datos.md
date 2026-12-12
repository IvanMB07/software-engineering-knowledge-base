---
tipo: practice
ambitos: [datos, seguridad, calidad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 27001]]"
  - "[[GDPR - Reglamento General de Protección de Datos]]"
  - "[[NIST SP 800-53]]"
  - "[[NIST SP 800-88 Rev 2 - Guidelines for Media Sanitization]]"
  - "[[PostgreSQL Documentation - Table Partitioning]]"
  - "[[DAMA-DMBOK 2nd Edition]]"
  - "[[Kimball et al 2008 - Data Warehouse Lifecycle Toolkit]]"
---

# Integridad, retención y ciclo de vida de datos

Objetivo

Definir y aplicar controles para mantener la precisión, consistencia y validez de los datos (integridad), limitar su conservación al tiempo justificado (retención) y gestionar su ciclo de vida desde la creación hasta la disposición. Combina restricciones de base de datos, validación de entrada, clasificación de datos, copias de seguridad, calendarios de retención, borrado seguro y cumplimiento normativo (p. ej. GDPR).

Cuándo aplicarla

Cuando el sistema persista datos de valor para el negocio o sujetos a obligaciones legales y sea necesario gestionar su calidad, gobierno y disposición de forma controlada. Aplicable a bases de datos operativas, almacenes de datos, archivos, copias de seguridad y cualquier repositorio persistente. Especialmente relevante cuando exista normativa de protección de datos (GDPR, sector financiero, sanitario) o requisitos de auditoría.

Cómo aplicarla

Integridad: aplicar restricciones de entidad (clave primaria), referencial (claves foráneas con acciones ON DELETE/UPDATE), de dominio (CHECK, tipos, rangos, unicidad); validar entrada en la capa de aplicación; usar checksums para integridad de archivos; envolver operaciones en transacciones para atomicidad.

Retención: definir calendarios de retención por categoría de dato, considerando obligaciones legales (plazos mínimos y máximos). Gestionar legal hold (suspensión de borrado por litigio o auditoría). Archivar datos antiguos en almacenamiento frío. Anonimizar o pseudonimizar antes de un uso secundario cuando exista una base y justificación para conservar los datos; la seudonimización no elimina por sí sola el carácter personal. Si corresponde suprimirlos, eliminar los datos y las copias bajo control según la política de retención. Aplicar un método de disposición adecuado al medio y al alcance (sanitización, borrado criptográfico cuando todas las copias estén protegidas por las claves destruidas o destrucción física). Considerar réplicas, snapshots y copias de seguridad.

Ciclo de vida: gobernar los estados —creación/ingesta, almacenamiento, uso/acceso, compartido, archivado y eliminación/destrucción—. Asignar roles (dueño de datos, data steward, custodio). Mantener trazabilidad y auditoría (quién, qué, cuándo).

Clasificación de datos: utilizar una taxonomía de clasificación definida por la organización (por ejemplo, público, interno, confidencial y restringido); aplicar controles de acceso y cifrado acordes (en reposo y en tránsito), por ejemplo Row Level Security para aislar datos por cliente.

Copias de seguridad y recuperación: definir frecuencia de backup, retención de backups, punto de recuperación (RPO) y tiempo de recuperación (RTO); probar restauraciones periódicamente.

Cumplimiento legal: aplicar el RGPD y la normativa sectorial pertinente. El derecho de supresión del artículo 17 está sujeto a condiciones y excepciones, incluidas determinadas obligaciones legales de conservación y el ejercicio o defensa de reclamaciones. Documentar la base jurídica, la finalidad y los plazos aplicables; obtener asesoramiento jurídico cuando la decisión dependa de la jurisdicción o del sector.

Ejemplos prácticos

- **Ejemplo PostgreSQL de integridad referencial y de dominio:**
  ```sql
  CREATE TABLE customers (
      id BIGINT PRIMARY KEY
  );

  CREATE TABLE orders (
      id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
      customer_id BIGINT NOT NULL REFERENCES customers(id) ON DELETE RESTRICT,
      total NUMERIC(12,2) NOT NULL CHECK (total >= 0)
  );
  ```
  `ON DELETE RESTRICT` evita que eliminar un cliente suprima en cascada pedidos que pueden estar sujetos a conservación legal o contable.
- Retención por tiempo (ejemplo PostgreSQL): ejecutar periódicamente `DELETE FROM events WHERE created_at < now() - interval '90 days'` si el volumen lo permite. Para tablas particionadas, planificar la retirada de particiones con el mecanismo del motor (por ejemplo, `ALTER TABLE events DETACH PARTITION events_2025_01` y después eliminar la tabla separada); validar primero dependencias, bloqueos y requisitos de retención.
- Solicitud de supresión RGPD: workflow que verifica identidad, alcance, base jurídica y posibles excepciones antes de decidir qué datos deben suprimirse. La ejecución debe localizar datos en sistemas principales, réplicas y servicios asociados; las copias de seguridad pueden seguir un ciclo de expiración documentado y deben contemplar la reaplicación de la supresión si se restaura una copia.
- Sanitización de soportes: seleccionar y validar el método según el tipo de medio, la sensibilidad de los datos y la política aplicable, tomando como referencia NIST SP 800-88 Rev. 2 y los estándares que esta recomienda.
- Clasificación y acceso: Row Level Security en PostgreSQL para aplicar aislamiento por filas. Configurar roles de aplicación sin privilegios de propietario ni `BYPASSRLS`, revisar el uso de `SECURITY DEFINER` y probar las políticas; RLS no sustituye la autenticación ni la autorización de la aplicación. Añadir cifrado de datos sensibles según su clasificación.
- Backup (valores ilustrativos para PostgreSQL): `pg_dump` diario, copias físicas o snapshots gestionados según la arquitectura, retención de 30 días y prueba de restauración trimestral. La frecuencia y retención reales deben derivarse del RPO/RTO, las obligaciones aplicables, la capacidad de recuperación y el coste; `pg_dump` es una copia lógica y no sustituye todos los escenarios de recuperación física.
- Archiving: mover filas antiguas a tabla de historial o almacenamiento frío (S3 Glacier) antes de eliminar de la tabla operativa.

Señales de que funciona

Datos sin huérfanos ni inconsistencias referenciales; restricciones activas y validadas; backups probados con restauración exitosa; retención cumplida (datos eliminados o anonimizados tras su plazo); borrado de datos de usuarios dados de baja; registros de auditoría completos; no hay retención indefinida sin justificación.

## Enlaces

- [[Transacciones y consistencia]]
- [[Bases de datos relacionales y no relacionales]]
- [[01-mapas/MOC - Seguridad]]
- [[01-mapas/MOC - Datos y Persistencia]]
