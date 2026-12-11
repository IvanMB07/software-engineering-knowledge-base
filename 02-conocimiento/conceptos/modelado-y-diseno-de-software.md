---
tipo: concept
ambitos:
  - diseño
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---

# Modelado y diseño de software

El **modelado y diseño de software** es la disciplina que transforma requisitos en estructuras técnicas verificables mediante abstracciones sucesivas. Abarca desde el descubrimiento del dominio hasta la especificación detallada de componentes, usando notaciones estandarizadas (UML, C4, ADR) y principios de cohesión/acoplamiento para gestionar la complejidad inherente. Es el puente entre la arquitectura (decisiones costosas de revertir) y la construcción (código ejecutable), y su calidad determina la mantenibilidad, testabilidad y capacidad de evolución del sistema.

La idea central es que **modelar no es diseñar**: el modelado se centra en la comprensión y comunicación (diagramas conceptuales, modelos de dominio), mientras que el diseño toma decisiones de implementación (contratos, algoritmos, patrones, estructuras de datos). Ambos usan notaciones visuales, pero con propósitos y niveles de abstracción distintos.

## Qué es modelado y diseño

**Definición canónica (SWEBOK v4.0 KA "Software Design"):**
> "Software design is the process of defining the architecture, components, interfaces, and other characteristics of a system or component. It is the process of transforming requirements into a representation of software that can be assessed for quality before implementation begins."

**Definición complementaria (IEEE 1471 / ISO/IEC/IEEE 42010):**
El diseño produce **descripciones de arquitectura** compuestas por **vistas** que abordan **preocupaciones** de **stakeholders** mediante **puntos de vista** estandarizados.

**Síntesis SEKB:** El modelado y diseño es la actividad de crear y refinar representaciones abstractas del sistema (modelos) que capturan decisiones estructurales, de comportamiento y de datos, para validar comprensión, comunicar decisiones, servir como blueprint y gestionar complejidad.

## Niveles de abstracción

| Nivel | Alcance | Notaciones típicas | Stakeholders | Decisiones clave |
|-------|---------|-------------------|--------------|------------------|
| **Contexto / Sistema** | Sistema completo + entorno | C4 Context, Mapa de contexto DDD, Casos de uso alto nivel | Negocio, Producto, Arquitectura | Límites del sistema, actores, integraciones externas |
| **Contenedor / Arquitectónico** | Despliegues, servicios, bases de datos | C4 Container, Vistas lógicas/procesos/despliegue IEEE 1471 | Arquitectura, Tech Leads, DevOps | Estilo (microservicios, monolito, serverless), comunicación, datos, infra |
| **Componente / Diseño alto** | Módulos dentro de un contenedor | C4 Component, Diagrama de paquetes UML | Tech Leads, Desarrolladores senior | Límites de bounded contexts, módulos, interfaces, patrones |
| **Código / Diseño detallado** | Clases, funciones, algoritmos | UML Class/Sequence/State, Código, ADR locales | Desarrolladores | Estructuras de datos, algoritmos, patrones de diseño, APIs internas |

## Notaciones y estándares

| Notación | Propósito principal | Formalidad | Uso SEKB |
|----------|-------------------|------------|----------|
| **UML 2.5** | Estándar OMG para modelado visual | Semi-formal (perfiles, OCL) | Diagramas de clases, secuencia, estados, componentes, despliegue |
| **C4 Model (Simon Brown)** | Arquitectura orientada a desarrolladores | Informal, pragmática | Context, Container, Component, Code — recomendado para docs vivas |
| **ArchiMate** | Arquitectura empresarial | Formal (The Open Group) | Capa de negocio, aplicación, tecnología — para EA |
| **BPMN 2.0** | Procesos de negocio | Formal (OMG) | Workflows, orquestación de servicios |
| **Event Storming / Domain Storytelling** | Descubrimiento colaborativo de dominio | Informal, workshop | Modelado de dominio inicial, bounded contexts |
| **ADR** | Decisiones arquitectónicas documentadas | Texto ligero (Markdown) | Gobernanza de decisiones, trazabilidad |
| **OpenAPI / AsyncAPI / Protobuf** | Contratos de interfaz máquina-leíbles | Formal (esquemas) | Diseño de APIs, contratos de eventos, schema registry |

## Proceso de modelado y diseño

El proceso se organiza en cuatro fases iterativas:

### Fase 1: Descubrimiento y modelado de dominio (Problem Space)
```
Event Storming / Domain Storytelling
    ↓
Identificación: bounded contexts, agregados, entidades, value objects, eventos, políticas
    ↓
Mapa de contextos (Context Map) + Lenguaje ubicuo (Ubiquitous Language)
```
- **Entrada**: Requisitos, stakeholders, conocimiento de dominio
- **Salida**: Modelo de dominio compartido, context map, glosario
- **Técnicas**: Event Storming, DDD strategic design, User Story Mapping
- **Validación**: Walkthroughs con expertos, Example Mapping

### Fase 2: Análisis y arquitectura de solución (Solution Space - Macro)
```
Atributos de calidad (ISO 25010) + Restricciones
    ↓
Decisiones arquitectónicas (ADR): estilo, comunicación, datos, infra, calidad
    ↓
Vistas arquitectura (IEEE 1471): Lógica, Procesos, Despliegue, Implementación, Datos
    ↓
C4 Context + Container diagrams
```
- **Entrada**: Modelo de dominio, atributos priorizados, restricciones
- **Salida**: ADRs, diagramas C4 Container, vistas IEEE 1471, fitness functions
- **Validación**: Architecture Review, ATAM, threat modeling

### Fase 3: Diseño detallado por componente (Solution Space - Micro)
```
Por cada bounded context / componente:
    ↓
Diseño de interfaces (API contracts: OpenAPI, AsyncAPI, gRPC)
    ↓
Modelo de datos (esquema BD, migraciones)
    ↓
Diseño interno: clases, patrones, algoritmos (UML Class/Sequence/State)
    ↓
Tests de contrato y unidad
```
- **Entrada**: Arquitectura aprobada, historias de usuario
- **Salida**: Especificaciones, diagramas UML/C4 Component, contratos, ADRs locales
- **Validación**: Design review, contract testing (Pact), threat modeling

### Fase 4: Validación y retroalimentación continua
| Mecanismo | Qué valida | Frecuencia |
|-----------|------------|------------|
| **Fitness functions (ArchUnit, NetArchTest)** | Reglas arquitectónicas: no ciclos, naming, dependencias | CI en cada PR |
| **Contract testing (Pact, Spring Cloud Contract)** | Compatibilidad APIs/eventos consumidor/proveedor | CI consumidor + proveedor |
| **Model validation (OCL, código generado)** | Consistencia modelos UML → código | Build / pipeline |
| **Architecture Decision Review** | ADRs vigentes vs realidad | Trimestral / hitos |
| **Threat modeling (STRIDE, LINDDUN)** | Seguridad en diseño | Por feature crítica + revisión anual |

## Ejemplo: E-commerce con Event Storming → Clean Architecture

**Event Storming (2h, expertos + devs):**
- Eventos: OrderPlaced, PaymentAuthorized, InventoryReserved, OrderShipped, OrderCancelled
- Agregados: Order, Payment, Shipment, Inventory
- Políticas: "Reservar stock al confirmar pago", "Notificar cliente al enviar"
- Context Map: CATÁLOGO, PEDIDOS, PAGOS, INVENTARIO, NOTIFICACIONES, USUARIOS

**Caso de uso PlaceOrder (Clean Architecture):**
```mermaid
sequenceDiagram
    actor Client
    participant Controller as REST Controller
    participant UC as PlaceOrderUseCase
    participant OrderRepo as OrderRepository (port)
    participant PaymentGW as PaymentGateway (port)
    participant EventBus as EventBus (port)
    Client->>Controller: POST /orders {cartId, address, paymentMethod}
    Controller->>UC: execute(PlaceOrderCommand)
    UC->>UC: validate(cart)
    UC->>UC: calculateTotal(cart)
    UC->>PaymentGW: charge(total, method)
    PaymentGW-->>UC: Charge
    UC->>OrderRepo: save(Order)
    OrderRepo-->>UC: OrderId
    UC->>EventBus: publish(OrderCreated)
    UC-->>Controller: OrderId
    Controller-->>Client: 201 {orderId}
```

**Contrato OpenAPI 3.1:**
```yaml
POST /orders:
  operationId: createOrder
  requestBody:
    content:
      application/json:
        schema:
          $ref: '#/components/schemas/CreateOrderRequest'
  responses:
    '201':
      description: Order created
      content:
        application/json:
          schema:
            $ref: '#/components/schemas/OrderCreatedResponse'
    '409': {description: Idempotency key conflict}
    '422': {description: Validation error}
```

**ADR-015 (extracto):**
```markdown
## ADR-015: Puertos y adaptadores para PlaceOrder

### Contexto
Testear lógica de negocio sin Stripe, JPA, Kafka en tests unitarios.

### Decisión
PlaceOrderUseCase depende de interfaces (puertos): OrderRepository, PaymentGateway, EventBus.
Infraestructura implementa adaptadores: JpaOrderRepository, StripePaymentGateway, KafkaEventBus.

### Consecuencias
+ Tests unitarios 100% rápidos (mocks en memoria)
+ Cambio Stripe→Adyen = nuevo adaptador, 0 cambios en dominio
+ Cambio PostgreSQL→MongoDB = nuevo repositorio, 0 cambios en dominio
```

**Validación arquitectónica (ArchUnit):**
```java
@ArchTest
static final ArchRule domain_no_depende_infra = noClasses()
    .that().resideInAPackage("..domain..")
    .should().dependOnClassesThat().resideInAnyPackage("..infra..", "..adapter..");

@ArchTest
static final ArchRule capas_respetan_dip = layeredArchitecture()
    .layer("Controller").definedBy("..controller..")
    .layer("UseCase").definedBy("..usecase..")
    .layer("Domain").definedBy("..domain..")
    .layer("Port").definedBy("..port..")
    .layer("Adapter").definedBy("..adapter..")
    .whereLayer("Controller").mayOnlyAccessLayers("UseCase", "Port")
    .whereLayer("UseCase").mayOnlyAccessLayers("Domain", "Port")
    .whereLayer("Domain").mayNotAccessLayers("Controller", "UseCase", "Adapter")
    .whereLayer("Adapter").mayOnlyAccessLayers("Port");
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **Modelado = Diseño** | Modelado = comprensión/comunicación (diagramas conceptuales). Diseño = decisiones de implementación (contratos, algoritmos, patrones) |
| **UML = Diseño** | UML es una notación; el diseño son las decisiones que UML puede representar. Código también es diseño |
| **Diagramas = Código** | Los diagramas se desincronizan; la única verdad es el código. Docs como código (Mermaid, PlantUML, Structurizr) mitigan esto |
| **Over-modelado = rigor** | Exceso de diagramas antes de validar con código real = analysis paralysis. Time-boxing, YAGNI, último momento responsable |
| **Modelo único para todos** | Diferentes stakeholders necesitan diferentes vistas (IEEE 1471: concerns → viewpoints → views). No un diagrama monolítico |

## Idea clave

El modelado y diseño no son ceremonias documentales: son **herramientas de pensamiento** que permiten tomar decisiones informadas antes de comprometer código. Su valor no está en la cantidad de diagramas, sino en hacer **explícitas** las decisiones, **validarlas** temprano (fitness functions, contract testing) y **mantenerlas alineadas** con la realidad (docs como código, arquitectura evolutiva). Sin modelado disciplinado, la arquitectura emerge por accidente; con él, la arquitectura es una hipótesis que se prueba y refina continuamente.

## Enlaces

- [[MOC - Diseño y Construcción]]
- [[MOC - Arquitectura]]
- [[MOC - Fundamentos]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Inmutabilidad]]
- [[Sistemas, componentes e interfaces]]
- [[que-es-arquitectura-y-que-decisiones-incluye|Qué es arquitectura y qué decisiones incluye]]
- [[Complejidad y gestión de la complejidad]]
- *Patrones de diseño* (pendiente en MOC Diseño y Construcción)
- *Principios de diseño* (pendiente en MOC Diseño y Construcción)
- *Domain-Driven Design (DDD)* (pendiente en MOC Diseño y Construcción)
- *Arquitecturas en capas, hexagonal y limpia* (pendiente en MOC Arquitectura)
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]

> **Nota**: Los temas indicados como pendientes se mantienen como texto; no se representan como wikilinks hasta que exista una nota específica integrada en los MOCs correspondientes.