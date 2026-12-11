# Research — Bases de datos relacionales y no relacionales (datos-002)

## Síntesis

Esta tecnología se divide en dos grandes familias: bases de datos relacionales (RDBMS), fundadas en el modelo relacional de Codd (1970), datos en tablas, lenguaje SQL (ISO/IEC 9075), esquema rígido y garantías ACID; y bases de datos no relacionales (NoSQL), que agrupan documento, clave-valor, columna ancha y grafo con esquema flexible y escalado horizontal. La distinción no es excluyente: políglotía, NewSQL y capas SQL sobre almacenes NoSQL son patrones habituales. Los hallazgos se apoyan en Codd, Date, Sadalage & Fowler (*NoSQL Distilled*), Kleppmann (*Designing Data-Intensive Applications*) y documentación oficial de gestores (PostgreSQL, MongoDB, Redis, Neo4j, Cassandra).

## Definición

**Bases de datos relacionales (RDBMS):** sistemas de gestión de datos basados en el modelo relacional, donde los datos se organizan en relaciones (tablas) de tuplas (filas) sobre atributos (columnas), se consultan mediante SQL y garantizan propiedades ACID en transacciones. Tienen esquema predefinido validado por el gestor y escalan principalmente de forma vertical (más recursos a un solo nodo), con réplicas de lectura para escala de consultas.

**Bases de datos no relacionales (NoSQL):** almacenes que no se basan en el modelo relacional ni en SQL como idioma principal. Se agrupan en familias según su modelo de datos:

- **Documento**: documentos semiestructurados (JSON/BSON) con esquema flexible. Útiles para catálogos, perfiles y contenidos de atributos variables.
- **Clave-valor**: pares clave → valor, lecturas y escrituras masivas por clave. Útiles para sesiones, caché y contadores.
- **Columna ancha (wide-column)**: datos organizados por familias de columnas, optimizados para escritura masiva y lecturas por rangos de filas. Útiles para series de tiempo y analítica ligera.
- **Grafo**: nodos y relaciones como ciudadanos de primera clase. Útiles para redes sociales, detección de fraude y recomendación.

NoSQL suele priorizar escalado horizontal y modelos de consistencia eventual o ajustable (BASE), aunque los gestores modernos ya admiten transacciones ACID dentro de límites definidos (p. ej. documento único en MongoDB, transacciones multi-documento desde la versión 4.0).

## Fuentes autorizadas

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — diseño de software y fundamentos (almacenamiento y acceso a datos dentro del diseño). Nota: sección exacta no re-verificada contra el texto completo de v4.0.
- Codd, E. F. (1970). "A Relational Model of Data for Large Shared Data Banks". *Communications of the ACM*, 13(6), 377-387.
- Date, C. J. *An Introduction to Database Systems*. Fundamentos relacionales, SQL, esquema, ACID.
- ISO/IEC 9075 (SQL) — estándar del lenguaje de consulta relacional y semántica de transacciones (COMMIT/ROLLBACK, niveles de aislamiento).
- Sadalage, P. & Fowler, M. *NoSQL Distilled* (2012). Taxonomía de almacenes NoSQL y cuándo usar cada uno.
- Kleppmann, M. *Designing Data-Intensive Applications* (2017). Modelos de datos, escalado, consistencia y comparativa RDBMS/NoSQL.
- Documentación oficial: PostgreSQL (SQL relacional), MongoDB (documento), Redis (clave-valor), Neo4j (grafo), Apache Cassandra (columna ancha). Véase nota de cautelas más abajo.

**Pendiente de registrar en `03-fuentes/`:** Codd 1970; Date; ISO/IEC 9075; Sadalage & Fowler 2012; Kleppmann 2017; documentación oficial de gestores. Las wikilinks `[[...]]` solo se aplican a notas source ya existentes.

## Nivel de confianza: alta

Alta en la taxonomía RDBMS/NoSQL, las cuatro familias NoSQL, esquema rígido vs flexible, escalado vertical vs horizontal y ACID vs consistencia eventual. Media en afirmaciones de versión y capacidad de productos concretos (MongoDB 4.0+, comportamiento de optimizadores) y en la asignación de secciones exactas de SWEBOK v4.0.

## Elementos clave que debe contener la nota final

- Definición de RDBMS y NoSQL con sus características distintivas (modelo, lenguaje, esquema, transacciones, escalado).
- Las cuatro familias NoSQL con ejemplo de uso típico cada una.
- Esquema rígido (relacional) vs esquema flexible/dinámico (NoSQL) y el impacto en evolucibilidad.
- Escalado vertical (RDBMS típico) vs horizontal (NoSQL típico, sharding/particionamiento).
- Modelo de consistencia: ACID fuerte vs eventual/ajustable (BASE); relación con el teorema CAP.
- Transacciones en NoSQL modernos (alcance: documento único vs multi-documento).
- No es una decisión binaria: políglota persistencia, NewSQL, capas SQL sobre NoSQL, búsqueda especializada (Elasticsearch) junto a almacén principal.
- Cuándo elegir cada familia: criterios de decisión (estructura de datos, volumen, concurrencia, consistencia requerida, patrones de consulta).
- Riesgos: usar NoSQL solo por moda, forzar relaciones en almacén de documentos, descartar transacciones cuando las necesita el dominio.

## Posibles wikilinks internos

- [[Modelado de datos]] (datos-001) — nota previa de esta misma ejecución; el modelo lógico/físico se materializa en una de estas tecnologías.
- [[Transacciones y consistencia]] (datos-003) — nota futura; ACID, niveles de aislamiento y consistencia eventual.
- [[Índices y consultas]] (datos-004) — nota futura; acceso eficiente en cada familia de almacén.
- [[Caché]] (datos-006) — nota futura; clave-valor como capa de caché.
- [[Replicación y particionamiento]] (datos-007) — nota futura; escalado horizontal y sharding.
- [[Atributos de calidad y trade-offs]] — escalabilidad, consistencia y rendimiento como atributos que impulsan la elección.
- [[Monolitos y sistemas distribuidos]] / [[Microservicios]] — contexto arquitectónico donde aparece la políglotía.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.

## Ejemplos prácticos

**Relacional (PostgreSQL) — transferencia bancaria con ACID:**
```sql
BEGIN;
UPDATE cuenta SET saldo = saldo - 100.00 WHERE cuenta_id = 'A';
UPDATE cuenta SET saldo = saldo + 100.00 WHERE cuenta_id = 'B';
COMMIT;  -- si falla cualquiera de los dos UPDATE, ROLLBACK deshace ambos
```

**Documento (MongoDB) — producto con atributos variables:**
```json
{
  "_id": "prod-42",
  "nombre": "Auriculares inalámbricos",
  "categoria": "audio",
  "atributos": { "color": "negro", "conectividad": "bluetooth 5.2", "horas_bateria": 30 }
}
```
No es necesario añadir columnas para cada posible atributo al esquema.

**Clave-valor (Redis) — sesión de usuario con expiración:**
```
SET sesion:abc123 '{"user_id":42,"rol":"cliente"}' EX 1800   -- expira en 30 minutos
```

**Grafo (Cypher/Neo4j) — amigos de segundo grado:**
```cypher
MATCH (u:Usuario {id: 42})-[:AMIGO]->(amigo)-[:AMIGO]->(foaf)
WHERE NOT (u)-[:AMIGO]->(foaf) AND u <> foaf
RETURN foaf.nombre AS sugerencia
```

**Políglotía en una tienda online:** catálogo de productos en PostgreSQL, carrito de compra en Redis, búsqueda de productos en Elasticsearch, red de recomendación de productos en Neo4j.

## Alcance y cautelas

Esta investigación es una visión general comparativa, no un tutorial de ningún gestor. Las capacidades de los productos (transacciones multi-documento, índices, lenguaje de consulta) evolucionan rápido y deben verificarse contra la versión concreta en uso. No se trata de NewSQL, bases de datos en columna para analítica masiva (OLAP), data lakes ni almacenes de objetos (S3) en detalle; quedan fuera del alcance de la nota datos-002 salvo mención breve como alternativas adjacentes.