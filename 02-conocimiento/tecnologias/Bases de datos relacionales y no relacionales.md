---
tipo: technology
ambitos: [datos, bases-de-datos, tecnologias]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Codd 1970 - A Relational Model of Data for Large Shared Data Banks]]"
  - "[[ISO-IEC 9075-2 2023 - SQL Foundation]]"
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[DeCandia et al 2007 - Dynamo]]"
  - "[[Corbett et al 2012 - Spanner]]"
---


# Bases de datos relacionales y no relacionales

Qué es

**Bases de datos relacionales (RDBMS):** sistemas que representan los datos mediante relaciones y ofrecen un modelo declarativo para consultarlos y modificarlos. Los motores SQL suelen proporcionar transacciones y restricciones de integridad; el nivel de aislamiento, la durabilidad y las garantías concretas dependen del motor, su configuración y el tipo de almacenamiento. El esquema puede declararse y hacerse cumplir mediante el gestor, aunque existen mecanismos de evolución y flexibilidad.

**Bases de datos no relacionales (NoSQL):** conjunto heterogéneo de almacenes cuyo modelo principal no es el relacional clásico. La etiqueta no determina por sí sola el lenguaje de consulta, el esquema, las garantías transaccionales ni la consistencia. Se suelen distinguir estas familias según su modelo de datos:

- **Documento**: documentos semiestructurados (JSON/BSON) con esquema flexible y posibilidad de validación de estructura. Útiles para catálogos, perfiles y contenidos de atributos variables.
- **Clave-valor**: pares clave → valor, lecturas y escrituras masivas por clave. Útiles para sesiones, caché y contadores.
- **Columna ancha (wide-column)**: datos organizados por familias de columnas, optimizados para escritura masiva y lecturas por rangos de filas. Útiles para series de tiempo y analítica ligera.
- **Grafo**: nodos y relaciones como ciudadanos de primera clase. Útiles para redes sociales, detección de fraude y recomendación.

La distinción no es excluyente: una solución puede combinar varios almacenes (persistencia políglota), y algunos motores no relacionales ofrecen transacciones ACID, consultas declarativas o consistencia fuerte dentro de límites definidos. El escalado horizontal y la consistencia eventual son opciones de diseño presentes en algunos sistemas, no propiedades universales de NoSQL.

Usos

- RDBMS: datos con relaciones estructuradas, restricciones referenciales y transacciones que requieren garantías de aislamiento y consistencia definidas por el motor. También puede utilizarse para esquemas que evolucionan.
- Documento: catálogos, perfiles y contenidos con atributos variables, cuando el modelo documental y las consultas encajen con el dominio; la flexibilidad de esquema no implica ausencia de validación.
- Clave-valor: sesiones de usuario, caché y contadores de alto volumen por clave.
- Columna ancha: cargas distribuidas con grandes volúmenes de escritura y consultas diseñadas alrededor de claves de partición y rangos; la idoneidad para series temporales depende del motor y del patrón de acceso.
- Grafo: redes sociales, detección de fraude y sistemas de recomendación donde las relaciones son centrales.

La elección no es binaria y depende de criterios como estructura de datos, volumen, concurrencia, consistencia requerida y patrones de consulta.

Versiones relevantes

- ISO/IEC 9075: estándar del lenguaje SQL y semántica de transacciones (COMMIT/ROLLBACK, niveles de aislamiento).
- Las capacidades de cada gestor (transacciones, índices, lenguaje de consulta y niveles de consistencia) dependen del producto y de su versión; deben contrastarse con la documentación oficial antes de tomar decisiones.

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
- [[MOC - Datos y Persistencia]]
