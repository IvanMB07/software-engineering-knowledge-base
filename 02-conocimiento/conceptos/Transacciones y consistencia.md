---
tipo: concept
ambitos: [datos, calidad]
estado: draft
fuentes:
  - "Gray, J. & Reuter, A. Transaction Processing: Concepts and Techniques (1993). Definición canónica de ACID y modelos de transacción."
  - "ISO/IEC 9075 (SQL). Sentencias COMMIT/ROLLBACK, START TRANSACTION y los cuatro niveles de aislamiento SQL con sus fenómenos asociados."
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]] — consistencia como atributo de calidad relacionado con integridad y corrección de datos."
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — consistencia como atributo de calidad relacionado con integridad y corrección de datos."
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]] — ingeniería de software y calidad; datos y transacciones dentro del diseño/operación. Nota: sección exacta no re-verificada contra el texto completo de v4.0."
  - "Brewer, E. A. (2000). \"Towards Robust Distributed Systems\". PODC 2000. Teorema CAP."
  - "Kleppmann, M. Designing Data-Intensive Applications (2017). Niveles de aislamiento, fenómenos de concurrencia, consistencia eventual, sistemas distribuidos y sagas."
  - "Pritchett, D. (eBay). \"BASE: An ACID alternative\" (2008). Modelo Basically Available, Soft state, Eventual consistency."
---

# Transacciones y consistencia

> Una transacción es una unidad de trabajo que agrupa operaciones de lectura y escritura sobre datos y garantiza que el sistema pase de un estado consistente a otro consistente, incluso si fallan operaciones intermedias. La consistencia es la propiedad de que los datos observables cumplen siempre las reglas de integridad definidas; en sistemas distribuidos aparece con modelos de consistencia (fuerte, secuencial, eventual) y el teorema CAP de Brewer.

## Contexto

Las aplicaciones escriben y leen datos de forma concurrente, y las operaciones pueden fallar a mitad de camino (errores de red, fallos de disco, restricciones violadas). Sin una unidad de trabajo que agrupe esas operaciones, el sistema puede quedar en un estado intermedio inválido: dinero debitado de una cuenta pero no acreditado en la otra, pedidos creados sin stock reservado, lecturas de datos parcialmente actualizados. La transacción y la consistencia son el mecanismo que evita esos estados intermedios visibles.

## Explicación

Una transacción es una secuencia de operaciones sobre datos que se ejecuta como una unidad indivisible. Si todas sus operaciones tienen éxito, se confirma (commit) y sus efectos se vuelven permanentes; si cualquiera falla, se deshace (rollback) y el sistema vuelve al estado anterior, como si la transacción nunca hubiera existido.

Sus propiedades canónicas son ACID, definidas formalmente por Gray & Reuter (1993):

- **Atomicidad**: todo o nada; una transacción fallida no deja efectos parciales.
- **Consistencia**: la transacción lleva la base de datos de un estado válido a otro estado válido, respetando restricciones de integridad (claves, tipos, reglas de negocio declaradas).
- **Aislamiento**: las transacciones concurrentes no se ven afectadas mutuamente en ejecución; el resultado es el mismo que si se hubieran ejecutado en serie.
- **Durabilidad**: una vez confirmada (commit), la transacción sobrevive a fallos posteriores del sistema.

SQL (ISO/IEC 9075) operativiza ACID mediante sentencias como START TRANSACTION / BEGIN, COMMIT y ROLLBACK, y define cuatro niveles de aislamiento con los fenómenos de concurrencia que permiten o previenen:

| Nivel de aislamiento | Lectura sucia | Lectura no repetible | Lectura fantasma |
|---|---|---|---|
| Read Uncommitted | posible | posible | posible |
| Read Committed | prevenida | posible | posible |
| Repeatable Read | prevenida | prevenida | posible |
| Serializable | prevenida | prevenida | prevenida |

Mayor aislamiento reduce la concurrencia y puede aumentar deadlocks y el tiempo de retención de bloqueos (bloqueos o versiones, MVCC).

La consistencia, por su parte, es la propiedad de que los datos cumplen las reglas de integridad definidas en todo momento observable. En una sola base de datos relacional con transacciones ACID se habla de consistencia fuerte. En sistemas distribuidos se habla de modelos de consistencia (fuerte, secuencial, causal, eventual) y del equilibrio capturado por el teorema CAP (consistencia, disponibilidad, tolerancia a particiones: se cumplen a lo sumo dos ante una partición de red). BASE (Basically Available, Soft state, Eventual consistency) es una alternativa relajada a ACID para sistemas distribuidos a gran escala.

En transacciones distribuidas, el commit en dos fases (2PC) usa un coordinador y participantes; el coordinador es un punto de bloqueo. Para flujos de larga duración, los patrones habituales son la saga (secuencia de transacciones locales con transacciones compensadoras), el outbox pattern y la idempotencia de operaciones.

## Ejemplo

**Transferencia bancaria (atomicidad y consistencia):**

```sql
BEGIN;
UPDATE cuenta SET saldo = saldo - 100.00 WHERE cuenta_id = 'A' AND saldo >= 100.00;
UPDATE cuenta SET saldo = saldo + 100.00 WHERE cuenta_id = 'B';
-- si la segunda sentencia falla:
ROLLBACK;   -- el débito de A se deshace; nunca hay dinero "perdido"
-- si todo sale bien:
COMMIT;
```

La restricción `saldo >= 100.00` es la regla de integridad que la transacción debe preservar.

**Nivel de aislamiento Read Committed evita lecturas sucias:** una transacción no ve cambios no confirmados de otra transacción.

**Serializable y lecturas fantasma:** en Repeatable Read puede aparecer un fantasma (nuevas filas que coinciden con el filtro de una lectura previa); Serializable lo previene a costa de menor concurrencia.

**Saga en una compra online (consistencia eventual con compensaciones):**

1. Reservar stock (transacción local, servicio inventario)
2. Cobrar (transacción local, servicio pagos)
3. Crear envío (transacción local, servicio logística)

Si el cobro falla, se ejecuta la compensación: liberar la reserva de stock. Cada paso es una transacción local; el conjunto alcanza consistencia eventual.

**BASE en una red social:** el "like" de un post puede tardar segundos en verse en todos los nodos; se acepta consistencia eventual a cambio de disponibilidad bajo partición.

## Límites y confusiones frecuentes

- La consistencia de ACID (estado válido según reglas de integridad) no es lo mismo que la consistencia fuerte en sistemas distribuidos, aunque comparten el nombre.
- ACID no garantiza por sí solo rendimiento ni disponibilidad bajo partición; el teorema CAP obliga a elegir entre consistencia y disponibilidad cuando hay partición de red, y a decidir cuándo se recupera la consistencia.
- No se cubre en profundidad la implementación interna de bloqueos ni MVCC de un gestor concreto, ni protocolos avanzados (3PC, Paxos/Raft para replicación de estado, serialización por transacción en bases NewSQL). Las citas a libros no incluyen citas de página porque no se re-leyeron los textos para esta ejecución.

## Visualización

Opcional: añadir un diagrama del flujo commit/rollback, una tabla de fenómenos de aislamiento (ya incluida arriba) o un esquema de saga con compensaciones. No hay imagen incluida en esta versión.

## Enlaces

- [[Estado y concurrencia]] — concurrencia, sincronización, bloqueos y race conditions; la base sobre la que se implementa el aislamiento.
- [[Bases de datos relacionales y no relacionales]] (datos-002) — nota de esta misma ejecución; ACID es propio de relacional y opcional/parcial en NoSQL.
- [[Índices y consultas]] (datos-004) — nota futura; las transacciones afectan a lecturas y planes de ejecución (aislamiento de lecturas).
- [[Replicación y particionamiento]] (datos-007) — nota futura; consistencia entre réplicas (síncrona vs asíncrona).
- [[Manejo de errores]] — transacciones fallidas, rollback, reintentos y compensaciones como manejo de errores de persistencia.
- [[Atributos de calidad y trade-offs]] — consistencia, disponibilidad y rendimiento como atributos en tensión.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.
