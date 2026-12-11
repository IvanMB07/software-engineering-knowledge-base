---
tipo: technology
ambitos: [datos, persistencia, tecnologia]
estado: draft
version: ""
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - Codd, E. F. (1970). "A Relational Model of Data for Large Shared Data Banks". Communications of the ACM, 13(6), 377-387.
  - Date, C. J. An Introduction to Database Systems.
  - ISO/IEC 9075 (SQL).
  - Sadalage, P. & Fowler, M. NoSQL Distilled (2012).
  - Kleppmann, M. Designing Data-Intensive Applications (2017).
  - Documentación oficial: PostgreSQL, MongoDB, Redis, Neo4j, Apache Cassandra.
---

# Bases de datos relacionales y no relacionales

Qué es

**Bases de datos relacionales (RDBMS):** sistemas de gestión de datos basados en el modelo relacional de Codd (1970), donde los datos se organizan en relaciones (tablas) de tuplas (filas) sobre atributos (columnas), se consultan con SQL (ISO/IEC 9075) y garantizan propiedades ACID en transacciones. Tienen esquema predefinido validado por el gestor y escalan principalmente de forma vertical, con réplicas de lectura para escala de consultas.

**Bases de datos no relacionales (NoSQL):** almacenes que no se basan en el modelo relacional ni en SQL como idioma principal. Se agrupan en cuatro familias según su modelo de datos:

- **Documento**: documentos semiestructurados (JSON/BSON) con esquema flexible. Útiles para catálogos, perfiles y contenidos de atributos variables.
- **Clave-valor**: pares clave → valor, lecturas y escrituras masivas por clave. Útiles para sesiones, caché y contadores.
- **Columna ancha (wide-column)**: datos organizados por familias de columnas, optimizados para escritura masiva y lecturas por rangos de filas. Útiles para series de tiempo y analítica ligera.
- **Grafo**: nodos y relaciones como ciudadanos de primera clase. Útiles para redes sociales, detección de fraude y recomendación.

La distinción no es excluyente: políglotía, NewSQL y capas SQL sobre almacenes NoSQL son patrones habituales. NoSQL suele priorizar escalado horizontal y consistencia eventual o ajustable (BASE), aunque los gestores modernos ya admiten transacciones ACID dentro de límites definidos.

Usos

- RDBMS: datos con integridad crítica y relaciones estructuradas (por ejemplo, transferencias bancarias), esquema estable y consistencia fuerte.
- Documento: catálogos, perfiles de usuario y contenidos cuyos atributos varían, sin necesidad de esquemas predefinidos.
- Clave-valor: sesiones de usuario, caché y contadores de alto volumen por clave.
- Columna ancha: series de tiempo y analítica ligera con escritura masiva y lecturas por rangos.
- Grafo: redes sociales, detección de fraude y sistemas de recomendación donde las relaciones son centrales.

La elección no es binaria y depende de criterios como estructura de datos, volumen, concurrencia, consistencia requerida y patrones de consulta.

Versiones relevantes

- ISO/IEC 9075: estándar del lenguaje SQL y semántica de transacciones (COMMIT/ROLLBACK, niveles de aislamiento).
- MongoDB: transacciones de documento único desde el inicio y transacciones multi-documento desde la versión 4.0.
- Las capacidades de los gestores (transacciones, índices, lenguaje de consulta) evolucionan rápido; deben verificarse contra la versión concreta en uso (PostgreSQL, MongoDB, Redis, Neo4j, Apache Cassandra).

Integración

El modelo lógico/físico del modelado de datos se materializa en una de estas tecnologías. Los patrones habituales combinan varias: políglota persistencia (cada pieza usa el almacén más adecuado), capas SQL sobre almacenes NoSQL, NewSQL y búsqueda especializada (por ejemplo, Elasticsearch) junto al almacén principal. La clave-valor sirve a menudo como capa de caché. Véase también [[Modelado de datos]].

Alternativas

No es una decisión entre una sola familia: RDBMS, NoSQL (documento, clave-valor, columna ancha, grafo), políglota persistencia, NewSQL y capas SQL sobre NoSQL. Quedan fuera del alcance de esta nota, como alternativas adjacentes, las bases de datos en columna para analítica masiva (OLAP), los data lakes y los almacenes de objetos (S3).

## Enlaces

- [[Modelado de datos]]
- [[Transacciones y consistencia]]
- [[Índices y consultas]]
- [[Caché]]
- [[Replicación y particionamiento]]
- [[Atributos de calidad y trade-offs]]
- [[Monolitos y sistemas distribuidos]]
- [[Microservicios]]
- [[01-mapas/MOC - Datos y Persistencia]]
