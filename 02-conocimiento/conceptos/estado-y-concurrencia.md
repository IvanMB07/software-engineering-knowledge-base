---
tipo: concept
ambitos:
  - diseño
  - calidad
estado: draft
fuentes:
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Brooks 1986 - No Silver Bullet]]"
---

# Estado y concurrencia

El **estado** y la **concurrencia** son dimensiones fundamentales del diseño de software que determinan cómo un sistema gestiona datos mutables a lo largo del tiempo y cómo coordina múltiples actividades simultáneas. La elección del modelo de concurrencia (memoria compartida vs paso de mensajes, bloqueos vs sin bloqueos) y la estrategia de gestión de estado (mutable vs inmutable, confinamiento vs compartido) impactan directamente la corrección, el rendimiento, la escalabilidad y la mantenibilidad. Los patrones modernos tienden hacia inmutabilidad, paso de mensajes y primitivas de alto nivel (actors, channels, async/await) para reducir la complejidad accidental inherente a la sincronización de bajo nivel.

La idea central es que **el estado mutable compartido es la raíz de la mayor parte de la complejidad accidental en sistemas concurrentes**. Gestionar estado de forma disciplinada —prefiriendo inmutabilidad, confinamiento de hilo, paso de mensajes y primitivas de alto nivel— reduce drásticamente la superficie de bugs de concurrencia (race conditions, deadlocks, memory visibility) y simplifica el razonamiento sobre el sistema.

## Qué es estado y concurrencia

**Estado (State)**
- **Estado mutable**: Datos que pueden cambiar después de su creación. Requiere sincronización cuando se accede concurrentemente. Ejemplos: variables de instancia, campos de objetos, estructuras de datos en heap compartido.
- **Estado inmutable (inmutabilidad)**: Datos que nunca cambian tras su construcción. Intrínsecamente thread-safe; puede compartirse sin sincronización. Ejemplos: `String` en Java, `tuple` en Python, `struct` con campos `readonly` en C#, `val` en Kotlin, `const` en Rust/Go.
- **Estado efímero vs persistente**: Estado en memoria (volátil) vs estado durado (BD, archivos, event store).

**Concurrencia (Concurrency)**
- Definición canónica: **Múltiples tareas en progreso durante períodos de tiempo superpuestos**. No necesariamente simultáneas (pueden intercalarse en un solo core).
- **Paralelismo (Parallelism)**: Múltiples tareas ejecutándose **simultáneamente** en múltiples cores/procesadores. Subconjunto de concurrencia.
- Relación: Toda ejecución paralela es concurrente; no toda concurrencia es paralela.
- IEEE 1471 (Vista de procesos) identifica concurrencia, hilos, comunicación y sincronización como concerns arquitectónicos.

**Diferencia clave**
| Aspecto | Concurrencia | Paralelismo |
|---------|-------------|-------------|
| Foco | Estructurar programa para manejar múltiples cosas a la vez | Ejecutar múltiples cosas a la vez para velocidad |
| Hardware | 1+ cores | 2+ cores requeridos |
| Complejidad | Coordinación, sincronización, consistencia | Particionado de datos, balanceo, overhead |
| Ejemplo | Servidor web manejando 10k conexiones en 8 cores | Multiplicación de matrices en GPU |

## Modelos de concurrencia

### 1. Memoria compartida (Shared Memory)
- **Hilos (Threads)**: Unidades de ejecución ligeras que comparten espacio de direcciones. Comunicación via variables compartidas.
- **Locks / Mutexes**: Exclusión mutua para secciones críticas. Problemas: deadlock, priority inversion, convoying.
- **Monitores**: Abstracción OO que encapsula estado + sincronización (Java `synchronized`, C# `lock`, Python `threading.RLock`).
- **Variables condition**: Espera/notificación sobre predicados (`wait`/`notify`, `ConditionVariable`).
- **Memoria transaccional (STM)**: Transacciones atómicas sobre memoria (Haskell STM, Clojure refs, Intel TSX — este último deprecado).

### 2. Paso de mensajes (Message Passing)
- **Actores (Actor Model)**: Entidades independientes con estado privado + buzón (mailbox). Comunicación asíncrona por mensajes. "Todo es un actor". Ejemplos: Erlang/OTP, Akka (JVM), Orleans (.NET), Proto.Actor, Akka.NET.
- **CSP (Communicating Sequential Processes)**: Procesos secuenciales que se sincronizan en canales. Canales síncronos (rendezvous) o bufferizados. Ejemplos: Go (goroutines + channels), occam-π, core.async (Clojure).
- **Dataflow / Reactivo**: Grafo de operadores donde datos fluyen (RxJava, Project Reactor, Kotlin Flow, Reactive Streams TCK).

### 3. Híbridos y modernos
- **Async/await + Event Loop**: Concurrencia cooperativa en single-thread (JavaScript/Node.js, Python asyncio, C# async/await, Rust async). No paralelismo real sin workers.
- **Structured Concurrency**: Ámbito léxico para ciclo de vida de tareas hijas (Java 21+ `StructuredTaskScope`, Kotlin `coroutineScope`, Python `asyncio.TaskGroup`, Swift structured concurrency).
- **Virtual Threads / Green Threads**: Hilos ligeros gestionados por runtime (Java 21 Virtual Threads, Go goroutines, Erlang processes, Rust async tasks).

### 4. Comparación de modelos
| Modelo | Comunicación | Estado compartido | Escalabilidad | Complejidad depuración | Casos de uso típicos |
|--------|--------------|-------------------|---------------|------------------------|---------------------|
| Shared memory + locks | Variables + locks | Explícito, riesgoso | Limitado (contención) | Alta (race, deadlock) | Cómputo numérico, legacy, bajo nivel |
| Actores | Mensajes async | Privado por actor | Muy alta (millones) | Media (trazas de mensajes) | Sistemas distribuidos, alta disponibilidad, telecom |
| CSP (Go) | Canales | Por convención (no compartir) | Alta (decenas de miles) | Media | Servicios de red, pipelines, CLI tools |
| Async/await | Futures/Promises | Thread-confined o inmutable | Alta (I/O bound) | Baja-Media | Web servers, UI, I/O intensivo |
| Dataflow/Reactivo | Streams | Inmutable preferido | Alta (backpressure) | Media | Procesamiento de eventos, ETL, UI reactiva |

## Problemas fundamentales de la concurrencia

1. **Race condition (Condición de carrera)**: Resultado depende del orden de ejecución no determinístico de hilos. Ejemplo clásico: `count++` no atómico (leer-modificar-escribir).
2. **Deadlock (Interbloqueo)**: Ciclo de esperas mutuas (A espera B, B espera A). Condiciones de Coffman: exclusión mutua, retención y espera, no expropiación, espera circular.
3. **Livelock**: Hilos cambian estado repetidamente sin progresar (ej: dos personas esquivándose en pasillo).
4. **Starvation (Inanición)**: Hilo nunca obtiene recurso por política de scheduling injusta.
5. **Memory visibility**: Cambios de un hilo no visibles para otro sin barreras de memoria (cachés CPU, reordenamiento compilador/JIT). Modelo de memoria define garantías (JMM, C++11, Go, Rust).

## Modelos de memoria y consistencia

- **Sequential Consistency (SC)**: Resultado = alguna intercalación secuencial de operaciones por hilo, respetando orden de programa. Intuitiva pero costosa en hardware.
- **Linearizability**: Cada operación parece atómica en un punto entre invocación y respuesta. Más fuerte que SC; base para objetos concurrentes correctos (Herlihy & Wing, 1990).
- **Causal Consistency**: Operaciones causalmente relacionadas se ven en orden; concurrentes pueden verse en distinto orden.
- **Eventual Consistency**: Sin actualizaciones nuevas, todas las réplicas convergen. Base de sistemas distribuidos (DNS, Dynamo, CRDTs).
- **Modelos relajados (TSO, PSO, RMO, ARM/POWER)**: Hardware permite reordenamientos; lenguajes exponen barreras (`volatile`, `atomic`, `fence`, `memory_order`).

## Primitivas de sincronización (bajo nivel → alto nivel)

| Primitiva | Nivel | Descripción | Ejemplos |
|-----------|-------|-------------|----------|
| **Mutex / Lock** | Bajo | Exclusión mutua simple | `pthread_mutex`, `std::mutex`, `sync.Mutex`, `ReentrantLock` |
| **Semáforo** | Bajo | Contador con wait/signal (Dijkstra) | `sem_t`, `Semaphore`, `counting_semaphore` (C++20) |
| **Monitor** | Medio | Mutex + condition variables + estado encapsulado | Java `synchronized`, C# `Monitor`, Python `threading.Condition` |
| **Condition Variable** | Medio | Espera por predicado + notificación | `pthread_cond`, `std::condition_variable`, `sync.Cond` |
| **Atomic / CAS** | Bajo-Medio | Operaciones indivisibles (compare-and-swap, load-link/store-conditional) | `std::atomic`, `AtomicInteger`, `sync/atomic`, `AtomicUsize` |
| **Channel** | Alto | Paso de mensajes tipado, síncrono o bufferizado | Go `chan`, Rust `std::sync::mpsc`/`crossbeam`, Kotlin `Channel`, C# `Channel<T>` |
| **Actor / Mailbox** | Alto | Entidad con estado + buzón, procesamiento secuencial | Erlang `!`, Akka `actorRef ! msg`, Orleans `IGrain` |
| **Future / Promise / Task** | Alto | Valor asíncrono + composición | Java `CompletableFuture`, C# `Task`, JS `Promise`, Rust `Future`, Kotlin `Deferred` |
| **Structured Concurrency Scope** | Alto | Ámbito que garantiza join/cancelación de hijos | Java `StructuredTaskScope`, Kotlin `coroutineScope`, Swift `TaskGroup` |

## Ventajas

| Enfoque | Ventajas clave |
|---------|----------------|
| **Inmutabilidad** | Thread-safety intrínseca; sin locks; razonamiento local; fácil testing; cachés eficientes (structural sharing); persistencia natural (event sourcing) |
| **Thread Confinement** | Elimina sincronización; rendimiento óptimo (sin contención); simple mental model. Ej: `ThreadLocal`, actor state, event loop, request scope |
| **Copy-on-Write (CoW)** | Lecturas concurrentes sin locks; escrituras copian. Bueno para read-heavy (config, caches). Ej: `CopyOnWriteArrayList`, `CowArc` (Rust), persistent data structures |
| **Persistent Data Structures** | Inmutabilidad eficiente via structural sharing (O(log n) updates). Ej: Clojure vectors/maps, Scala `List`/`Vector`, Immutable.js, Immer (TS), `ImmutableCollections` (Java) |
| **Actores / CSP** | Aislamiento de estado; escalabilidad horizontal natural; tolerancia a fallos (supervisión); ubicación transparente (distribuido = local) |
| **Async/await + Event Loop** | Simplicidad secuencial para I/O; bajo overhead (sin stack por tarea); composición natural; backpressure implícito |
| **Structured Concurrency** | Garantías de ciclo de vida; cancelación propagada; sin tareas huérfanas; depuración clara (stack traces jerárquicos) |
| **Virtual Threads / Green Threads** | Escalabilidad de threads bloqueantes (1M+); código sincrónico simple; compatibilidad con librerías legacy |

## Limitaciones / Trade-offs

| Enfoque | Limitaciones / Costes |
|---------|----------------------|
| **Locks / Mutexes** | Deadlock risk; priority inversion; convoying; escalabilidad limitada (contención); difícil composabilidad (lock ordering); no composables |
| **Inmutabilidad** | Overhead de asignación/GC (presión memoria); no apto para hot paths numéricos; structural sharing tiene log factor |
| **Actores** | Latencia por mensaje (copia/serialización); backpressure manual; estado fragmentado (difícil transacciones multi-actor); debugging distribuido complejo |
| **CSP / Channels** | Canales síncronos = rendezvous (acoplamiento temporal); buffer sizing difícil; no composables select; ownership transfer confuso |
| **Async/await** | "Function coloring" (async contagia); blocking en event loop = catastrófico; no paralelismo CPU sin workers; stack traces fragmentados; cancellation cooperativa |
| **STM** | Overhead transaccional (reintentos); no apto para I/O/side-effects; rendimiento impredecible bajo contención alta; soporte limitado en mainstream |
| **Virtual Threads** | Pinning (JNI, synchronized, file I/O bloqueante); no reduce contención en locks; memoria por thread (aunque pequeña); compatibilidad librerías nativas |
| **Consistencia fuerte (Linearizability)** | Latencia alta (coordinación); disponibilidad reducida (CAP); throughput limitado |
| **Consistencia eventual** | Complejidad semántica (conflictos, read-your-writes); debugging difícil; no apto para invariantes fuertes (saldo bancario) |

---

## Ejemplos concretos (Java, Go, Rust, TypeScript)

### Java (JDK 21+)
```java
// 1. Virtual Threads + Structured Concurrency (Java 21)
try (var scope = new StructuredTaskScope.ShutdownOnFailure()) {
    Future<String> user = scope.fork(() -> userService.get(userId));
    Future<List<Order>> orders = scope.fork(() -> orderService.findByUser(userId));
    scope.join();           // espera a ambos
    scope.throwIfFailed();  // propaga excepción
    return new Profile(user.resultNow(), orders.resultNow());
}

// 2. Immutable record + thread confinement
public record OrderId(UUID value) {}
public record Order(OrderId id, List<OrderLine> lines, Money total, OrderStatus status) {
    public Order addLine(Product p, int qty) {
        return new Order(id, new ArrayList<>(lines) {{ add(new OrderLine(p, qty)); }}, 
                         total.add(p.price().multiply(qty)), status);
    }
}

// 3. Concurrent structures (java.util.concurrent)
ConcurrentHashMap<OrderId, Order> orders = new ConcurrentHashMap<>();
orders.computeIfAbsent(id, k -> new Order(k, List.of(), Money.ZERO, PENDING));

// 4. CompletableFuture composition
CompletableFuture.supplyAsync(() -> payment.charge(amount))
    .thenCompose(charge -> inventory.reserve(items))
    .thenAccept(reservation -> orders.save(new Order(...)))
    .exceptionally(ex -> compensatingAction(ex));
```

### Go (1.22+)
```go
// 1. Goroutines + Channels (CSP)
func processOrders(ctx context.Context, orders <-chan Order, results chan<- Result) {
    for order := range orders {
        select {
        case results <- handleOrder(ctx, order):
        case <-ctx.Done():
            return
        }
    }
}

// 2. Worker pool con semáforo (bounded concurrency)
var sem = make(chan struct{}, 100) // max 100 concurrent
func handle(order Order) {
    sem <- struct{}{}        // acquire
    defer func() { <-sem }() // release
    // ... procesamiento
}

// 3. sync/atomic para contadores sin locks
var counter atomic.Int64
func increment() { counter.Add(1) }

// 4. ErrGroup para structured concurrency
g, ctx := errgroup.WithContext(ctx)
for _, url := range urls {
    g.Go(func() error { return fetch(ctx, url) })
}
if err := g.Wait(); err != nil { log.Error(err) }
```

### Rust (2024 edition)
```rust
// 1. Ownership + tipo sistema previene data races en compile-time
// Estado inmutable por defecto; mutabilidad controlada
struct Account { balance: AtomicU64 } // interior mutability thread-safe

impl Account {
    fn transfer(&self, to: &Account, amount: u64) -> Result<(), Error> {
        // CAS loop para transfer atómica
        let mut my_bal = self.balance.load(Ordering::Acquire);
        loop {
            if my_bal < amount { return Err(Error::InsufficientFunds); }
            let new_bal = my_bal - amount;
            match self.balance.compare_exchange_weak(
                my_bal, new_bal, Ordering::AcqRel, Ordering::Acquire
            ) {
                Ok(_) => break,
                Err(actual) => my_bal = actual,
            }
        }
        to.balance.fetch_add(amount, Ordering::AcqRel);
        Ok(())
    }
}

// 2. Async/await + Tokio (runtime)
async fn handle_request(req: Request) -> Response {
    let user = user_service.get(req.user_id).await?;
    let orders = order_service.find_by_user(req.user_id).await?;
    Ok(Response::json(Profile { user, orders }))
}

// 3. Channels (mpsc, oneshot, watch)
let (tx, mut rx) = mpsc::channel::<Order>(100);
tokio::spawn(async move {
    while let Some(order) = rx.recv().await { process(order).await; }
});
tx.send(order).await?;

// 4. Rayon para paralelismo de datos (fork-join)
let sum: u64 = (0..1_000_000).into_par_iter().map(|i| i * i).sum();
```

### TypeScript / Node.js (2024)
```typescript
// 1. Async/await + Promise.allSettled (structured concurrency manual)
async function getProfile(userId: string): Promise<Profile> {
    const [userResult, ordersResult] = await Promise.allSettled([
        userService.get(userId),
        orderService.findByUser(userId),
    ]);
    if (userResult.status === 'rejected') throw userResult.reason;
    if (ordersResult.status === 'rejected') throw ordersResult.reason;
    return { user: userResult.value, orders: ordersResult.value };
}

// 2. Worker Threads para paralelismo CPU (Node.js 18+)
import { Worker } from 'worker_threads';
function parallelMap<T, R>(items: T[], fn: (item: T) => R): Promise<R[]> {
    return new Promise((resolve, reject) => {
        const worker = new Worker(workerScript, { workerData: { items, fn } });
        worker.on('message', resolve);
        worker.on('error', reject);
        worker.on('exit', code => { if (code !== 0) reject(new Error(`Worker exited ${code}`)); });
    });
}

// 3. Inmutabilidad con Immer (produce pattern)
import { produce } from 'immer';
const nextState = produce(currentState, draft => {
    draft.orders[orderId].status = 'SHIPPED'; // mutación aparente, inmutable real
});

// 4. Effect / RxJS para dataflow reactivo
import { from, mergeMap, toArray } from 'rxjs';
from(orderIds).pipe(
    mergeMap(id => orderService.get(id), 10), // concurrencia 10
    toArray()
).subscribe(orders => render(orders));
```

---

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **Concurrencia = Paralelismo** | Concurrencia = estructura para manejar múltiples tareas; Paralelismo = ejecución simultánea en múltiples cores. Toda ejecución paralela es concurrente; no toda concurrencia es paralela. |
| **Threads = Paralelismo** | En Python (GIL), Ruby (GVL), JS (single-threaded event loop), threads dan concurrencia pero no paralelismo CPU. Para paralelismo CPU: multiprocessing, worker threads, native extensions. |
| **Locks = Solución universal** | Locks introducen deadlocks, priority inversion, convoying. Alternativas: inmutabilidad, thread confinement, actores, channels, STM, lock-free. |
| **Async/await = Paralelismo** | Async/await da concurrencia (I/O bound). Para paralelismo CPU: worker threads (Node), multiprocessing (Python), rayon (Rust), goroutines (Go). |
| **Actor = Thread** | Actor = entidad con estado privado + buzón; procesamiento secuencial. Miles de actores corren en pocos threads (thread pool). |
| **Channel = Queue** | Channel = primitiva de sincronización + comunicación; puede ser síncrono (rendezvous) o bufferizado. Queue = estructura de datos. |
| **Inmutabilidad = Rendimiento malo** | Inmutabilidad + structural sharing = O(log n) updates; lecturas concurrentes sin locks = más rápido en read-heavy. Hot paths: mutación local encapsulada + escape analysis. |
| **Race condition = Bug raro** | Race conditions son determinísticos dadas las mismas condiciones de timing. Testing: stress tests, race detectors (Go `-race`, TS `-race`, Java jcstress, Rust loom). |
| **Deadlock = Imposible de evitar** | Deadlock se evita: lock ordering, timeout en locks, try-lock, lock-free, evitar locks (inmutabilidad, actores). |
| **Consistencia eventual = Inconsistencia** | Consistencia eventual = garantía de convergencia sin updates nuevos. No es "inconsistencia"; es modelo de consistencia explícito con trade-offs documentados. |

---

## Idea clave

**El estado mutable compartido es el enemigo de la corrección en sistemas concurrentes**. La solución no es "mejores locks", sino **diseñar para minimizar estado compartido**: inmutabilidad por defecto, thread confinement, paso de mensajes (actores, canales), y primitivas de alto nivel (async/await, structured concurrency, actores, CSP). Los modelos modernos (Java 21 virtual threads, Go goroutines, Rust async, actors) demuestran que **concurrencia segura y escalable es posible sin locks de bajo nivel** cuando el diseño prioriza aislamiento de estado y comunicación explícita.

---

## Enlaces

- [[modelado-y-diseno-de-software|Modelado y diseño de software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Complejidad y gestión de la complejidad]]
- [[Cohesión y acoplamiento]]
- [[patrones-de-diseno|Patrones de diseño]]
- [[manejo-de-errores|Manejo de errores]]
- [[principios-de-diseno|Principios de diseño]]
- [[Atributos de calidad y restricciones]]
- *Resiliencia y tolerancia a fallos* (pendiente en MOC Arquitectura)
- *Comunicación síncrona y asíncrona* (pendiente en MOC Arquitectura)
- *Eventos y mensajería* (pendiente en MOC Arquitectura)
- [[MOC - Diseño y Construcción]]
- [[MOC - Arquitectura]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Brooks 1986 - No Silver Bullet]]

## Enlaces

- [[comunicacion-sincrona-y-asincrona|Comunicación síncrona y asíncrona]]
- [[resiliencia-y-tolerancia-a-fallos|Resiliencia y tolerancia a fallos]]
