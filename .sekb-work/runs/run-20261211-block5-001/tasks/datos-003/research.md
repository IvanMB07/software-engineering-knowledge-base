# Research — Transacciones y consistencia (datos-003)

## Síntesis

Una transacción es una unidad de trabajo que agrupa operaciones de lectura y escritura sobre datos y garantiza que el sistema pase de un estado consistente a otro consistente, incluso si fallan operaciones intermedias. Sus propiedades canónicas son ACID (Atomicidad, Consistencia, Aislamiento, Durabilidad), definidas formalmente por Gray & Reuter (1993) y operativizadas en SQL mediante COMMIT/ROLLBACK y niveles de aislamiento (ISO/IEC 9075). La consistencia, por su parte, es la propiedad de que los datos cumplen las reglas de integridad definidas (restricciones de esquema y reglas de negocio) en todo momento observable; en sistemas distribuidos aparece con modelos de consistencia (fuerte, secuencial, eventual) y el teorema CAP de Brewer (2000). Los hallazgos se apoyan en Gray & Reuter, ISO/IEC 9075, Kleppmann (*Designing Data-Intensive Applications*) y Brewer.

## Definición

**Transacción**: secuencia de operaciones sobre datos que se ejecuta como una unidad indivisible. Si todas sus operaciones tienen éxito, se confirma (commit) y sus efectos se vuelven permanentes; si cualquiera falla, se deshace (rollback) y el sistema vuelve al estado anterior, como si la transacción nunca hubiera existido. Propiedades ACID:

- **Atomicidad**: todo o nada; una transacción fallida no deja efectos parciales.
- **Consistencia**: la transacción lleva la base de datos de un estado válido a otro estado válido, respetando restricciones de integridad (claves, tipos, reglas de negocio declaradas).
- **Aislamiento**: las transacciones concurrentes no se ven afectadas mutuamente en ejecución; el resultado es el mismo que si se hubieran ejecutado en serie.
- **Durabilidad**: una vez confirmada (commit), la transacción sobrevive a fallos posteriores del sistema.

**Consistencia**: propiedad del sistema de datos por la cual los datos observables cumplen siempre las reglas de integridad definidas. En una sola BD relacional con transacciones ACID se habla de consistencia fuerte. En sistemas distribuidos se habla de modelos de consistencia (fuerte, secuencial, causal, eventual) y del equilibrio capturado por el teorema CAP (consistencia, disponibilidad, tolerancia a particiones: se cumplen a lo sumo dos ante una partición de red).

## Fuentes autorizadas

- Gray, J. & Reuter, A. *Transaction Processing: Concepts and Techniques* (1993). Definición canónica de ACID y modelos de transacción.
- ISO/IEC 9075 (SQL) — sentencias COMMIT/ROLLBACK, START TRANSACTION y los cuatro niveles de aislamiento SQL con sus fenómenos asociados.
- [[ISO-IEC 25010 - Calidad de sistemas y software]] y [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — consistencia como atributo de calidad relacionado con integridad y corrección de datos.
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — ingeniería de software y calidad; datos y transacciones dentro del diseño/operación. Nota: sección exacta no re-verificada contra el texto completo de v4.0.
- Brewer, E. A. (2000). "Towards Robust Distributed Systems". PODC 2000. Teorema CAP.
- Kleppmann, M. *Designing Data-Intensive Applications* (2017). Niveles de aislamiento, fenómenos de concurrencia, consistencia eventual, sistemas distribuidos y sagas.
- Pritchett, D. (eBay). "BASE: An ACID alternative" (2008). Modelo Basically Available, Soft state, Eventual consistency.

**Pendiente de registrar en `03-fuentes/`:** Gray & Reuter 1993; ISO/IEC 9075; Brewer 2000; Kleppmann 2017; Pritchett 2008. Las wikilinks `[[...]]` solo se aplican a notas source ya existentes.

## Nivel de confianza: alta

Alta en ACID, los niveles de aislamiento SQL y sus fenómenos, el teorema CAP y la distinción consistencia fuerte vs eventual. Media en la asignación exacta de secciones de SWEBOK v4.0 y en detalles de implementación de productos concretos (bloqueos, MVCC, 2PC) sin verificación contra versiones específicas.

## Elementos clave que debe contener la nota final

- Definición de transacción y propiedades ACID, con qué protege cada una.
- Niveles de aislamiento SQL (ISO/IEC 9075): Read Uncommitted, Read Committed, Repeatable Read, Serializable; fenómenos asociados (lectura sucia, lectura no repetible, fantasma, anomalías de serialización).
- Compromiso aislamiento vs concurrencia: mayor aislamiento reduce la concurrencia y puede aumentar deadlocks.
- Transacciones distribuidas: commit en dos fases (2PC), coordinador y participantes, punto de bloqueo del coordinador.
- Patrones para larga duración: saga (secuencia de transacciones locales con transacciones compensadoras), outbox pattern, idempotencia de operaciones.
- Modelo de consistencia: fuerte vs secuencial vs causal vs eventual; BASE como alternativa relajada a ACID en sistemas distribuidos a gran escala.
- Teorema CAP: ante partición de red, elegir entre consistencia y disponibilidad; no es "descartar consistencia", es decidir cuándo se recupera.
- Relación con estado y concurrencia: bloqueos, versiones (MVCC), deadlocks, tiempo de retención de bloqueos.

## Posibles wikilinks internos

- [[Estado y concurrencia]] — concurrencia, sincronización, bloqueos y race conditions; la base sobre la que se implementa el aislamiento.
- [[Bases de datos relacionales y no relacionales]] (datos-002) — nota de esta misma ejecución; ACID es propio de relacional y opcional/parcial en NoSQL.
- [[Índices y consultas]] (datos-004) — nota futura; las transacciones afectan a lecturas y planes de ejecución (aislamiento de lecturas).
- [[Replicación y particionamiento]] (datos-007) — nota futura; consistencia entre réplicas (síncrona vs asíncrona).
- [[Manejo de errores]] — transacciones fallidas, rollback, reintentos y compensaciones como manejo de errores de persistencia.
- [[Atributos de calidad y trade-offs]] — consistencia, disponibilidad y rendimiento como atributos en tensión.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.

## Ejemplos prácticos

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

## Alcance y cautelas

No se cubre en profundidad la implementación interna de bloqueos ni MVCC de un gestor concreto, ni protocolos avanzados (3PC, Paxos/Raft para replicación de estado, serialización por transacción en bases NewSQL). El teorema CAP se presenta en su forma clásica; interpretaciones modernas (PACELC) quedan fuera de alcance. Las citas a libros no incluyen citas de página porque no se re-leyeron los textos para esta ejecución.