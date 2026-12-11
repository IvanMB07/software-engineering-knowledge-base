---
tipo: concept
ambitos:
  - fundamentos
estado: draft
fuentes:
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---

# Sistemas, componentes e interfaces

Un **sistema** es un conjunto de elementos interrelacionados que trabajan juntos para cumplir un propósito común. En ingeniería de software, el sistema es el todo que entregamos y operamos; los **componentes** son sus partes constituyentes con responsabilidades bien definidas; y las **interfaces** son los contratos que permiten que los componentes colaboren sin conocer sus detalles internos.

La idea central es que la ingeniería de software no construye programas monolíticos, sino **sistemas descompuestos en componentes que se comunican a través de interfaces estables**. Esta descomposición es lo que permite manejar la complejidad, evolucionar partes independientemente y razonar sobre el comportamiento del todo.

## Qué entendemos por sistema, componente e interfaz

### Sistema

En el contexto de la ingeniería de software, un sistema es:

- Un **conjunto de componentes** (software, hardware, datos, personas, procesos) que interactúan.
- Delimitado por un **límite** (boundary) que lo separa de su entorno.
- Dotado de **propiedades emergentes** (rendimiento, seguridad, usabilidad, fiabilidad) que *no* existen en los componentes por separado.
- Sometido a **restricciones** (tiempo, presupuesto, regulación, tecnología, organización).

> **Ejemplo**: Una plataforma de comercio electrónico es un sistema. Sus componentes incluyen: frontend web, API gateway, servicio de catálogo, servicio de pedidos, pasarela de pagos, base de datos, motor de búsqueda, sistema de recomendaciones, infraestructura cloud. La propiedad emergente "disponibilidad 99.99%" no está en ningún componente individual; surge de su interacción, redundancia, observabilidad y diseño de fallos.

### Componente

Un componente es una **unidad de composición** con:

- **Responsabilidad única y cohesiva** (Single Responsibility Principle a nivel arquitectónico).
- **Interfaz explícita** (contrato) que define *qué* ofrece y *cómo* se usa.
- **Ocultamiento de información** (encapsulamiento): los detalles de implementación son privados.
- **Sustituibilidad**: puede reemplazarse por otro que cumpla el mismo contrato sin afectar al resto.
- **Vida propia**: puede desarrollarse, probarse, versionarse, desplegarse y escalar independientemente (en mayor o menor grado).

> **Tipos de componentes**:
> - **Módulo/biblioteca**: unidad de código enlazada en tiempo de compilación (ej: `libcrypto.so`, `lodash`).
> - **Servicio/microservicio**: proceso independiente que expone API remota (HTTP/gRPC/msg queue).
> - **Módulo de infraestructura**: base de datos, caché, cola de mensajes, CDN, load balancer.
> - **Componente COTS/off-the-shelf**: software de terceros integrado vía API (ej: Stripe, Auth0, Elasticsearch).
> - **Subsistema**: agregado de componentes que forma una unidad funcional mayor (ej: "módulo de facturación").

### Interfaz

Una interfaz es el **contrato** que media entre un componente y sus consumidores. Define:

| Elemento | Descripción |
|----------|-------------|
| **Signatura** | Operaciones, parámetros, tipos de retorno, códigos de error |
| **Semántica** | Qué hace cada operación, precondiciones, postcondiciones, invariantes |
| **Protocolos** | Transporte (HTTP/2, gRPC, AMQP, WebSocket), serialización (JSON, Protobuf, Avro), autenticación |
| **Contratos de datos** | Esquemas (OpenAPI, Protobuf, JSON Schema, Avro), versionado, compatibilidad |
| **Calidad de servicio (QoS)** | Latencia, throughput, disponibilidad, rate limits, timeouts, retries |
| **Evolución** | Políticas de versionado (semver, *breaking changes*, deprecation policy) |

> **Principio clave**: **Programar a interfaces, no a implementaciones**. El consumidor depende de la abstracción (interfaz), no del concreto. Esto permite: testing con mocks/stubs, evolución independiente, sustitución de implementaciones, composición flexible.

## Descomposición: principios y criterios

La decisión de *cómo* partir un sistema en componentes es una de las decisiones arquitectónicas más impactantes. No hay receta única, pero sí principios guía:

### 1. Cohesión alta, acoplamiento bajo

| Métrica | Deseable | Evitar |
|---------|----------|--------|
| **Cohesión** | Funcional (todas las operaciones sirven un mismo propósito), secuencial, comunicacional | Coincidental, lógica, temporal |
| **Acoplamiento** | Por datos (intercambio de DTOs), por mensaje (eventos) | Por contenido (acceso a variables internas), por control (flags que dictan flujo), global (variables globales), híbrido |

> **Regla práctica**: Si cambiar el componente A *obliga* a cambiar el componente B, hay acoplamiento excesivo.

### 2. Principio de responsabilidad única (SRP) a nivel de componente

Un componente debe tener **una razón para cambiar**. Si un componente cambia por motivos de negocio *y* por motivos técnicos (ej: cambio de BD + cambio de regla de facturación), hay dos responsabilidades → dividir.

### 3. Ocultamiento de información (Parnas, 1972)

Cada componente debe **exponer lo mínimo necesario** (Principio de Mínimo Privilegio aplicado a arquitectura). Detalles de: algoritmos, estructuras de datos, tecnología de persistencia, protocolos internos, deben ser *privados*.

### 4. Sustituibilidad (Liskov a nivel de componente)

Si el componente B implementa la misma interfaz que A, el sistema debe seguir funcionando al sustituir A por B. Esto exige: contratos estables, tests de contrato, *semantic versioning*.

### 5. Independecia de despliegue (cuando sea posible)

Si dos componentes cambian a ritmos distintos, por equipos distintos, o requieren escalado distinto → **deben ser despliegables independientemente** (servicios separados). Si cambian juntos, por el mismo equipo, y escalan igual → **pueden ser un mismo despliegue** (módulos en un mismo proceso).

## Estilos de descomposición

| Estilo | Granularidad | Comunicación | Casos de uso típicos |
|--------|--------------|--------------|----------------------|
| **Monolito modular** | Módulos/librerías en mismo proceso | Llamadas de función, DI | Equipos pequeños, dominio cohesionado, baja necesidad de escalado diferenciado |
| **Arquitectura en capas** | Capas (presentación, dominio, datos) | Llamadas descendentes, *dependency inversion* | Separación de concerns clásica, migración gradual |
| **Hexagonal / Puertos y adaptadores** | Núcleo de dominio + adaptadores | Puertos (interfaces) + adaptadores (implementaciones) | Testabilidad, desacoplamiento de infraestructura |
| **Microservicios** | Servicios independientes | HTTP/gRPC, mensajería asíncrona | Equipos autónomos, escalado diferenciado, polyglot, despliegue continuo |
| **Arquitectura orientada a eventos (EDA)** | Servicios + event bus | Eventos asíncronos (Kafka, RabbitMQ, EventBridge) | Desacoplamiento temporal, auditoría, CQRS, saga |
| **Microfrontends** | Fragmentos de UI | Composition en runtime (Web Components, Module Federation, iframes) | Equipos full-stack autónomos, migración legacy |

> **No hay estilo "mejor"**. La elección depende de: tamaño del equipo, madurez DevOps, criticidad, necesidad de escalado, heterogeneidad tecnológica, gobernanza organizativa.

## Interfaces: diseño y gobierno

### Tipos de interfaz según visibilidad

| Tipo | Visibilidad | Ejemplos |
|------|-------------|----------|
| **Pública / Externa** | Clientes externos, partners | API REST pública, webhooks, portal desarrolladores |
| **Interna / Privada** | Servicios internos, equipos | gRPC interno, colas Kafka topics, shared libraries |
| **De plataforma** | Infraestructura, cross-cutting | AuthZ service, logging, metrics, feature flags, secret manager |

### Contratos de datos: versionado y compatibilidad

| Estrategia | Cuándo | Reglas |
|------------|--------|--------|
| **Semantic Versioning (MAJOR.MINOR.PATCH)** | APIs versionadas en URL/header | MAJOR = breaking, MINOR = backward-compatible, PATCH = bugfix |
| **Consumer-Driven Contracts (CDC)** | Microservicios, equipos autónomos | Consumidor publica *pact*; proveedor valida en CI |
| **Schema Evolution (Avro/Protobuf)** | Mensajería, gRPC | Solo añadir campos opcionales; nunca eliminar/renombrar requeridos |
| **API Versioning en URL** | APIs públicas web | `/v1/`, `/v2/`; deprecation policy documentada (12-18 meses) |

### Government de interfaces

| Práctica | Propósito |
|----------|-----------|
| **API Registry / Catalog** | Descubrimiento, documentación, ownership, lifecycle |
| **Consumer-Driven Contract Testing** (Pact, Spring Cloud Contract) | Detectar breaking changes en CI |
| **API Linting** (Spectral, vacuum) | Estilo,命名, security, versioning consistente |
| **Deprecation Policy** | Comunicar, migrar, retirar con SLA |
| **Observabilidad por contrato** | Métricas por operación (latencia, errores, throughput) |

## Patrones de interacción entre componentes

| Patrón | Sincronía | Acoplamiento | Caso de uso |
|--------|-----------|--------------|-------------|
| **Request/Response (RPC, REST, gRPC)** | Síncrona | Temporal (timeout) | Consultas, comandos con respuesta inmediata |
| **Async Messaging (Colas, Topics)** | Asíncrona | Desacoplada temporalmente | Comandos fire-and-forget, event notification, trabajo pesado |
| **Event Sourcing + CQRS** | Asíncrona (event log) | Desacoplada (eventos inmutables) | Auditoría, rebuild de estado, temporal queries |
| **Saga / Coreografía** | Asíncrona (coreografiada) | Desacoplada | Transacciones distribuidas sin coordinador central |
| **Saga / Orquestación** | Asíncrona (orquestador central) | Controlada | Transacciones complejas con compensaciones |
| **Callback / Webhook** | Asíncrona (push) | Acoplamiento temporal | Notificaciones a terceros, async completion |
| **Polling / Long-polling** | Síncrona (cliente pull) | Temporal | Cuando push no es posible (firewalls, legacy) |

## Visualización: sistema descompuesto

```mermaid
flowchart LR
    subgraph Sistema[Sistema: Plataforma E-commerce]
        direction TB
        FE[Frontend Web / Mobile]
        GW[API Gateway\nAuthZ, Rate Limit, Routing]
        
        subgraph Servicios[Servicios de Dominio]
            CAT[Catálogo\nProductos, Búsqueda]
            ORD[Pedidos\nCarrito, Checkout]
            PAY[Pagos\nIntegración PSP]
            USR[Usuarios\nPerfil, AuthN]
            INV[Inventario\nStock, Reservas]
            NOT[Notificaciones\nEmail, Push, SMS]
        end
        
        subgraph Datos[Capa de Datos]
            PG[(PostgreSQL<br/>Transaccional)]
            ES[(Elasticsearch<br/>Búsqueda)]
            RED[(Redis<br/>Caché, Sesiones)]
            KAFKA[/Kafka\nEvent Bus/]
        end
        
        subgraph Infra[Infraestructura Compartida]
            AUTH[AuthZ Service\nOIDC, RBAC]
            CFG[Config Service\nFeature Flags]
            SEC[Secret Manager]
            OBS[Observabilidad\nLogs, Métricas, Traces]
        end
    end
    
    FE --> GW
    GW --> CAT & ORD & PAY & USR & INV & NOT
    CAT --> PG & ES & RED
    ORD --> PG & KAFKA & RED
    PAY --> PG & KAFKA
    USR --> PG & RED
    INV --> PG & KAFKA
    NOT --> KAFKA
    
    CAT -.-> AUTH & CFG & SEC & OBS
    ORD -.-> AUTH & CFG & SEC & OBS
    PAY -.-> AUTH & CFG & SEC & OBS
    USR -.-> AUTH & CFG & SEC & OBS
    INV -.-> AUTH & CFG & SEC & OBS
    NOT -.-> AUTH & CFG & SEC & OBS
    
    style GW fill:#f9f,stroke:#333
    style KAFKA fill:#ff9,stroke:#333
    style AUTH fill:#9f9,stroke:#333
```

## Trade-offs en la descomposición

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Más componentes (micro)** | Despliegue independiente, escalado granular, aislamiento de fallos, autonomía de equipos | Complejidad operativa (red, observabilidad, debugging distribuido), latencia de red, consistencia eventual, overhead de contratos |
| **Pocos componentes (macro/monolito)** | Simplicidad operativa, transacciones ACID simples, latencia baja, refactoring fácil | Acoplamiento temporal/despliegue, escalado todo-o-nada, fallo único afecta todo, conflictos de merge |
| **Interfaces síncronas (RPC/REST)** | Simplicidad mental, request-response natural, debugging fácil | Acoplamiento temporal, cascada de fallos, timeouts, latencia acumulada |
| **Interfaces asíncronas (eventos)** | Desacoplamiento temporal, resiliencia, escalabilidad, auditoría natural | Complejidad mental (eventual consistency), debugging difícil (traces distribuidos), duplicación de lógica (idempotencia, ordering) |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Componente = Microservicio** | Un componente puede ser una librería, un módulo, un servicio. Microservicio es *un estilo* de componente desplegable independientemente. |
| **Interfaz = API REST** | Una interfaz puede ser una llamada de función, una cola de mensajes, un evento, un archivo compartido, un contrato gRPC. REST es *un protocolo*. |
| **Descomposición = Microservicios** | Puedes descomponer bien en un monolito modular. La descomposición es el *qué*; microservicios es el *cómo* de despliegue. |
| **Más componentes = mejor arquitectura** | Cada frontera de componente añade coste (red, serialización, testing de contrato, observabilidad). La arquitectura óptima minimiza *complejidad total*, no número de componentes. |
| **Interfaz = solo signaturas** | Una interfaz completa incluye: semántica, QoS, contratos de datos, versionado, políticas de error, ciclo de vida. |

## Ejemplo: diseñar la interfaz del servicio de Pedidos

**Contexto**: Servicio `orders` en arquitectura de microservicios. Clientes: `frontend`, `cart`, `payments`, `notifications`.

**Requisitos de la interfaz**:
- Crear pedido (idempotente, con carrito + dirección + pago)
- Consultar estado (polling + webhook)
- Cancelar (si no procesado)
- Historial por usuario
- Eventos: `OrderCreated`, `OrderPaid`, `OrderShipped`, `OrderCancelled`

**Diseño de contrato (OpenAPI 3.1 + AsyncAPI para eventos)**:

```yaml
# POST /orders
requestBody:
  content:
    application/json:
      schema:
        type: object
        required: [cartId, shippingAddress, paymentMethodId]
        properties:
          cartId: { type: string, format: uuid }
          shippingAddress: { $ref: '#/components/schemas/Address' }
          paymentMethodId: { type: string, format: uuid }
          idempotencyKey: { type: string, format: uuid }
responses:
  '201':
    description: Pedido creado
    content:
      application/json:
        schema:
          $ref: '#/components/schemas/Order'
  '409':
    description: Idempotency key ya usada
  '422':
    description: Validación fallida (carrito vacío, stock insuficiente)
```

**Eventos publicados (Kafka topics)**:

```json
// orders.events.created
{
  "eventId": "uuid",
  "eventType": "OrderCreated",
  "timestamp": "2026-01-15T10:30:00Z",
  "payload": {
    "orderId": "uuid",
    "userId": "uuid",
    "totalAmount": 129.99,
    "currency": "EUR",
    "items": [...]
  }
}
```

**Políticas de gobierno**:
- Contrato versionado en `/v1/`, `/v2/` en URL
- CDC tests con Pact en CI del consumidor (`frontend`, `payments`)
- Schema registry (Confluent) para eventos Avro
- Deprecation policy: 12 meses, comunicación por Slack + email a owners
- Observabilidad: métricas RED (Rate, Errors, Duration) por endpoint + consumer lag en Kafka

## Idea clave

La arquitectura de un sistema de software **es, fundamentalmente, el diseño de sus componentes y las interfaces que los conectan**. Una buena descomposición aísla lo que cambia por razones distintas, expone contratos estables y mínimos, y permite que cada parte evolucione sin romper el todo. La interfaz es el *contrato social* entre componentes: si el contrato es claro, estable y testeable, el sistema es mantenible; si es difuso, filtrado o frágil, el sistema se vuelve rígido y frágil.

## Enlaces
- [[limites-modulos-dependencias|Límites, módulos y dependencias]]
- [[monolitos-y-sistemas-distribuidos|Monolitos y sistemas distribuidos]]

- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[arquitecturas-en-capas-hexagonal-y-limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[Microservicios]]
- [[comunicacion-sincrona-y-asincrona|Comunicación síncrona y asíncrona]]
- [[eventos-y-mensajeria|Eventos y mensajería]]
- [[decisiones-arquitectonicas-y-adr|Decisiones arquitectónicas y ADR]]
- [[Stakeholders y usuarios]]
- [[Historias de usuario y casos de uso]]
- [[Descubrimiento, análisis y especificación de requisitos]]