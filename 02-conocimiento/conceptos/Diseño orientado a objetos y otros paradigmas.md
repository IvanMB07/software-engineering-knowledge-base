---
tipo: concept
ambitos:
  - diseno
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
aliases:
  - "Domain-Driven Design (DDD)"
---


# Diseño orientado a objetos y otros paradigmas

El **diseño orientado a objetos (OO)** es un paradigma que organiza el software en torno a objetos que combinan estado (datos) y comportamiento (métodos), fundamentado en cuatro pilares: encapsulamiento, herencia, polimorfismo y abstracción. Coexiste con otros paradigmas —funcional, procedimental, declarativo, basado en componentes— que ofrecen alternativas complementarias o sustitutivas según el dominio. La elección de paradigma no es exclusiva: los sistemas modernos combinan enfoques (híbridos) para optimizar mantenibilidad, testabilidad y expresividad según cada contexto.

La idea central es que el diseño OO no es solo "clases y herencia"; es una **disciplina de modularidad** que usa la **encapsulación** como mecanismo principal de ocultamiento de información (Parnas 1972), el **polimorfismo** para lograr extensibilidad sin modificación (OCP), y la **abstracción** para gestionar complejidad mediante jerarquías de conceptos.

## Qué es diseño orientado a objetos

**Definición canónica (SWEBOK v4.0, KA "Software Design"):**
> "Object-oriented design is a strategy for organizing software as a collection of discrete objects that incorporate both data structure and behavior. Objects are instances of classes; classes define the common structure and behavior for their instances."

**Definición complementaria (Meyer, *Object-Oriented Software Construction*, 1997):**
> "Object-oriented design applies the principles of **data abstraction** and **information hiding** to produce systems built from **reusable, extendible, and reliable** modules called classes, where each class encapsulates a set of objects sharing the same structure and behavior."

**Síntesis SEKB:** El diseño OO no es solo "clases y herencia"; es una **disciplina de modularidad** que usa la **encapsulación** como mecanismo principal de ocultamiento de información (Parnas 1972), el **polimorfismo** para lograr extensibilidad sin modificación (OCP), y la **abstracción** para gestionar complejidad mediante jerarquías de conceptos.

## Paradigmas: OO, funcional, procedimental, declarativo, basado en componentes

| Paradigma | Unidad de modularidad | Principio organizador | Estado | Control de flujo | Ejemplos lenguajes | Fortaleza típica |
|-----------|----------------------|----------------------|--------|------------------|-------------------|------------------|
| **Orientado a objetos** | Objeto / Clase | Encapsulamiento + Herencia + Polimorfismo | Mutable (típico) | Envío de mensajes / Llamadas a métodos | Java, C#, C++, Python, Ruby, Smalltalk | Modelado de dominio complejo, frameworks extensibles, GUI, simulaciones |
| **Funcional** | Función pura / Tipo algebraico | Inmutabilidad + Composición de funciones + Evaluación perezosa | Inmutable | Composición / Recursión / Higher-order functions | Haskell, F#, Scala, OCaml, Clojure, Rust (parcial), JS/TS (parcial) | Concurrencia, transformación de datos, DSLs, demostración formal, pipelines |
| **Procedimental** | Procedimiento / Función / Módulo | Descomposición top-down + Ocultamiento de información (Parnas) | Mutable (global/local) | Llamada a procedimiento / Goto estructurado | C, Pascal, Fortran, Go, Ada, BASIC | Sistemas embebidos, kernels, drivers, algoritmos numéricos, rendimiento crítico |
| **Declarativo** | Regla / Restricción / Consulta | Qué (especificación) no cómo (algoritmo) | Inmutable (típico) | Motor de inferencia / Optimizador de consultas | SQL, Prolog, Datalog, Regex, GraphQL, HTML/CSS, Terraform | Consultas, reglas de negocio, configuración, especificación de constraints |
| **Basado en componentes** | Componente (binario, versionado, desplegable independientemente) | Contratos de interfaz + Composición de caja negra + Ciclo de vida independiente | Encapsulado | Llamadas remotas / Eventos / Mensajes | COM/DCOM, CORBA, EJB, OSGi, .NET Assemblies, Microservicios, Web Components | Integración heterogénea, evolución independiente, reutilización binaria, equipos autónomos |

**Relación entre paradigmas (no son mutuamente excluyentes):**

| Combinación | Patrón típico | Ejemplo real |
|-------------|---------------|--------------|
| **OO + Funcional** | Objetos inmutables, métodos puros, pattern matching en jerarquías selladas | Scala, F#, Kotlin, C# records, Java sealed classes, Rust enums |
| **OO + Componentes** | Clases como fachada de componentes; DI containers gestionan ciclo de vida | Spring, .NET Core, Jakarta EE, Angular DI, Microservicios con DDD |
| **Funcional + Declarativo** | Pipelines de datos como consultas composables | LINQ, Stream API, Spark/Flink, React (UI declarativo + hooks funcionales) |
| **Procedimental + OO** | Módulos con estado encapsulado; OO en capa de dominio, procedural en infra | Go (structs + methods), C++ (RAII + algorithms), Rust (impl blocks) |
| **Declarativo + Componentes** | Contratos OpenAPI/AsyncAPI + esquemas de validación | Kubernetes CRDs, GraphQL Federation, Protocol Buffers + gRPC |

**Nota SEKB:** SWEBOK v4.0 clasifica las "Software Design Strategies" en: *Structured Design* (Yourdon/Constantine), *Object-Oriented Design*, *Function Design*, *Data-Structured Design*, *Component-Based Design*, *Aspect-Oriented Design*. La tendencia moderna es **híbrida**: elegir paradigma por *bounded context* o *subdominio*.

## Principios OO: encapsulamiento, herencia, polimorfismo, abstracción

| Principio | Definición canónica | Mecanismo técnico | Principio SOLID relacionado | Trade-off / Riesgo |
|-----------|---------------------|-------------------|----------------------------|---------------------|
| **Encapsulamiento** (Information Hiding) | Ocultar detalles de implementación detrás de una interfaz estable; el estado interno solo es accesible vía operaciones controladas | `private`/`protected` fields; `public` methods; properties con getters/setters controlados; módulos/package-private | **SRP** (una razón para cambiar), **DIP** (depender de abstracciones), **Ley de Demeter** | *Anemic Domain Model*: getters/setters públicos = encapsulamiento roto; *Leaky abstraction*: exponer colecciones mutables |
| **Herencia** (Especialización) | Mecanismo para definir una nueva clase (subclase) que reutiliza y extiende la estructura y comportamiento de una clase existente (superclase) | `extends` / `:` / `inherits`; `super()`; override de métodos virtuales; herencia simple vs múltiple vs mixins | **LSP** (sustituibilidad), **OCP** (abierto/cerrado), **Composition over Inheritance** (GoF) | *Fragile Base Class Problem*: cambios en base rompen derivadas; *Hierarquías profundas* = rigidez; *Herencia ≠ subtipado* (Liskov) |
| **Polimorfismo** (Sustitución) | Capacidad de tratar objetos de tipos diferentes uniformemente a través de una interfaz común; el comportamiento concreto se resuelve en tiempo de ejecución (dinámico) o compilación (estático) | Dispatch dinámico (vtable); interfaces / abstract classes; generics / templates; pattern matching; duck typing | **DIP** (inversión), **OCP** (extender sin modificar), **ISP** (interfaces segregadas) | *Overhead* de dispatch (mitigado por JIT/inlining); *Explosión de interfaces*; *Polimorfismo ad-hoc* (sobrecarga) vs paramétrico (generics) |
| **Abstracción** (Generalización) | Identificar lo esencial e ignorar lo irrelevante para un contexto; definir conceptos por su **contrato** (qué hace) no su **implementación** (cómo) | Interfaces, abstract classes, traits, type classes, protocols, concepts (C++20), módulos con firmas | **DIP** (abstracciones no dependen de detalles), **ISP** (interfaces mínimas) | *Over-abstraction*: interfaces con una implementación (YAGNI); *Leaky abstraction*: detalles de implementación filtrados en el contrato |

**Jerarquía de dependencia recomendada (Meyer, Martin, Clean Architecture):**
```
Abstracciones (Interfaces, Ports, Domain Events)
       ↑ dependen (inversión)
Detalles (Implementaciones, Adapters, Frameworks, DB)
```

**Principios de diseño OO fundamentales (GoF, 1994):**
1. **Programar a una interfaz, no a una implementación** → DIP
2. **Favorecer composición de objetos sobre herencia de clases** → Flexibilidad en runtime
3. **Encapsular lo que varía** → Identificar variabilidad → Patrón Strategy, State, Bridge
4. **Delegar, no heredar** → Wrapper/Decorator/Proxy vs subclase

## Patrones de diseño OO vs otros paradigmas

| Patrón GoF | Problema OO | Equivalente Funcional | Equivalente Declarativo | Equivalente Componentes |
|------------|-------------|----------------------|------------------------|------------------------|
| **Strategy** | Familia de algoritmos intercambiables | Funciones de orden superior (HOF) + closure | Reglas de negocio como datos (Decision Tables) | Componente pluggable con interfaz estándar |
| **Decorator** | Añadir responsabilidades dinámicamente | Composición de funciones (`f ∘ g ∘ h`); Middleware pipeline | Políticas de enriquecimiento (AOP, interceptors) | Wrapper de componente / Sidecar pattern |
| **Factory Method / Abstract Factory** | Instanciación polimórfica | Funciones constructoras / Smart constructors / Type classes | Configuración declarativa (DI container, Spring XML, K8s manifests) | Component factory / Service locator / Plugin registry |
| **Observer** | Notificación 1:N desacoplada | Event streams / Reactive streams (RxJS, Project Reactor) | Pub/Sub basado en tópicos (Kafka, RabbitMQ, CloudEvents) | Event-driven architecture / Event bus component |
| **Command** | Encapsular petición como objeto | Funciones como valores de primera clase + closure | Declaración de intención (CQRS: Command como DTO) | Message/Event como contrato de componente |
| **Template Method** | Esqueleto de algoritmo con pasos variables | Higher-order function con parámetros de función | Workflow engine (BPMN, Temporal, Camunda) | Orquestador de componentes / Saga |
| **Adapter** | Interfaz incompatible → compatible | Función de transformación (`transform: A → B`) | Mapeo declarativo (GraphQL resolvers, OpenAPI mapping) | Anti-corruption layer / Gateway component |
| **Composite** | Tratar parte-todo uniformemente | Algebraic Data Types (Sum/Product types); Recursive types | Árboles expresados como datos (JSON, XML, AST) | Árbol de componentes / Microfrontends |
| **State** | Comportamiento variable según estado interno | Pattern matching en ADTs; State monad; FSM como datos | Máquina de estados declarativa (SCXML, XState) | Stateful component / Actor model (Akka, Orleans) |
| **Visitor** | Añadir operaciones sin modificar jerarquía | Pattern matching exhaustivo; Type classes; Multimethods | Reglas de transformación (XSLT, Rego/OPA) | Plugin de análisis / Processor component |

**Evolución de patrones en paradigmas modernos:**
- **Strategy** → `Function<T,R>` / lambdas / HOF (Java 8+, C# Func, Kotlin, Swift, Rust closures)
- **Observer** → `Observable<T>` / `Flow<T>` / `IAsyncEnumerable` / Reactive Streams
- **Command** → `Record` / `Data class` + handler function (CQRS, MediatR)
- **Decorator** → Middleware pipeline (`app.Use(...)`) / Interceptors / Higher-order components
- **Factory** → DI Container auto-wiring / Constructor injection / Module federation

**Patrones que *desaparecen* o *se simplifican* en FP:**
- **Singleton** → Módulo con estado (peligroso) / `object` declaration (Kotlin) / `lazy val` / `let` binding
- **Builder** → Named parameters / Default args / Record constructors / DSLs
- **Iterator** → `foreach` / `for..in` / `Stream` / `Sequence` / Generators
- **Memento** → Inmutabilidad nativa (copia barata) / Event Sourcing
- **Visitor** → Pattern matching / Algebraic data types

## Ventajas, limitaciones, trade-offs

### Diseño Orientado a Objetos

| Ventajas | Limitaciones / Trade-offs |
|----------|---------------------------|
| **Modelado natural de dominio** (entidades con identidad, estado, ciclo de vida) | **Complejidad accidental** en dominios anémicos (DTOs + services = "procedural con clases") |
| **Encapsulamiento fuerte** → ocultamiento de información, invariantes protegidos | **Herencia frágil** → acoplamiento implícito padre-hijo; rompe encapsulamiento (subclase ve `protected`) |
| **Polimorfismo** → extensibilidad sin modificar código existente (OCP) | **Dispatch dinámico overhead** (mitigado por JIT, devirtualization, `final`/`sealed`) |
| **Ecosistema maduro**: IDEs, refactoring, DI, ORM, testing, frameworks | **Estado mutable compartido** → bugs de concurrencia, race conditions, debugging difícil |
| **Reutilización por herencia/composición** → frameworks extensibles (Spring, .NET, Qt) | **Over-engineering** → jerarquías profundas, patrones innecesarios (YAGNI) |
| **Vocabulario compartido** (GoF patterns) → comunicación equipo | **Problema de la expresión** (Expression Problem): añadir operaciones vs tipos requiere Visitor/Double Dispatch |

### Programación Funcional

| Ventajas | Limitaciones / Trade-offs |
|----------|---------------------------|
| **Inmutabilidad por defecto** → thread-safety, razonamiento local, undo trivial | **Curva de aprendizaje** (monads, functors, type classes, HKT) |
| **Funciones puras** → testabilidad trivial, memoización, paralelismo automático | **Performance** en mutaciones locales (copy-on-write, structural sharing mitiga) |
| **Composición** → pipelines declarativos, reutilización granular | **Ecosistema** menor en algunos dominios (GUI, embedded, game dev) |
| **Tipos algebraicos (ADTs)** → modelado exhaustivo de dominio (pattern matching) | **Interop** con librerías OO/imperativas (impedance mismatch) |
| **Separación datos/comportamiento** → serialización trivial, versionado fácil | **Estilo "point-free" / abstracción excesiva** → legibilidad reducida |

### Paradigma Declarativo (SQL, GraphQL, Rego, Terraform, BPMN)

| Ventajas | Limitaciones / Trade-offs |
|----------|---------------------------|
| **Qué, no cómo** → optimizador elige plan; mantenimiento bajo | **Caja negra** → debugging/performance tuning opaco |
| **Conciso para dominios específicos** (consultas, reglas, infra) | **Expresividad limitada** fuera del dominio (Turing-incompleto a propósito) |
| **Verificable/formal** (constraints, types, proofs) | **Vendor lock-in** (dialectos SQL, extensiones propietarias) |
| **Paralelizable por construcción** | **Impedance mismatch** con código imperativo (ORM, N+1, leaky abstractions) |

### Basado en Componentes / Microservicios

| Ventajas | Limitaciones / Trade-offs |
|----------|---------------------------|
| **Despliegue independiente** → equipos autónomos, release rápido | **Complejidad distribuida** (red, latencia, consistencia eventual, observabilidad) |
| **Heterogeneidad tecnológica** por componente | **Overhead operacional** (infra, CI/CD, service mesh, contracts testing) |
| **Escalado granular** | **Transacciones distribuidas** → Saga, eventual consistency, compensaciones |
| **Reemplazo tecnológico** sin reescritura global | **Diseño de contratos** crítico (versionado, breaking changes, consumer-driven) |

---

### Ejemplos concretos

#### Ejemplo 1: Modelado de dominio — Pedido e-commerce (OO clásico + DDD)
```java
// Entidad con identidad, invariantes encapsuladas
public class Order {
    private final OrderId id;
    private final CustomerId customerId;
    private final List<OrderLine> lines = new ArrayList<>();
    private OrderStatus status = OrderStatus.DRAFT;
    private Money total = Money.ZERO;

    // Factory method: creación controlada
    public static Order create(CustomerId customerId, List<OrderLineDTO> linesDTO) {
        Order order = new Order(OrderId.generate(), customerId);
        linesDTO.forEach(dto -> order.addLine(ProductId.of(dto.productId()), dto.quantity()));
        return order;
    }

    private Order(OrderId id, CustomerId customerId) {
        this.id = id; this.customerId = customerId;
    }

    // Comportamiento: invariantes protegidas
    public void addLine(ProductId productId, int quantity) {
        if (status != OrderStatus.DRAFT) throw new IllegalStateException("Solo DRAFT permite añadir líneas");
        if (quantity <= 0) throw new IllegalArgumentException("Cantidad > 0");
        lines.add(new OrderLine(productId, quantity));
        recalculateTotal();
    }

    public void confirm(PaymentGateway paymentGateway) { // Polimorfismo: Strategy
        if (status != OrderStatus.DRAFT) throw new IllegalStateException();
        if (lines.isEmpty()) throw new IllegalStateException("Pedido vacío");
        paymentGateway.charge(total); // Colaborador inyectado (DIP)
        status = OrderStatus.CONFIRMED;
        // Evento de dominio → desacoplamiento temporal (Observer/Event-driven)
        DomainEvents.publish(new OrderConfirmed(id, customerId, total, lines));
    }

    // Getters defensivos (encapsulamiento)
    public List<OrderLine> lines() { return Collections.unmodifiableList(lines); }
    public Money total() { return total; }
    public OrderStatus status() { return status; }
}
```

#### Ejemplo 2: Mismo dominio — Enfoque Funcional (F# / Kotlin / Scala)
```fsharp
// Tipos algebraicos: modelado exhaustivo del estado
type OrderStatus = Draft | Confirmed | Paid | Shipped | Cancelled
type OrderLine = { ProductId: ProductId; Quantity: int; UnitPrice: Money }
type Order = {
    Id: OrderId
    CustomerId: CustomerId
    Lines: OrderLine list
    Status: OrderStatus
    Total: Money
}

// Funciones puras: sin estado, testables, componibles
let calculateTotal lines =
    lines |> List.sumBy (fun l -> l.UnitPrice * l.Quantity)

let addLine order line =
    match order.Status with
    | Draft -> { order with Lines = line :: order.Lines; Total = calculateTotal (line :: order.Lines) }
    | _ -> failwith "Solo pedidos en borrador aceptan líneas"

// Polimorfismo ad-hoc vía type class / interface (Strategy)
type IPaymentGateway = abstract Charge: Money -> Result<ChargeId, PaymentError>

let confirm (gateway: IPaymentGateway) order =
    match order.Status, order.Lines with
    | Draft, [] -> failwith "Pedido vacío"
    | Draft, _  -> 
        match gateway.Charge order.Total with
        | Ok chargeId -> { order with Status = Confirmed }
        | Error e -> failwith e.Message
    | _ -> failwith "Estado inválido para confirmar"

// Uso: pipeline declarativo
let placeOrder customerId linesDto gateway =
    linesDto
    |> List.map toOrderLine
    |> List.fold (fun acc line -> addLine acc line) emptyOrder customerId
    |> confirm gateway
    |> Result.map (fun order -> DomainEvents.publish (OrderConfirmed order))
```

#### Ejemplo 3: Patrón Strategy — Precio con descuentos (OO vs Funcional vs Declarativo)

| Enfoque | Código |
|---------|--------|
| **OO (GoF Strategy)** | `interface PricingStrategy { Money calculate(Order o); }`<br>`class VolumeDiscount implements PricingStrategy { ... }`<br>`class SeasonalDiscount implements PricingStrategy { ... }`<br>`Order` tiene `PricingStrategy` inyectado |
| **Funcional (HOF)** | `type PricingStrategy = Order -> Money`<br>`let volumeDiscount (threshold, pct) order = if order.lines.length > threshold then order.total * (1-pct) else order.total`<br>`let seasonalDiscount (season, pct) order = if inSeason season then order.total * (1-pct) else order.total`<br>`let composeStrategies strategies order = strategies |> List.fold (fun acc s -> s acc) order.total` |
| **Declarativo (Tabla de decisión / DRL)** | ```yaml<br>rules:<br>  - when: "order.lines.size > 10"<br>    then: "apply 0.15 discount"<br>  - when: "order.date in [BLACK_FRIDAY, CYBER_MONDAY]"<br>    then: "apply 0.20 discount"<br>```<br>Motor: Drools, Easy Rules, JSON Logic, CEL |

#### Ejemplo 4: Componente desplegable — Payment Service (Arquitectura basada en componentes)
```yaml
# Contrato OpenAPI 3.1 (componente versionado, desplegable independientemente)
openapi: 3.1.0
info:
  title: Payment Service API
  version: 2.1.0
  description: Procesamiento de pagos multi-PSP. Contrato estable v2.x.
servers: [{url: "https://api.example.com/v2"}]
paths:
  /charges:
    post:
      operationId: createCharge
      summary: Crear cargo (idempotente)
      security:
        - BearerAuth: [orders:write]
      parameters:
        - $ref: '#/components/parameters/IdempotencyKey'
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/ChargeRequest'
      responses:
        '201':
          description: Cargo creado
          headers:
            Location:
              schema: { type: string, format: uri }
          content:
            application/json:
              schema: { $ref: '#/components/schemas/ChargeResponse' }
        '400': { $ref: '#/components/responses/ValidationError' }
        '402': { $ref: '#/components/responses/PaymentDeclined' }
        '409': { $ref: '#/components/responses/IdempotencyConflict' }
        '429': { $ref: '#/components/responses/RateLimited' }
components:
  securitySchemes:
    BearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
      description: "OIDC Access Token. Scopes: orders:read, orders:write"
  parameters:
    IdempotencyKey:
      name: Idempotency-Key
      in: header
      required: true
      schema: { type: string, format: uuid }
      description: "Clave para retry seguro. Máx 24h validez."
  schemas:
    ChargeRequest:
      type: object
      required: [amount, currency, paymentMethod, idempotencyKey]
      properties:
        amount: { type: integer, minimum: 1, description: "En céntimos" }
        currency: { type: string, enum: [EUR, USD, GBP], default: EUR }
        paymentMethod: { $ref: '#/components/schemas/PaymentMethod' }
        idempotencyKey: { type: string, format: uuid }
      additionalProperties: false
```

---

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **OO = Clases y herencia** | OO = encapsulamiento + polimorfismo + abstracción. Herencia es *un* mecanismo, no la esencia. |
| **Herencia = Reutilización** | Herencia acopla fuertemente. Composición (Strategy, Decorator) reutiliza sin acoplar. |
| **Patrón = Clase base abstracta** | Patrones son *colaboraciones entre objetos*; interfaces y composición son más flexibles que herencia. |
| **OO = Estado mutable** | OO moderno usa value objects inmutables, entidades con mutación controlada, eventos. |
| **OO vs Funcional = Guerra** | Son complementarios. Sistemas modernos son híbridos: OO en dominio, FP en pipelines, declarativo en contratos. |
| **Patrón = Código copiado** | El patrón es la estructura y colaboraciones; el código varía según lenguaje/contexto. |
| **Más patrones = Mejor diseño** | Overengineering: aplicar patrones sin variabilidad real añade complejidad accidental (YAGNI). |
| **Patrones son universales** | Algunos GoF son workarounds de limitaciones OO; en FP/Go/Rust se simplifican (funciones, pattern matching, módulos). |

---

## Visualización

```mermaid
flowchart TD
    A[Problema de diseño] --> B{Selección de paradigma}
    B --> C[Orientado a objetos]
    B --> D[Funcional]
    B --> E[Procedimental]
    B --> F[Declarativo]
    B --> G[Basado en componentes]

    C --> H[Encapsulamiento + Herencia + Polimorfismo]
    H --> I[Patrones GoF: Strategy, Decorator, Factory, Observer...]
    I --> J[Principios SOLID: SRP, OCP, LSP, ISP, DIP]
    J --> K[Arquitectura: Capas, Hexagonal, Clean, DDD]

    D --> L[Inmutabilidad + Funciones puras + HOF]
    L --> M[Pipeline declarativo + Pattern matching]
    M --> N[Concurrencia segura + Composición]

    C -.->|Híbrido| D
    D -.->|Híbrido| C
    C -.->|Componentes| G[Basado en componentes]
    G --> O[Microservicios / BFF / Plugin architecture]
```

---

## Idea clave

El diseño orientado a objetos **no es "usar clases"**, sino una **disciplina de modularidad** donde la encapsulación protege invariantes, el polimorfismo habilita extensibilidad sin modificación (OCP), y la abstracción permite razonar a nivel de contratos. Los sistemas modernos no eligen un solo paradigma: **combinan OO (dominio), funcional (pipelines), declarativo (contratos) y componentes (despliegue)** según cada bounded context. La regla de oro: **identifica la variabilidad real; elige el paradigma y patrones que la encapsulen; evita over-engineering**.

---

## Enlaces

- [[MOC - Diseño y Construcción]]
- [[MOC - Fundamentos]]
- [[Modelado y diseño de software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- *Patrones de diseño* (pendiente en MOC Diseño y Construcción)
- *Principios de diseño* (pendiente en MOC Diseño y Construcción)
- *Domain-Driven Design (DDD)* (pendiente en MOC Diseño y Construcción)
- *Arquitecturas en capas, hexagonal y limpia* (pendiente en MOC Arquitectura)
- [[MOC - Diseño y Construcción]]
- [[MOC - Fundamentos]]
- [[Sistemas, componentes e interfaces]]
- [[Complejidad y gestión de la complejidad]]
- *Refactorización* (pendiente en MOC Diseño y Construcción)
- [[Deuda técnica]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[IEEE 1471 - Arquitectura de sistemas]]