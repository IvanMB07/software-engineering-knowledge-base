---
tipo: principle
ambitos:
  - fundamentos
  - arquitectura
  - diseno
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---


# Abstracción, modularidad y separación de responsabilidades

La **abstracción** es el mecanismo mental y técnico que permite ignorar detalles irrelevantes para enfocarse en lo esencial. La **modularidad** es la propiedad de un sistema de estar compuesto por módulos con interfaces bien definidas. La **separación de responsabilidades (Separation of Concerns, SoC)** es el principio de diseño que asigna a cada módulo una única responsabilidad cohesiva.

La idea central es que **la complejidad no se elimina, se gestiona**: se encapsula detrás de abstracciones, se aísla en módulos con responsabilidades únicas, y se gobierna mediante contratos estables. Sin estos tres pilares, cualquier sistema crece hasta volverse incomprensible, frágil e inmantenible.

## Enunciado

> **Principio**: Todo sistema de software debe construirse como un conjunto de módulos con responsabilidades únicas, bien encapsulados, que se comunican a través de abstracciones estables (interfaces/contratos), de modo que cada responsabilidad del sistema esté aislada en exactamente un módulo y cada módulo tenga una única razón para cambiar.

## Razón

La complejidad del software no es accidental, es **inherente** (Brooks, 1986). Un sistema no trivial tiene miles de decisiones interdependientes. Sin abstracción, el programador debe mantener en mente todos los detalles simultáneamente → sobrecarga cognitiva → errores. Sin modularidad, un cambio local se propaga incontroladamente → fragilidad. Sin separación de responsabilidades, las razones de cambio se entrelazan → rigidez.

| Sin principio | Con principio |
|---------------|---------------|
| Cambio en regla de negocio rompe capa de datos | Capa de negocio aislada de capa de datos |
| Cambio de BD obliga a reescribir lógica de negocio | Repositorio abstractado detrás de interfaz |
| Testear requiere levantar BD, red, servicios externos | Mocks/stubs en interfaces, tests unitarios rápidos |
| Equipo único trabaja en todo el código | Equipos autónomos por módulo/servicio |
| Refactorizar = riesgo global | Refactorizar = riesgo acotado al módulo |

## Aplicabilidad y límites

### Dónde aplicar

| Nivel | Aplicación concreta |
|-------|---------------------|
| **Código** | Funciones puras, clases con SRP, interfaces sobre implementaciones, *dependency inversion* |
| **Módulo/Biblioteca** | Paquetes cohesivos, *public API* mínima, *internal* oculto, *dependency inversion* entre paquetes |
| **Servicio/Microservicio** | *Bounded contexts* (DDD), *ports & adapters*, *API contracts* versionados |
| **Arquitectura** | Capas (presentación, dominio, infraestructura), *ports & adapters*, *clean architecture* |
| **Organización** | Equipos *cross-functional* por *bounded context*, *API ownership*, *consumer-driven contracts* |

### Cuándo NO aplica (o aplica con matices)

| Situación | Matiz |
|-----------|-------|
| **Prototipos / *spikes* / *throwaway code*** | Velocidad > mantenibilidad; abstracción prematura = residuo |
| **Rendimiento crítico (hot path)** | *Inlining*, *data-oriented design*, *zero-cost abstractions*; medir antes de abstraer |
| **Sistemas *embedded* ultra-restringidos** | *Overhead* de **indirección** inaceptable; *data-oriented*, *flat* structures |
| **Scripts *one-off* / *ad-hoc*** | *YAGNI*; costo de abstracción > beneficio |
| **Dominio trivial / *CRUD* simple** | *Active Record*, *anemic domain* aceptable; complejidad accidental > esencial |

> **Regla práctica**: Abstrae cuando **el costo de la abstracción < costo de no abstraer** a medio plazo. Si dudas, *empieza concreto, abstrae cuando el patrón se repite 3 veces* (Rule of Three).

## Separación de responsabilidades: patrones canónicos

### 1. Separación por capas (Layered Architecture)

| Capa | Responsabilidad | No debe saber de |
|------|-----------------|------------------|
| **Presentación** | UI, API controllers, DTOs, validación de entrada | Reglas de negocio, BD, infraestructura |
| **Aplicación / Casos de uso** | Orquestación, transacciones, seguridad, logging | Detalles de UI, BD, frameworks |
| **Dominio** | Reglas de negocio, invariantes, entidades, value objects, eventos de dominio | Persistencia, UI, frameworks, tecnología |
| **Infraestructura** | BD, mensajería, HTTP, archivos, reloj, email, adaptadores | Reglas de negocio, casos de uso |

> **Regla**: Las dependencias apuntan **hacia adentro** (hacia el dominio). *Dependency Inversion*: el dominio define interfaces (puertos); la infraestructura las implementa (adaptadores).

### 2. Separación por *Bounded Contexts* (DDD)

| Contexto | Responsabilidad | Modelo propio |
|----------|-----------------|---------------|
| **Catálogo** | Productos, categorías, búsqueda | `Product`, `Category`, `SearchIndex` |
| **Pedidos** | Carrito, checkout, estado, historial | `Order`, `OrderLine`, `PaymentStatus` |
| **Pagos** | Procesamiento, reembolsos, PSP | `Payment`, `Refund`, `GatewayAdapter` |
| **Usuarios** | Perfil, autenticación, autorización | `User`, `Role`, `Permission` |

> Cada contexto tiene su **modelo de dominio propio** (lenguaje ubicuo), sus propios **invariantes**, y se comunica vía **eventos de dominio** o **APIs versionadas**. No comparten BD ni modelos.

### 3. Separación transversal (*Cross-cutting Concerns*)

| Preocupación | Solución modular |
|--------------|------------------|
| **Logging** | *Logger* inyectado como interfaz (`ILogger`), implementación en infra |
| **Autenticación / Autorización** | *Middleware* / *interceptor* / *policy* evaluado en puerto de entrada |
| **Transaccionalidad** | *Unit of Work* / *Transactional Outbox* en capa de aplicación |
| **Caché** | *Decorator* sobre repositorio / *Cache-Aside* pattern |
| **Observabilidad** | *OpenTelemetry* SDK + *instrumentation* automática; *spans* en puertos |
| **Configuración** | *Configuration Provider* inyectado; *feature flags* como servicio |

> **Principio**: Las preocupaciones transversales **no contaminan** el código de dominio. Se inyectan, decoran, o interceptan en los bordes.

## Abstracción: niveles y criterios

| Nivel | Qué abstrae | Ejemplo |
|-------|-------------|---------|
| **Datos** | Estructura de almacenamiento | `interface UserRepository { find(id); save(user); }` oculta SQL/NoSQL |
| **Comportamiento** | Algoritmo, regla, flujo | `interface PaymentProcessor { charge(amount, method); }` oculta Stripe/Adyen |
| **Comunicación** | Protocolo, serialización | `interface EventBus { publish(event); subscribe(type, handler); }` oculta Kafka/RabbitMQ |
| **Infraestructura** | Recurso externo | `interface Clock { now(); }` oculta `System.currentTimeMillis()` / NTP |
| **Política** | Regla de negocio configurable | `interface PricingPolicy { calculate(order); }` oculta reglas de descuento |

### Criterios de buena abstracción

| Criterio | Pregunta de validación |
|----------|------------------------|
| **Estabilidad** | ¿Cambia menos que sus implementaciones? |
| **Mínima** | ¿Expone solo lo necesario? (*Interface Segregation Principle*) |
| **Expresiva** | ¿Su nombre y contrato revelan intención sin leer implementación? |
| **Testeable** | ¿Permite *mock/stub* trivial en tests de consumidor? |
| **Sustituible** | ¿Puedo cambiar implementación sin tocar consumidor? |
| **Componible** | ¿Se combina con otras abstracciones sin acoplamiento? |

## Modularidad: criterios de descomposición (Parnas, 1972)

| Criterio | Pregunta | Si SÍ → Módulo separado |
|----------|----------|-------------------------|
| **Cambio predecible** | ¿Es probable que esta responsabilidad cambie independientemente de otras? | Sí |
| **Ocultamiento** | ¿Hay detalles de implementación que no deben filtrarse? | Sí |
| **Reutilización** | ¿Otra parte del sistema (o otro sistema) necesita esta funcionalidad? | Sí |
| **Equipo autónomo** | ¿Un equipo distinto podría desarrollar/operar esto independientemente? | Sí |
| **Escalado diferenciado** | ¿Esta parte necesita escalar distinto al resto? | Sí |
| **Fallo aislado** | ¿Un fallo aquí no debe tumbar el resto del sistema? | Sí |
| **Tecnología distinta** | ¿Requiere lenguaje, BD, framework distinto? | Sí |

> **Regla de oro**: Cada módulo debe tener **alta cohesión funcional** (todas sus operaciones sirven un mismo propósito) y **bajo acoplamiento** (depende de abstracciones, no de concreciones).

## Visualización: principios en arquitectura *Clean / Hexagonal*

```mermaid
flowchart TB
    subgraph Externo[Actores Externos]
        User[Usuario]
        ExtAPI[API Externa]
        EventSrc[Event Source]
    end
    
    subgraph Adaptadores[Adaptadores / Interfaces]
        REST[REST Controllers]
        CLI[CLI / Jobs]
        MsgListener[Message Listeners]
        ExtClient[External API Clients]
    end
    
    subgraph Puertos[Puertos / Interfaces]
        InPorts[Input Ports\nUse Cases]
        OutPorts[Output Ports\nRepositories, Gateways, Notifiers]
    end
    
    subgraph Dominio[Núcleo de Dominio]
        UC[Casos de Uso\nApplication Services]
        Ent[Entidades\nValue Objects\nDomain Events]
        DS[Domain Services\nPolíticas, Reglas]
    end
    
    subgraph Infra[Infraestructura / Implementaciones]
        RepoImpl[Repositorios\nJPA, Mongo, Redis]
        GatewayImpl[Gateways\nStripe, Email, SMS]
        QueueImpl[Event Bus\nKafka, RabbitMQ]
        Config[Config, Secrets, Clock]
    end
    
    User --> REST
    ExtAPI --> REST
    EventSrc --> MsgListener
    
    REST --> InPorts
    CLI --> InPorts
    MsgListener --> InPorts
    
    InPorts --> UC
    UC --> Ent
    UC --> DS
    UC --> OutPorts
    
    OutPorts --> RepoImpl
    OutPorts --> GatewayImpl
    OutPorts --> QueueImpl
    
    Infra -.-> Config
    
    style Dominio fill:#f9f,stroke:#333
    style Puertos fill:#9f9,stroke:#333
    style Adaptadores fill:#ff9,stroke:#333
    style Externo fill:#99f,stroke:#333
    style Infra fill:#f99,stroke:#333
```

## Trade-offs

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Abstracción temprana** | Flexibilidad futura, testabilidad | *Over-engineering*, complejidad prematura, *premature optimization* |
| **Abstracción tardía (Rule of Three)** | Concreción inicial, menos residuo | Refactor posterior, deuda técnica si se retrasa mucho |
| **Interfaces muy granulares** | *Interface Segregation*, *mocking* fácil | *Interface explosion*, navegación difícil |
| **Interfaces gruesas** | Simplicidad, menos archivos | *Interface bloat*, *mocking* difícil, acoplamiento a métodos no usados |
| **Modularidad fina (micros)** | Autonomía, escalado, aislamiento | Complejidad operativa, latencia, consistencia eventual |
| **Modularidad gruesa (monolito)** | Simplicidad operativa, ACID, refactor fácil | Acoplamiento de despliegue, escalado todo-o-nada |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Abstracción = herencia / clases abstractas** | Abstracción = *ocultar detalles detrás de un contrato*. Puede ser interfaz, *type class*, *protocol*, función de orden superior, *module signature*. |
| **Modularidad = microservicios** | Modularidad = *descomposición en módulos con interfaces*. Microservicios = *estilo de despliegue* de módulos. |
| **Separación de responsabilidades = capas** | SoC = *cada responsabilidad en su módulo*. Capas = *una forma* de organizar responsabilidades. También existen *bounded contexts*, *features*, *plugins*, *vertical slices*. |
| **Abstracción = rendimiento peor** | Buenas abstracciones *cero-costo* (Rust traits, C++ templates, Java `final`/`private` + JIT inlining). La **indirección** mal diseñada sí cuesta. |
| **SRP = una clase por archivo** | SRP = *una razón para cambiar*. Una clase puede tener múltiples métodos si todos sirven la misma responsabilidad. |

## Ejemplo: refactor hacia abstracción y SoC

**Antes (código acoplado, una clase hace todo)**:

```java
public class OrderService {
    private final DataSource ds;
    private final StripeClient stripe;
    private final EmailSender email;
    
    public Order placeOrder(Cart cart, Address addr, PaymentMethod pm) {
        // 1. Validar carrito
        if (cart.isEmpty()) throw new IllegalStateException("Carrito vacío");
        
        // 2. Calcular total (regla de negocio)
        Money total = cart.items().stream()
            .map(i -> i.getPrice().multiply(i.getQuantity()))
            .reduce(Money.ZERO, Money::add);
        
        // 3. Procesar pago (infra acoplada)
        Charge charge = stripe.charge(total, pm.getToken());
        if (!charge.isPaid()) throw new PaymentFailedException();
        
        // 4. Persistir (SQL embebido)
        try (Connection c = ds.getConnection()) {
            c.setAutoCommit(false);
            long orderId = insertOrder(c, total, addr);
            insertItems(c, orderId, cart.items());
            insertPayment(c, orderId, charge.getId());
            c.commit();
        }
        
        // 5. Enviar email (infra acoplada)
        email.send(new OrderConfirmationEmail(cart.getUserEmail(), orderId));
        
        return new Order(orderId, total, OrderStatus.PAID);
    }
}
```

**Después (SoC + abstracción + dependency inversion)**:

```java
// Dominio - pura lógica, cero dependencias externas
public interface OrderRepository { OrderId save(Order o); Order find(OrderId id); }
public interface PaymentGateway { Charge charge(Money amount, PaymentMethod method); }
public interface NotificationService { void sendOrderConfirmation(UserId user, OrderId id); }

public class PlaceOrderUseCase {
    private final OrderRepository orders;
    private final PaymentGateway payments;
    private final NotificationService notifications;
    private final OrderValidator validator; // regla de negocio separada
    
    public OrderId execute(PlaceOrderCommand cmd) {
        validator.validate(cmd.cart());           // Responsabilidad: validación
        Money total = cmd.cart().calculateTotal(); // Responsabilidad: cálculo
        Charge charge = payments.charge(total, cmd.paymentMethod()); // Infra abstracta
        Order order = Order.create(cmd.cart(), total, charge, cmd.address()); // Fábrica de dominio
        OrderId id = orders.save(order);          // Persistencia abstracta
        notifications.sendOrderConfirmation(cmd.userId(), id); // Notificación abstracta
        return id;
    }
}

// Infraestructura - implementaciones concretas
@Repository
class JpaOrderRepository implements OrderRepository { ... }

@Service
class StripePaymentGateway implements PaymentGateway { ... }

@Service
class EmailNotificationService implements NotificationService { ... }
```

**Beneficios logrados**:
- ✅ `PlaceOrderUseCase` testeable 100% unitario (mocks de interfaces)
- ✅ Cambiar Stripe → Adyen = nueva clase `AdyenPaymentGateway`, cero cambios en dominio
- ✅ Cambiar PostgreSQL → MongoDB = nueva clase `MongoOrderRepository`, cero cambios en dominio
- ✅ Test de integración solo para adaptadores; dominio = tests rápidos
- ✅ Equipo de dominio trabaja sin conocer Stripe, JPA, SMTP

## Idea clave

**Abstracción, modularidad y separación de responsabilidades no son "buenas prácticas" opcionales: son la ingeniería misma.** Sin ellas, el software escala en líneas de código pero colapsa en complejidad cognitiva. Con ellas, cada pieza cabe en la cabeza de un desarrollador, se prueba en aislamiento, evoluciona sin romper el resto, y permite que equipos crezcan sin colisionar. El costo inicial de diseñar buenas abstracciones y fronteras se paga exponencialmente en mantenibilidad, testabilidad y capacidad de cambio durante toda la vida del sistema.

## Enlaces
- [[limites-modulos-dependencias|Límites, módulos y dependencias]]

- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Sistemas, componentes e interfaces]]
- [[Cohesión y acoplamiento]]
- [[arquitecturas-en-capas-hexagonal-y-limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[patrones-de-diseno|Patrones de diseño]]
- [[principios-de-diseno|Principios de diseño]]
- [[decisiones-arquitectonicas-y-adr|Decisiones arquitectónicas y ADR]]
- [[refactorizacion|Refactorización]]
- [[Stakeholders y usuarios]]
- [[Requisitos funcionales y no funcionales]]
- [[Historias de usuario y casos de uso]]
- [[Inmutabilidad]]