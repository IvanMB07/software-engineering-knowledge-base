# Research — Índices y consultas (datos-004)

## Síntesis

Los índices son estructuras de acceso adicionales que permiten localizar filas sin escanear toda la tabla, y las consultas son el lenguaje mediante el cual se recuperan y manipulan esos datos (SQL en gestores relacionales; lenguajes propios en NoSQL). La práctica consiste en elegir índices adecuados (B-tree, hash, invertido/full-text, geoespacial, columnas incluidas), escribir consultas eficientes y verificarlas con planes de ejecución (EXPLAIN/ANALYZE), entendiendo el trade-off: lecturas más rápidas a cambio de escrituras más lentas, almacenamiento extra y mantenimiento. Los hallazgos se apoyan en Silberschatz et al. (*Database System Concepts*), ISO/IEC 9075 (SQL), documentación oficial de PostgreSQL/MySQL/MongoDB y Kleppmann (*Designing Data-Intensive Applications*).

## Definición

**Índice**: estructura de datos asociada a una tabla o colección que ordena una copia de uno o más columnas para acelerar búsquedas, ordenados y agrupaciones, sin alterar los datos originales. El gestor lo mantiene automáticamente al insertar, actualizar o borrar filas.

**Consulta**: petición formulada al gestor de datos para recuperar, insertar, actualizar o eliminar datos (en SQL: SELECT/INSERT/UPDATE/DELETE). Una consulta eficiente usa índices cuando el optimizador lo considera rentable según selectividad y estadísticas; de lo contrario hace un escaneo secuencial completo de la tabla.

Práctica asociada: diseñar índices y consultas de forma conjunta, medir con planes de ejecución, y revisar periódicamente porque el acceso a los datos cambia con el volumen y los patrones de uso.

## Fuentes autorizadas

- Silberschatz, A., Korth, H. & Sudarshan, S. *Database System Concepts*. Estructuras de índice (B-tree, hash, bitmap), procesamiento de consultas y optimizador.
- ISO/IEC 9075 (SQL) — lenguaje de consulta y definición de índices (CREATE INDEX).
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — diseño y operación de software; acceso eficiente a datos. Nota: sección exacta no re-verificada contra el texto completo de v4.0.
- Kleppmann, M. *Designing Data-Intensive Applications* (2017). Estructuras de índice (B-tree, LSM-tree, invertido, espacial), planes de ejecución y trade-offs de escritura.
- Documentación oficial: PostgreSQL (CREATE INDEX, EXPLAIN/ANALYZE, índices GIN/GiST/BRIN), MySQL (índices B-tree, covering indexes), MongoDB (índices de campo, compuesto, texto, geoespacial).

**Pendiente de registrar en `03-fuentes/`:** Silberschatz et al.; ISO/IEC 9075; Kleppmann 2017; documentación oficial de gestores. Las wikilinks `[[...]]` solo se aplican a notas source ya existentes.

## Nivel de confianza: alta

Alta en fundamentos de índices B-tree, planes de ejecución, columnas compuestas y el trade-off lectura/escritura. Media en detalles de optimizadores y tipos de índice de productos concretos (GIN, BRIN, LSM-tree) sin verificación contra versiones específicas, y en la asignación de secciones de SWEBOK v4.0.

## Elementos clave que debe contener la nota final

- Tipos de índice y cuándo usar cada uno: B-tree (igualdad y rangos, el por defecto), hash (igualdad exacta), invertido/full-text (búsqueda de texto), geoespacial (ubicaciones), columnas incluidas / covering index (consultas resueltas solo con el índice).
- Índice cluster vs no cluster: el cluster determina el orden físico de las filas; generalmente uno solo por tabla.
- Índices compuestos: orden de las columnas importa (columna más selectiva/restrictiva primero para prefijos de consulta).
- Costo de los índices: lecturas rápidas, escrituras más lentas (cada índice se actualiza en INSERT/UPDATE/DELETE), almacenamiento adicional y tiempo de mantenimiento (REINDEX, vacúo).
- Plan de ejecución: EXPLAIN/ANALYZE para distinguir escaneo secuencial (seq scan) de escaneo por índice (index scan, index-only scan).
- Selectividad y cardinalidad: índice útil cuando filtra una fracción pequeña de filas; poco útil en columnas con muy pocos valores distintos (género, estado booleano) salvo índices parciales o bitmap.
- Consultas SARGable: evitar funciones sobre columnas indexadas en cláusulas WHERE (`WHERE YEAR(fecha) = 2026` impide usar índice sobre `fecha`; usar `fecha >= '2026-01-01' AND fecha < '2027-01-01'`).
- N+1 problem: ejecutar una consulta por cada fila de un resultado anterior; resolver con JOIN o carga anticipada (eager loading/batch).
- Paginación: OFFSET/LIMIT se degrada en páginas profundas; preferir paginación por cursor/keyset (`WHERE id > ? ORDER BY id LIMIT N`).
- Cuándo no indexar: tablas muy pequeñas, columnas con baja cardinalidad sin filtro selectivo, tablas con escritura masiva y pocas lecturas.

## Posibles wikilinks internos

- [[Bases de datos relacionales y no relacionales]] (datos-002) — nota de esta misma ejecución; cada familia de almacén tiene sus propios índices y lenguaje de consulta.
- [[Transacciones y consistencia]] (datos-003) — nota de esta misma ejecución; bloqueos y aislamiento afectan lecturas indexadas y planes de ejecución.
- [[Replicación y particionamiento]] (datos-007) — nota futura; índices particionados y consultas sobre shards.
- [[Caché]] (datos-006) — nota futura; consultas frecuentes como candidatas a caché.
- [[Atributos de calidad y trade-offs]] — rendimiento de lectura vs coste de escritura y almacenamiento.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.

## Ejemplos prácticos

**Índice compuesto para consultas frecuentes de pedidos por cliente y fecha:**
```sql
CREATE INDEX idx_pedidos_cliente_fecha ON pedidos (cliente_id, fecha);
-- Útil para:
SELECT * FROM pedidos WHERE cliente_id = 'x';
SELECT * FROM pedidos WHERE cliente_id = 'x' AND fecha >= '2026-01-01';
-- NO suele usarse para consultas que solo filtran por fecha (fecha no es prefijo del índice)
```

**Covering index (consulta resuelta solo con el índice):**
```sql
CREATE INDEX idx_pedidos_estado_total ON pedidos (estado, total);
-- SELECT estado, SUM(total) FROM pedidos WHERE estado = 'pagado'
-- puede leerse enteramente del índice sin tocar la tabla (index-only scan)
```

**Plan de ejecución para detectar escaneo secuencial:**
```sql
EXPLAIN ANALYZE SELECT * FROM pedidos WHERE cliente_id = 'x';
-- "Seq Scan on pedidos" → faltante de índice o selectividad baja
-- "Index Scan using idx_pedidos_cliente_fecha" → índice usado
```

**Consulta SARGable:**
```sql
-- Evitar: función sobre columna indexada impide usar índice
WHERE YEAR(fecha_creacion) = 2026

-- Preferir: comparación directa sobre la columna
WHERE fecha_creacion >= '2026-01-01' AND fecha_creacion < '2027-01-01'
```

**Paginación por cursor (keyset) en lugar de OFFSET profundo:**
```sql
SELECT id, titulo FROM articulos
WHERE id > :ultimo_id_visto
ORDER BY id
LIMIT 20;
-- Scales mejor que OFFSET 10000 LIMIT 20 en tablas grandes
```

**Índice de texto completo (PostgreSQL GIN):**
```sql
CREATE INDEX idx_productos_busqueda ON productos USING GIN (to_tsvector('espanol', nombre || ' ' || descripcion));
SELECT * FROM productos WHERE to_tsquery('espanol', 'auriculares') @@ to_tsvector('espanol', nombre || ' ' || descripcion);
```

**Problema N+1 (antipatrón):**
```python
# Mal: 1 consulta para traer 100 pedidos + 1 consulta por pedido para su cliente
for pedido in pedidos:
    cliente = consulta_cliente(pedido.cliente_id)   # 100 consultas extra

# Bien: una consulta con JOIN carga clientes y pedidos juntos
```

## Alcance y cautelas

Esta investigación cubre el acceso a datos en gestores relacionales como caso principal y menciona brevemente tipos de índice de NoSQL (texto, geoespacial). No cubre tuning de optimizador de un producto concreto, particionamiento de índices, columnas computadas indexadas, ni estrategias de reindexado en producción sin ventanas de mantenimiento. Los planes de ejecución (EXPLAIN) varían en formato y comportamiento por gestor y versión; los ejemplos son de PostgreSQL y deben adaptarse. Las citas a libros no incluyen citas de página porque no se re-leyeron los textos para esta ejecución.