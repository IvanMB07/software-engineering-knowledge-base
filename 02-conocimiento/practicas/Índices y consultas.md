---
tipo: practice
ambitos: [datos, bases-de-datos, rendimiento]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 9075-2 2023 - SQL Foundation]]"
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[PostgreSQL Documentation - Indexes and EXPLAIN]]"
---

# Índices y consultas

Objetivo

Diseñar índices y escribir consultas que recuperen los datos de forma eficiente, verificando con planes de ejecución que el gestor use los índices cuando sea rentable. La práctica consiste en elegir índices adecuados (B-tree, hash, invertido/full-text, geoespacial, columnas incluidas), escribir consultas eficientes y revisarlas periódicamente, entendiendo el trade-off: lecturas más rápidas a cambio de escrituras más lentas, almacenamiento extra y mantenimiento.

Cuándo aplicarla

- Cuando una consulta sobre una tabla grande es lenta y el plan de ejecución muestra un escaneo secuencial completo (seq scan).
- Cuando se filtran, ordenan o agrupan repetidamente por las mismas columnas.
- Cuando las lecturas superan con creces las escrituras y el coste de mantener índices está justificado.
- Cuando se necesita búsqueda de texto completo, geoespacial o de columnas incluidas para consultas resueltas solo desde el índice.

Cómo aplicarla

1. **Crear índices en las columnas usadas en WHERE, JOIN, ORDER BY y GROUP BY.** Preferir B-tree para igualdad y rangos (el índice por defecto), hash para igualdad exacta, invertido/full-text para búsqueda de texto y geoespacial para ubicaciones.
2. **Usar índices compuestos con el orden correcto de columnas.** El orden debe responder a los predicados y ordenaciones habituales: las columnas usadas con igualdad suelen preceder a las de rango u ordenación cuando ese patrón de consulta lo justifica. La selectividad influye en el coste estimado, pero no existe una regla universal de colocar siempre primero la columna más selectiva. Ejemplo: `CREATE INDEX idx_pedidos_cliente_fecha ON pedidos (cliente_id, fecha);` sirve para filtrar por `cliente_id` y por `cliente_id` + `fecha`, pero no suele usarse para consultas que solo filtran por `fecha`.
3. **Usar columnas incluidas / covering index** para consultas que solo leen columnas indexadas (index-only scan), sin tocar la tabla. Ejemplo: `CREATE INDEX idx_pedidos_estado_total ON pedidos (estado, total);`.
4. **Verificar con el plan de ejecución** (`EXPLAIN` / `EXPLAIN ANALYZE`) para distinguir escaneo secuencial de escaneo por índice (index scan, index-only scan).
5. **Escribir consultas SARGable:** evitar funciones sobre columnas indexadas en cláusulas WHERE (`WHERE YEAR(fecha) = 2026` impide usar el índice sobre `fecha`; usar `WHERE fecha >= '2026-01-01' AND fecha < '2027-01-01'`).
6. **Evitar el problema N+1:** no ejecutar una consulta por cada fila de un resultado anterior; resolver con JOIN o carga anticipada (eager loading / batch).
7. **Paginar por cursor/keyset en lugar de OFFSET profundo:** `WHERE id > :ultimo_id_visto ORDER BY id LIMIT N` escala mejor que `OFFSET 10000 LIMIT 20` en tablas grandes.
8. **No indexar cuando no compense:** tablas muy pequeñas o cargas dominadas por escrituras donde el coste de mantenimiento supera el beneficio. La cardinalidad por sí sola no determina si un índice compensa: evaluar distribución, selectividad, consultas y capacidades del motor. Los índices bitmap son específicos de determinados motores y cargas analíticas; no deben tratarse como una alternativa portable o habitual en todos los SGBD.
9. **Revisar periódicamente:** el acceso a los datos cambia con el volumen y los patrones de uso; reajustar índices y consultas según evolución.

Ejemplos prácticos:

**Índice compuesto para pedidos por cliente y fecha:**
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

Señales de que funciona

- Los planes de ejecución muestran index scan o index-only scan en lugar de seq scan para las consultas frecuentes.
- Los tiempos de respuesta de lecturas filtradas disminuyen sin degradar inaceptablemente las escrituras.
- El uso de disco por índices se mantiene controlado y el mantenimiento (REINDEX, vacúo) cabe en las ventanas disponibles.
- Desaparecen las consultas N+1 y las paginaciones OFFSET profundas en las rutas críticas.

## Enlaces

- [[Bases de datos relacionales y no relacionales]] (datos-002) — nota de esta misma ejecución; cada familia de almacén tiene sus propios índices y lenguaje de consulta.
- [[Transacciones y consistencia]] (datos-003) — nota de esta misma ejecución; bloqueos y aislamiento afectan lecturas indexadas y planes de ejecución.
- [[Replicación y particionamiento]] (datos-007) — nota futura; índices particionados y consultas sobre shards.
- [[Caché]] (datos-006) — nota futura; consultas frecuentes como candidatas a caché.
- [[Atributos de calidad y trade-offs]] — rendimiento de lectura vs coste de escritura y almacenamiento.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.
