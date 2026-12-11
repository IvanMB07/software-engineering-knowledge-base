# Research — Integridad, retención y ciclo de vida de datos

## Síntesis

Es una práctica de ingeniería de software que garantiza que los datos sean precisos, consistentes y válidos (integridad), que se conserven solo el tiempo necesario (retención) y que se gestionen desde su creación hasta su eliminación (ciclo de vida). Combina restricciones de base de datos, validación de entrada, clasificación de datos, copias de seguridad, calendarios de retención, borrado seguro y cumplimiento normativo (p. ej. GDPR).

## 1. Definición clara y precisa

La **integridad, retención y ciclo de vida de datos** es el conjunto de prácticas que aseguran la calidad y el gobierno de los datos a lo largo de su existencia: (a) integridad: los datos son precisos, completos, consistentes y cumplen reglas de dominio y referenciales; (b) retención: se conservan únicamente durante el período requerido por necesidades del negocio y obligaciones legales, y se eliminan o anonimizan tras ello; (c) ciclo de vida: gobernanza de estados —creación/ingesta, almacenamiento, uso, compartido, archivado y eliminación—, con responsabilidades (data ownership/stewardship), trazabilidad y copia de seguridad.

## 2. Fuentes autorizadas

Fuentes del repositorio (03-fuentes):
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — mantenimiento de software, configuración y calidad.
- [[ISO-IEC 25010 - Calidad de sistemas y software]] / [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — calidad del producto (funcionalidad, fiabilidad, seguridad) y calidad en uso.
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]] — mantenimiento adaptativo y evolutivo que afecta a datos persistentes.

Fuentes canónicas externas (títulos y autores verificables; normas de pago o legales, consultar edición vigente):
- ISO/IEC 27001 — seguridad de la información, control de integridad, clasificación de datos y gestión de activos.
- Reglamento (UE) 2016/679 (GDPR) — Art. 5 (limitación de la finalidad, minimización, limitación del plazo de conservación), Art. 17 (derecho al olvido/supresión), Art. 32 (seguridad del tratamiento).
- NIST (SP 800-53, SP 800-88) — sanitización/borrado de medios y control de integridad.
- DAMA DMBOK (*Data Management Body of Knowledge*) — gobernanza de datos, ciclo de vida, calidad y metadatos.
- Ralph Kimball, *"The Data Warehouse Lifecycle Toolkit"* — ciclo de vida de datos en almacenes y archivado.
- Documentación de motores: restricciones SQL (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`), particionamiento por tiempo y borrado de particiones, políticas de retención.

## 3. Nivel de confianza: media-alta

Los conceptos técnicos (restricciones de integridad, ciclo de vida, borrado) están bien establecidos; la aplicación concreta depende de normativa local y sectorial (GDPR, HIPAA, LOPD, normativa financiera) que varía por jurisdicción, por lo que la nota debe remitir al asesoramiento legal correspondiente.

## 4. Elementos clave que debe contener la nota final

- Integridad: restricciones de entidad (clave primaria), referencial (claves foráneas, acciones ON DELETE/UPDATE), de dominio (CHECK, tipos, rangos), validación de entrada en capa de aplicación, unicidad, checksums/integridad de archivos, transacciones para atomicidad.
- Retención: calendario de retención por categoría de dato, obligaciones legales (plazos mínimos/máximos), legal hold (suspensión de borrado por litigio/auditoría), archivado (almacenamiento frío, inaccesible pero recuperable), anonimización/pseudonimización antes del borrado o reuso, borrado seguro (sanitización).
- Ciclo de vida: creación/ingesta, almacenamiento, uso/acceso, compartido, archivado, eliminación/destrucción; roles (dueño de datos, data steward, custodio); trazabilidad y auditoría (quién, qué, cuándo).
- Clasificación de datos: público, interno, confidencial, restringido; controles de acceso y cifrado asociados.
- Copias de seguridad y recuperación: frecuencia, retención de backups, punto de recuperación (RPO), tiempo de recuperación (RTO), pruebas de restauración.
- Cumplimiento legal: GDPR (derecho al olvido, portabilidad, limitación del plazo), sectorial (financiero, sanitario); responsabilidades y registros de tratamiento.
- Señales de alerta: datos huérfanos, restricciones desactivadas, backups sin probar, retención indefinida, falta de borrado de datos de usuarios dados de baja.

## 5. Posibles wikilinks internos a otras notas de la SEKB

- [[Transacciones y consistencia]] (atomicidad e integridad referencial)
- [[Bases de datos relacionales y no relacionales]] (restricciones por motor)
- [[MOC - Seguridad]] (clasificación, cifrado, control de acceso)
- [[Privacidad y minimización de datos]] (pendiente en MOC Seguridad)
- [[Registro seguro y respuesta a incidentes]] (auditoría, brechas de datos)
- [[Gestión de riesgos]] (impacto de pérdida o retención indebida)
- [[MOC - Datos y Persistencia]]
- [[MOC - Seguridad]]

## 6. Ejemplos prácticos aplicables

- SQL integridad: `CREATE TABLE orders (... FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE, email VARCHAR NOT NULL UNIQUE, total DECIMAL CHECK (total >= 0))`.
- Retención por tiempo: tabla particionada por mes (`orders_2026_01`, ...), `DROP PARTITION` o `DELETE FROM events WHERE created_at < now() - interval '90 days'` como job programado.
- GDPR derecho al olvido: script que anonimiza o borra datos de un `user_id` al recibir solicitud de supresión, salvo obligación legal de retención (facturas, contratos).
- Borrado seguro: `shred`/sobrescritura de medios, criptoborrado (destruir la clave de cifrado), políticas NIST SP 800-88.
- Clasificación y acceso: Row Level Security en PostgreSQL para aislar datos por cliente; cifrado de datos sensibles en reposo y tránsito.
- Backup: `pg_dump` diario + backup semanal completo, retención de backups 30 días, prueba de restauración trimestral.
- Archiving: mover filas antiguas a tabla de historial/almacenamiento frío (S3 Glacier, partición `orders_archive`) antes de eliminar de la tabla operativa.

## Alcance y cautelas

Esta síntesis se utiliza como base de la nota de conocimiento asociada (`02-conocimiento/practicas/Integridad, retención y ciclo de vida de datos.md`). No sustituye el asesoramiento legal ni la lectura íntegra de normas de pago y regulaciones aplicables. Las recomendaciones dependientes de producto o jurisdicción se presentan como ejemplos contextuales, no como reglas universales.
