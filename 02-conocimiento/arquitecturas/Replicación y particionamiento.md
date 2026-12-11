---
tipo: architecture
ambitos: [datos, arquitectura, distribuidos]
estado: draft
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[IEEE 1471 - Arquitectura de sistemas]]
  - [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
  - [[ISO-IEC 25010 - Calidad de sistemas y software]]
  - [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
  - Martin Kleppmann, "Designing Data-Intensive Applications" (O'Reilly, 2017) — cap. 5 y 6
  - Eric Brewer, "Towards Robust Distributed Systems" (PODC 2000) — teorema CAP; PACELC
  - Amazon, "Dynamo: Amazon's Highly Available Key-value Store" (SOSP 2007)
  - Google, "Spanner: Google's Globally Distributed Database" (OSDI 2012)
  - Documentación oficial: PostgreSQL, MongoDB, Redis, Cassandra, Elasticsearch, MySQL
---

# Replicación y particionamiento

Contexto

Replicación y particionamiento son decisiones de arquitectura de datos distribuidos. La replicación copia datos en varios nodos para disponibilidad, tolerancia a fallos y escalado de lectura; el particionamiento (sharding) divide los datos entre nodos para escalado de escritura y almacenamiento. Ambas se combinan habitualmente (particiones, cada una replicada) y plantean trade-offs de consistencia, disponibilidad y latencia (CAP/PACELC).

Estructura y componentes

Replicación: mantenimiento de copias idénticas (o casi idénticas) de un conjunto de datos en múltiples nodos, con un mecanismo de propagación de cambios. Modelo más común: líder (primario) que acepta escrituras y seguidores (réplicas) que las consumen. Escrituras síncronas (aguarda confirmación de réplicas antes de confirmar) o asíncronas (retardo de replicación). Incluye conmutación por fallo (failover) cuando el líder cae.

Particionamiento (sharding): división de un conjunto de datos en particiones (shards) distribuidas en varios nodos, según una clave de partición y un esquema de asignación (rango, hash o directorio). Cada partición es un subconjunto independiente de los datos; una consulta puede afectar a una partición o requerir scatter-gather entre varias.

Modelos de replicación: líder único, multi-líder, líderless/sin líder. Modo: síncrono vs asíncrono. Retardo de replicación (replication lag), lecturas obsoletas (stale reads), conmutación por fallo y recuperación del líder, split brain.

Clave de partición (shard key), estrategias por rango, por hash y por directorio. Particiones calientes y sesgo de datos (skew). Reequilibrado y resharding (migración de particiones). Consultas de una partición vs scatter-gather entre varias.

Transacciones y consistencia entre particiones y réplicas: transacciones de una partición vs multi-partición (2PC, sagas), niveles de consistencia, lecturas/escrituras según quorum.

Atributos de calidad

Disponibilidad y tolerancia a fallos (ISO/IEC 25010 fiabilidad): la replicación permite seguir operando ante caída de un nodo. Consistencia y correción de datos: afectada por el modo de replicación y el nivel de quorum. Eficiencia de desempeño: escalado de lectura mediante réplicas, escalado de escritura mediante particionamiento. Latencia: afectada por replicación síncrona y consultas scatter-gather entre particiones.

Decisiones y restricciones

Elegir modelo de replicación (líder único, multi-líder, líderless) según requisitos de escritura y lectura. Elegir modo síncrono o asíncrono según tolerancia al retardo de replicación y necesidad de consistencia fuerte. Elegir clave de partición y esquema (rango/hash/directorio) para evitar particiones calientes y sesgo de datos. Planificar reequilibrado y resharding al añadir o quitar nodos. Definir niveles de consistencia y quorum de lectura/escritura. Prever conmutación por fallo y recuperación del líder, incluyendo mitigación de split brain.

Cuándo NO usar: conjuntos de datos pequeños o de un solo nodo (complejidad innecesaria), consultas que requieren JOINs globales frecuentes, consistencia fuerte inmediata como requisito ineludible con latencia baja.

## Enlaces

- [[Transacciones y consistencia]]
- [[Resiliencia y tolerancia a fallos]]
- [[Monolitos y sistemas distribuidos]]
- [[Microservicios]]
- [[Eventos y mensajería]]
- [[Bases de datos relacionales y no relacionales]]
- [[Integridad, retención y ciclo de vida de datos]]
- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Datos y Persistencia]]
