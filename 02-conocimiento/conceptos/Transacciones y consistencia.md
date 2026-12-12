---
tipo: concept
ambitos: [datos, calidad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Gray y Reuter - Transaction Processing Concepts and Techniques]]"
  - "[[ISO-IEC 9075-2 2023 - SQL Foundation]]"
  - "[[PostgreSQL Documentation - Transaction Isolation]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Brewer 2000 - Towards Robust Distributed Systems]]"
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[Pritchett 2008 - BASE An ACID Alternative]]"
---

# Transacciones y consistencia

> Una transacción es una unidad de trabajo que agrupa operaciones de lectura y escritura sobre datos y garantiza que el sistema pase de un estado consistente a otro consistente, incluso si fallan operaciones intermedias. La consistencia es la propiedad de que los datos observables cumplen siempre las reglas de integridad definidas; en sistemas distribuidos aparece con modelos de consistencia (fuerte, secuencial, eventual) y el teorema CAP de Brewer.

## Contexto

Las aplicaciones escriben y leen datos de forma concurrente, y las operaciones pueden fallar a mitad de camino (errores de red, fallos de disco, restricciones violadas). Sin una unidad de trabajo que agrupe esas operaciones, el sistema puede quedar en un estado intermedio inválido: dinero debitado de una cuenta pero no acreditado en la otra, pedidos creados sin stock reservado, lecturas de datos parcialmente actualizados. La transacción y la consistencia son el mecanismo que evita esos estados intermedios visibles.

## Explicación

Una transacción de base de datos agrupa operaciones sobre datos como una unidad atómica. Si todas tienen éxito, se confirma (commit); si falla la operación y se ejecuta rollback, se deshacen los cambios incluidos en esa transacción. Los efectos externos —por ejemplo, un correo, una llamada HTTP o un cobro en otro servicio— no se revierten automáticamente y requieren coordinación o compensación.

Sus propiedades canónicas se resumen en ACID, desarrolladas en la literatura de procesamiento transaccional, por ejemplo Gray y Reuter (1992):

- **Atomicidad**: todo o nada; una transacción fallida no deja efectos parciales.
- **Consistencia**: la transacción lleva la base de datos de un estado válido a otro estado válido, respetando restricciones de integridad (claves, tipos, reglas de negocio declaradas).
- **Aislamiento**: limita la interferencia entre transacciones concurrentes según el nivel elegido por el motor. `Serializable` exige un resultado equivalente a alguna ejecución serial; no implica necesariamente *strict serializability*, que además respeta el orden temporal real de las operaciones.
- **Durabilidad**: una vez confirmada (commit), la transacción sobrevive a fallos posteriores del sistema.

SQL, especificado en la serie ISO/IEC 9075, proporciona sentencias como START TRANSACTION / BEGIN, COMMIT y ROLLBACK. El estándar define niveles de aislamiento y fenómenos de concurrencia; el comportamiento observable debe contrastarse con el motor y su implementación:

| Nivel de aislamiento (mínimos del estándar SQL) | Lectura sucia | Lectura no repetible | Lectura fantasma |
|---|---|---|---|
| Read Uncommitted | posible | posible | posible |
| Read Committed | prevenida | posible | posible |
| Repeatable Read | prevenida | prevenida | posible |
| Serializable | prevenida | prevenida | prevenida |

La tabla resume los fenómenos que el estándar permite o exige evitar; un motor puede ofrecer garantías más fuertes en un nivel nominal determinado. Por ejemplo, PostgreSQL implementa `Read Uncommitted` como `Read Committed` y su `Repeatable Read` evita lecturas fantasma. Mayor aislamiento puede aumentar abortos por serialización, deadlocks o costes de coordinación, según el motor y la carga.

La consistencia en ACID se refiere a preservar las restricciones e invariantes definidas por el esquema y la aplicación; no equivale por sí sola a un modelo de consistencia fuerte distribuida. En sistemas distribuidos, los modelos de consistencia describen qué valores pueden observar los clientes y en qué orden. CAP no significa que se elijan libremente dos de tres propiedades: durante una partición de red, las operaciones afectadas deben priorizar consistencia fuerte o disponibilidad de respuestas, según el diseño. BASE describe diseños que aceptan estados temporales y convergencia eventual para operaciones donde el dominio lo permite; no es una propiedad universal de NoSQL ni un sustituto general de ACID.

En transacciones distribuidas, el commit en dos fases (2PC) usa un coordinador y participantes; el coordinador es un punto de bloqueo. Para flujos de larga duración, los patrones habituales son la saga (secuencia de transacciones locales con transacciones compensadoras), el outbox pattern y la idempotencia de operaciones.

## Ejemplo

**Transferencia bancaria (atomicidad y consistencia):**

```sql
BEGIN;
UPDATE cuenta
SET saldo = saldo - 100.00
WHERE cuenta_id = 'A' AND saldo >= 100.00;

-- La aplicación comprueba que se haya actualizado exactamente una fila.
-- Si no es así, ejecuta ROLLBACK y comunica saldo insuficiente o cuenta inexistente.

UPDATE cuenta
SET saldo = saldo + 100.00
WHERE cuenta_id = 'B';

-- La aplicación comprueba también que se haya actualizado exactamente una fila.
-- Si no es así, ejecuta ROLLBACK para deshacer el débito.

COMMIT;
```

El ejemplo omite el tratamiento de errores propio del lenguaje o driver utilizado. La comprobación del número de filas afectadas es necesaria: sin ella, una cuenta de origen inexistente o con saldo insuficiente podría no generar el débito y aun así permitir el crédito.

La condición `saldo >= 100.00` del `UPDATE` impide que esta operación debite un saldo insuficiente. Si el dominio exige que el saldo nunca sea negativo, conviene expresar también esa invariante mediante una restricción `CHECK (saldo >= 0)` en el esquema; las actualizaciones concurrentes deben ejecutarse de forma atómica.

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
- [[Bases de datos relacionales y no relacionales]] — algunas bases NoSQL implementan transacciones ACID con alcances y límites propios; no debe asumirse que ACID sea exclusivo de los motores relacionales ni que todos los productos NoSQL ofrezcan las mismas garantías.
- [[Índices y consultas]] (datos-004) — nota futura; las transacciones afectan a lecturas y planes de ejecución (aislamiento de lecturas).
- [[Replicación y particionamiento]] (datos-007) — nota futura; consistencia entre réplicas (síncrona vs asíncrona).
- [[Manejo de errores]] — transacciones fallidas, rollback, reintentos y compensaciones como manejo de errores de persistencia.
- [[Atributos de calidad y trade-offs]] — consistencia, disponibilidad y rendimiento como atributos en tensión.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.
