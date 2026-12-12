---
tipo: architecture
ambitos: [datos, arquitectura, distribuidos]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[Brewer 2000 - Towards Robust Distributed Systems]]"
  - "[[DeCandia et al 2007 - Dynamo]]"
  - "[[Corbett et al 2012 - Spanner]]"
---

# Replicación y particionamiento

Contexto

Replicación y particionamiento son decisiones de arquitectura de datos distribuidos. La replicación copia datos en varios nodos para disponibilidad, tolerancia a fallos y escalado de lectura; el particionamiento (sharding) divide los datos entre nodos para distribuir almacenamiento y, según la clave y la carga, parte del trabajo de lectura/escritura. Ambas se combinan habitualmente (particiones, cada una replicada) y plantean trade-offs de consistencia, disponibilidad y latencia. CAP se refiere a las decisiones que aparecen durante una partición de red: para las operaciones afectadas, un sistema no puede mantener simultáneamente consistencia fuerte y disponibilidad total. PACELC amplía el análisis: durante una partición (P) se estudia el trade-off entre disponibilidad (A) y consistencia (C); cuando no hay partición (Else), entre latencia (L) y consistencia (C).

Estructura y componentes

Replicación: mantenimiento de copias de un mismo conjunto lógico de datos en múltiples nodos, con un mecanismo de propagación de cambios. En replicación asíncrona, las copias pueden diferir temporalmente por el retardo de propagación; la convergencia depende del protocolo y de la resolución de conflictos. Modelo más común: líder (primario) que acepta escrituras y seguidores (réplicas) que las consumen. Escrituras síncronas (esperan las confirmaciones definidas por la política de réplica o quorum antes de confirmar) o asíncronas (el cliente puede recibir confirmación antes de que todas las réplicas se actualicen). El failover requiere detección, elección/fencing del nuevo líder y controles contra split brain; no se deriva automáticamente de tener réplicas.

Particionamiento (sharding): división de un conjunto de datos en particiones (shards) distribuidas en varios nodos, según una clave de partición y un esquema de asignación (rango, hash o directorio). Cada partición es un subconjunto independiente de los datos; una consulta puede afectar a una partición o requerir scatter-gather entre varias.

Modelos de replicación: líder único, multi-líder, líderless/sin líder. Modo: síncrono vs asíncrono. Retardo de replicación (replication lag), lecturas obsoletas (stale reads), conmutación por fallo y recuperación del líder, split brain.

Clave de partición (shard key), estrategias por rango, por hash y por directorio. Particiones calientes y sesgo de datos (skew). Reequilibrado y resharding (migración de particiones). Consultas de una partición vs scatter-gather entre varias.

Transacciones y consistencia entre particiones y réplicas: transacciones de una partición vs multi-partición (2PC, sagas), niveles de consistencia, lecturas/escrituras según quorum.

Atributos de calidad

Disponibilidad y tolerancia a fallos (ISO/IEC 25010, fiabilidad): la replicación puede permitir que el sistema siga operando ante la caída de un nodo si existen réplicas utilizables, capacidad suficiente y un mecanismo de detección y failover correctamente configurado. Consistencia y corrección de datos: dependen del protocolo de replicación, el modelo de lectura/escritura, el quorum y las garantías ofrecidas por el motor. Eficiencia de desempeño: escalado de lectura mediante réplicas, escalado de escritura mediante particionamiento. Latencia: afectada por replicación síncrona y consultas scatter-gather entre particiones.

Decisiones y restricciones

Elegir modelo de replicación (líder único, multi-líder, líderless) según requisitos de escritura y lectura. Elegir modo síncrono o asíncrono según RPO, latencia, tolerancia al retardo y garantías de lectura/escritura requeridas; definir cuántas réplicas deben confirmar cada operación. Elegir clave de partición y esquema (rango/hash/directorio) para evitar particiones calientes y sesgo de datos. Planificar reequilibrado y resharding al añadir o quitar nodos. Definir niveles de consistencia y quorum de lectura/escritura. Prever conmutación por fallo y recuperación del líder, incluyendo mitigación de split brain.

Cuándo evitarla o reconsiderarla: conjuntos de datos pequeños que caben razonablemente en un único nodo; cargas dominadas por consultas globales que requieren JOINs entre particiones; o requisitos simultáneos de consistencia fuerte, baja latencia y alta disponibilidad que no puedan satisfacerse con el protocolo y la infraestructura disponibles. La consistencia fuerte no excluye por sí sola la replicación o el particionamiento, pero puede imponer costes de coordinación y latencia.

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
