# Research — Replicación y particionamiento

## Síntesis

Replicación y particionamiento son decisiones de arquitectura de datos distribuidos: la replicación copia datos en varios nodos para disponibilidad, tolerancia a fallos y escalado de lectura; el particionamiento (sharding) divide los datos entre nodos para escalado de escritura y almacenamiento. Ambas se combinan habitualmente (particiones, cada una replicada) y plantean trade-offs de consistencia, disponibilidad y latencia (CAP/PACELC).

## 1. Definición clara y precisa

**Replicación** es el mantenimiento de copias idénticas (o casi idénticas) de un conjunto de datos en múltiples nodos, con un mecanismo de propagación de cambios. Modelo más común: líder (primario) que acepta escrituras y seguidores (réplicas) que las consumen; escrituras pueden ser síncronas (aguarda confirmación de réplicas antes de confirmar) o asíncronas (retardo de replicación). Incluye conmutación por fallo (failover) cuando el líder cae.

**Particionamiento** (sharding) es la división de un conjunto de datos en particiones (shards) distribuidas en varios nodos, según una clave de partición y un esquema de asignación (rango, hash o directorio). Cada partición es un subconjunto independiente de los datos; una consulta puede afectar a una partición o requerir scatter-gather entre varias.

## 2. Fuentes autorizadas

Fuentes del repositorio (03-fuentes):
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — arquitectura de software y sistemas distribuidos.
- [[IEEE 1471 - Arquitectura de sistemas]] / [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]] — vistas de despliegue y de datos, topología física y mapeo a hardware/red.
- [[ISO-IEC 25010 - Calidad de sistemas y software]] / [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — fiabilidad (disponibilidad, tolerancia a fallos) y eficiencia de desempeño.

Fuentes canónicas externas (títulos y autores verificables; documentos de pago o de proveedor, consultar edición vigente):
- Martin Kleppmann, *"Designing Data-Intensive Applications"* (O'Reilly, 2017) — cap. 5 (Replicación) y cap. 6 (Particionamiento): líder/seguidor, multi-líder, sin líder, consistencia, particionado por rango/hash/directorio, reequilibrado.
- Eric Brewer, "Towards Robust Distributed Systems" (PODC 2000) — teorema CAP; posteriormente PACELC.
- Amazon, *"Dynamo: Amazon's Highly Available Key-value Store"* (SOSP 2007) — replicación líderless, quorum, consistencia eventual.
- Google, *"Spanner: Google's Globally Distributed Database"* (OSDI 2012) — replicación síncrona global, TrueTime, consistencia externa.
- Documentación oficial: PostgreSQL (streaming/logical replication), MongoDB (sharding, shard key, config servers, mongos), Redis (replicación), Cassandra (partition key, consistent hashing, snitch), Elasticsearch (shards y réplicas), MySQL (replicación).

## 3. Nivel de confianza: alta

Temas centrales de los sistemas distribuidos, bien documentados en la literatura canónica (DDIA, Dynamo, Spanner) y en la documentación de motores líderes. Los detalles de configuración (clave de partición, nivel de consistencia, quorum) dependen del motor y del caso de uso.

## 4. Elementos clave que debe contener la nota final

- Replicación: modelos (líder único, multi-líder, líderless/sin líder), modo (síncrono vs asíncrono), retardo de replicación (replication lag), lecturas obsoletas (stale reads), conmutación por fallo (failover) y recuperación del líder, split brain.
- Particionamiento: clave de partición (shard key), estrategias (por rango, por hash, por directorio), particiones calientes / sesgo de datos (skew), reequilibrado y resharding (migración de particiones), consultas de una partición vs scatter-gather.
- Transacciones y consistencia entre particiones y réplicas: transacciones de una partición vs multi-partición (2PC, sagas), niveles de consistencia, lecturas/escrituras según quorum.
- Trade-offs: CAP (consistencia, disponibilidad, tolerancia a particiones de red) y PACELC; latencia vs consistencia; throughput vs complejidad operativa.
- Operatividad: añadir/quitar nodos, rebalanceo, backups por partición/réplica, monitoreo de retardo de replicación y distribución de datos.
- Cuándo NO usar: conjuntos de datos pequeños o de un solo nodo (complejidad innecesaria), consultas que requieren JOINs globales frecuentes, consistencia fuerte inmediata como requisito ineludible con latencia baja.

## 5. Posibles wikilinks internos a otras notas de la SEKB

- [[Transacciones y consistencia]] (consistencia entre réplicas y particiones)
- [[Resiliencia y tolerancia a fallos]] (disponibilidad, failover)
- [[Monolitos y sistemas distribuidos]] (cuando distribuir datos)
- [[Microservicios]] (base de datos por servicio, replicación)
- [[Eventos y mensajería]] (propagación de cambios, CDC)
- [[Bases de datos relacionales y no relacionales]] (motores que soportan replicación/particionamiento)
- [[Integridad, retención y ciclo de vida de datos]] (backups y borrado entre réplicas)
- [[MOC - Arquitectura]]
- [[MOC - Datos y Persistencia]]

## 6. Ejemplos prácticos aplicables

- PostgreSQL: replicación en streaming (líder → seguidores, síncrona con `synchronous_standby_names` o asíncrona por defecto); conmutación manual o con Patroni/repmgr.
- MongoDB: sharding con `sh.shardCollection("db.coll", { customer_id: 1 })` (rango) o clave hash; réplica set por shard para redundancia.
- Cassandra: `PRIMARY KEY (partition_key, clustering_columns)`; particionado por hash consistente; Snitch y replicación por keyspace (`NetworkTopologyStrategy`, factor de replicación).
- Elasticsearch: índice dividido en `number_of_shards` primarios y `number_of_replicas` copias; consulta scatter-gather entre shards.
- Redis: replicación líder → réplicas (`REPLICAOF`), escalado de lectura en réplicas; escritura solo en líder.
- Ejemplo de clave de partición mala vs buena: `order_date` genera partición caliente en el día actual; `customer_id` distribuye la carga mejor pero dificulta consultas globales por fecha.

## Alcance y cautelas

Esta síntesis se utiliza como base de la nota de conocimiento asociada (`02-conocimiento/arquitecturas/Replicación y particionamiento.md`). No sustituye la lectura íntegra de normas de pago ni documentación oficial del motor elegido. Las recomendaciones dependientes de producto o proveedor se presentan como ejemplos contextuales, no como reglas universales.
