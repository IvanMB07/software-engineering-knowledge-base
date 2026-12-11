---
tipo: concept
ambitos:
  - diseño
  - arquitectura
estado: draft
fuentes:
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---

# API y contratos

Una **API (Application Programming Interface)** es el contrato técnico que define cómo dos componentes de software interactúan: operaciones disponibles, formatos de datos, protocolos de comunicación, semántica de errores y políticas de evolución. Un **contrato** materializa esa API en artefactos verificables (OpenAPI, Protobuf, AsyncAPI, JSON Schema) que permiten validación automática, testing de consumidores (Consumer-Driven Contracts), gobernanza de versiones y seguridad. Este concepto es transversal a **diseño** (interfaces limpias, acoplamiento bajo) y **arquitectura** (límites de bounded contexts, estilos de comunicación, resiliencia, observabilidad).

La idea central es que **la interfaz es el punto de contacto** entre un componente y su entorno (Parnas 1972). Una API bien diseñada expone *qué* hace el componente, no *cómo* lo hace, y un contrato verificable transforma esa interfaz en un artefacto gobernable que herramientas pueden consumir para validación, testing, documentación y gobernanza.

## Qué es una API y un contrato

**API (Application Programming Interface)**: Conjunto de definiciones y protocolos que permite la comunicación entre dos componentes de software. Una API especifica **qué** operaciones están disponibles, **cómo** invocarlas (parámetros, formato), **qué** respuestas esperar (datos, códigos de estado, errores) y **bajo qué condiciones** (autenticación, rate limits, SLAs).

**Contrato**: Representación formal, verificable y versionable de una API. Materializa la interfaz en artefactos que herramientas pueden consumir: validación de payloads, generación de código (clientes, servidores, mocks), testing automatizado (contract testing), linting de estilo, detección de breaking changes, documentación viva. Ejemplos: OpenAPI 3.x (REST/HTTP), Protobuf/gRPC (RPC binario), AsyncAPI (eventos/mensajería), JSON Schema (datos), GraphQL SDL (GraphQL).

**Especificación**: Documento técnico (legible por máquina y humano) que describe la API en un formato estandarizado. Diferencia clave: la especificación es el *artefacto*; el contrato es el *acuerdo semántico y operacional* entre proveedor y consumidor, que incluye versionado, políticas de deprecación, SLA, ownership y gobernanza.

**Interfaz**: En el sentido de Parnas (1972) e IEEE 1471, la interfaz es el **punto de contacto** entre un componente y su entorno. Define la **signatura** (operaciones, tipos), la **semántica** (pre/post-condiciones, invariantes), los **protocolos** (transporte, serialización, auth), los **contratos de datos** (esquemas, compatibilidad), la **calidad de servicio** (latencia, disponibilidad, throughput) y la **evolución** (versionado, deprecación).

**Relación API/Contrato/Interfaz**:
- La **interfaz** es el concepto arquitectónico (el "puerto" en arquitectura hexagonal).
- La **API** es la realización concreta de esa interfaz para un estilo de comunicación (HTTP, gRPC, mensajería).
- El **contrato** es el artefacto gobernado que captura la API para tooling y compliance.

## Estilos de API

| Estilo | Paradigma | Transporte | Serialización | Casos de uso típicos | Acoplamiento |
|--------|-----------|------------|---------------|----------------------|--------------|
| **REST / Resource-oriented** | Recursos + verbos HTTP | HTTP/1.1, HTTP/2 | JSON (predominante), XML | APIs públicas, CRUD, web/mobile, cacheable | Bajo (estándar web, HATEOAS opcional) |
| **GraphQL** | Consulta flexible, esquema tipado | HTTP (POST), WebSockets (subscripciones) | JSON | UIs con necesidades variables, agregación, mobile (under/over-fetching) | Medio (esquema único, pero consultas acoplan a estructura) |
| **gRPC** | RPC orientado a contratos (Protobuf) | HTTP/2 | Protobuf (binario, schema-first) | Microservicios internos, alto rendimiento, streaming, polyglot | Medio-Alto (contrato estricto, codegen obligatorio) |
| **SOAP / WS-*** | RPC basado en XML, estándares WS-* | HTTP, SMTP, otros | XML (SOAP Envelope) | Enterprise legacy, WS-Security, transacciones distribuidas (WS-AT) | Alto (verboso, acoplamiento a WSDL/XSD) |
| **AsyncAPI / Event-driven** | Eventos / comandos asíncronos | Kafka, RabbitMQ, MQTT, AMQP, HTTP Webhooks | Avro, Protobuf, JSON Schema, CloudEvents | EDA, CQRS, Event Sourcing, saga, auditoría, desacoplamiento temporal | Bajo (eventos inmutables, schema evolution) |
| **WebSocket / Server-Sent Events** | Bidireccional / Push servidor | WS (TCP), SSE (HTTP) | JSON, MsgPack, Protobuf | Tiempo real, notificaciones, trading, gaming, collaboration | Medio (estado de conexión, reconexión) |
| **tRPC / Type-safe RPC** | RPC inferido desde tipos TypeScript | HTTP | JSON | Full-stack TypeScript (Next.js, React), DX óptima | Bajo (tipos compartidos, sin codegen) |

**Nota**: La elección no es binaria. Sistemas reales combinan estilos: REST público + gRPC interno + AsyncAPI para eventos + GraphQL para BFF (Backend for Frontend).

## Contratos: Formatos y Herramientas

| Formato | Estilo asociado | Schema-first / Code-first | Validación | Codegen | Ecosistema maduro |
|---------|-----------------|---------------------------|------------|---------|-------------------|
| **OpenAPI 3.0/3.1** | REST/HTTP | Ambos (spec-first recomendado) | Sí (Spectral, vacuum, oas-validator) | Sí (OpenAPI Generator, swagger-codegen, oazapfts) | Muy alto |
| **AsyncAPI 2.x/3.x** | Event-driven / Mensajería | Spec-first | Sí (asyncapi-validator) | Sí (generadores para Java, Go, JS, Python, Markdown) | Alto |
| **Protocol Buffers (Protobuf)** | gRPC, mensajería binaria | Schema-first (`.proto`) | Sí (protoc, buf) | Sí (protoc plugins: Go, Java, Python, TS, Rust, C++, etc.) | Muy alto |
| **JSON Schema (Draft 2020-12)** | REST, configuración, validación genérica | Schema-first | Sí (ajv, jsonschema, hyperjump) | Parcial (quicktype, json-schema-to-typescript) | Alto |
| **GraphQL SDL (Schema Definition Language)** | GraphQL | Schema-first (SDL) o Code-first (resolvers) | Sí (introspection, graphql-val) | Sí (graphql-codegen, Apollo) | Alto |
| **Avro** | Kafka, mensajería, big data | Schema-first (`.avsc`, `.avdl`) | Sí (schema registry) | Sí (avrogen, fastavro) | Alto (Confluent Schema Registry) |
| **CloudEvents 1.0** | Eventos cloud-native | Spec-first (JSON/YAML) | Sí (cloudevents-sdk) | Parcial | Creciente (CNCF) |

**Gobernanza de contratos (tooling)**:
- **Linting / Style guides**: Spectral (OpenAPI/AsyncAPI), vacuum, buf (Protobuf) — reglas de naming, versionado, security, breaking changes.
- **Schema Registry**: Confluent Schema Registry (Avro/Protobuf/JSON Schema), Apicurio, Buf Schema Registry — almacenamiento versionado, compatibilidad (BACKWARD, FORWARD, FULL, NONE), validación en produce/consume.
- **Breaking change detection**: `oasdiff`, `openapi-diff`, `buf breaking`, `asyncapi-diff` — integrados en CI/CD para bloquear PRs con cambios incompatibles.
- **Documentación viva**: Redoc, Scalar, Stoplight Elements, Swagger UI — generados desde spec, siempre sincronizados.

## Versionado: Estrategias y Compatibilidad

| Estrategia | Mecanismo | Ventajas | Desventajas | Cuándo usar |
|------------|-----------|----------|-------------|-------------|
| **URL Versioning** | `/v1/orders`, `/v2/orders` | Explícito, cacheable, fácil debugging | Fragmenta URL, obliga a migrar clientes | APIs públicas, breaking changes frecuentes |
| **Header Versioning** | `Accept: application/vnd.myapi.v2+json` | URLs limpias, content negotiation | Menos visible, cache complexo | APIs con versiones menores frecuentes |
| **Query Param** | `/orders?version=2` | Simple, testable en browser | No RESTful, cache issues | APIs internas simples, prototipos |
| **Semantic Versioning (SemVer) en contrato** | `info.version: "2.1.0"` en OpenAPI | Comunica intención (MAJOR=breaking, MINOR=additive, PATCH=fix) | No fuerza aislamiento técnico | Siempre, como metadato obligatorio |
| **Consumer-Driven Contracts (CDC)** | Pact, Spring Cloud Contract | Detecta breaking *reales* (lo que consumidores usan), no teóricos | Requiere infra CI, cultura de ownership compartido | Microservicios, equipos autónomos, evolución continua |

**Compatibilidad (dirección)**:
- **Backward compatibility (compatibilidad hacia atrás)**: Nuevo proveedor funciona con consumidores viejos. *Regla*: Solo añadir campos opcionales, nunca eliminar/renombrar requeridos, nunca cambiar tipos de forma incompatible. Es lo que garantiza **rolling deployments** sin downtime.
- **Forward compatibility (compatibilidad hacia adelante)**: Consumidores nuevos funcionan con proveedor viejo. *Regla*: Consumidores ignoran campos desconocidos (tolerant reader), usan defaults. Clave para **canary releases** y **feature flags**.
- **Full compatibility**: Ambos sentidos. Ideal pero restrictivo.

**Política de deprecación recomendada**:
1. Anunciar con 12-18 meses de antelación (headers `Deprecation: true`, `Sunset: <date>`, `Link: <docs>; rel="deprecation"`).
2. Mantener versión antigua operativa (sin nuevas features).
3. Métricas de adopción por versión (`api_version` label en Prometheus).
4. Comunicación proactiva a owners de consumidores (Slack, email, portal desarrolladores).
5. Retirar solo cuando uso < umbral (ej: <1% tráfico, 0 consumers activos).

## Diseño: Patrones y Principios

| Patrón | Descripción | Ventajas | Trade-offs |
|--------|-------------|----------|------------|
| **Resource-oriented (REST)** | Sustantivos (recursos) + verbos HTTP (GET, POST, PUT, PATCH, DELETE). Subrecursos anidados (`/orders/{id}/items`). HATEOPS opcional para descubribilidad. | Intuitivo, cacheable (GET), estándar web, tooling universal | Over-fetching/under-fetching, n+1 requests, verbos limitados para operaciones complejas |
| **RPC / Action-oriented** | Verbos en URL o cuerpo (`/orders/{id}/cancel`, `POST /rpc { "method": "cancelOrder" }`). gRPC natural. | Expresivo para comandos no-CRUD, semántica de negocio clara | Menos cacheable, acoplamiento a operaciones, descubribilidad menor |
| **CQRS (Command Query Responsibility Segregation)** | Separar modelo de escritura (Commands) y lectura (Queries). Commands → eventos → proyecciones → Queries. | Escalado independiente, modelos optimizados, auditoría natural (event log) | Complejidad (eventual consistency), duplicación, debugging distribuido |
| **Event-driven / AsyncAPI** | Comandos y eventos en topics/colas. Contratos en AsyncAPI + Avro/Protobuf. Schema registry obligatorio. | Desacoplamiento temporal, resiliencia, replay, auditoría, polyglot | Eventual consistency, idempotencia obligatoria, ordering complejo, tooling menos maduro que REST |
| **BFF (Backend for Frontend)** | API específica por cliente (web, mobile, partner). Agrega, transforma, filtra. GraphQL o REST dedicado. | Optimizado por cliente, evita over-fetching, ownership de UI team | Duplicación de lógica, más superficies de API, governance |
| **API Gateway pattern** | Punto de entrada único: routing, authZ, rate limit, transformación, composición, observabilidad. | Cross-cutting centralizado, seguridad, canary, protocol translation | Single point of failure (mitigar HA), latencia añadida, configuración compleja |

**Principios de diseño de APIs (basados en [[Abstracción, modularidad y separación de responsabilidades]] y [[Cohesión y acoplamiento]])**:
1. **Ocultamiento de información (Parnas)**: Exponer *qué*, no *cómo*. No filtrar IDs de BD, estructura de tablas, nombres de colas, tecnologías internas.
2. **Cohesión funcional**: Cada endpoint/operación sirve un caso de uso cohesivo. Evitar "god endpoints" con flags de control.
3. **Acoplamiento por datos/mensaje**: Intercambiar DTOs/eventos inmutables, no objetos de dominio ni referencias internas.
4. **Principio de menor sorpresa**: Convenciones consistentes (naming, paginación, errores, versionado). [[Manejo de errores]] define taxonomía y códigos HTTP mapeados.
5. **Idempotencia en mutaciones**: `POST` con `Idempotency-Key` para retry seguro. `PUT`/`DELETE` idempotentes por definición.
6. **Paginación consistente**: Cursor-based (opaco, estable) vs offset/limit (simple, pero inestable en datos mutables).
7. **Filtering, sorting, field selection**: `?fields=id,name,price&filter[status]=active&sort=-createdAt` — estándar de facto (JSON:API, Google API Improvement Proposals).

## Gobernanza: Schema Registry, Contract Testing, CDC

| Práctica | Herramientas | Qué resuelve | Integración CI/CD |
|----------|--------------|--------------|-------------------|
| **Schema Registry** | Confluent Schema Registry, Apicurio, Buf Schema Registry, AWS Glue Schema Registry | Almacenar, versionar, validar compatibilidad (BACKWARD/FORWARD/FULL) en produce/consume | `mvn schema-registry:register`, `buf push`, GitHub Actions |
| **Consumer-Driven Contract Testing (Pact)** | Pact (Ruby, JS, JVM, Go, .NET, Python), Pactflow (SaaS), Spring Cloud Contract | Consumidor define expectativas (pact), proveedor valida en CI. Detecta breaking changes *reales* antes de deploy. | `pact:verify` en pipeline proveedor; `pact:publish` en consumidor. Broker central (Pactflow) para visibilidad. |
| **Provider-Driven Contract Testing** | Spring Cloud Contract (Groovy DSL), OpenAPI validation tests | Proveedor publica contrato, consumidor valida. Más simple pero menos realista. | Tests generados desde spec en pipeline consumidor. |
| **API Linting / Style Enforcement** | Spectral (OpenAPI/AsyncAPI), vacuum, buf lint, graphql-schema-linter | Consistencia organizacional: naming, versionado, security, descripciones, ejemplos, deprecation. | `spectral lint openapi.yaml` en PR gate; `buf breaking` contra `main`. |
| **API Catalog / Registry** | Backstage (Spotify), Port, Cortex, Apigee, Kong Konnect, Postman, Stoplight | Descubrimiento, ownership, lifecycle, documentación, métricas, deprecation tracking. | Source of truth para developers; integra con CI/CD para validar ownership antes de deploy. |
| **Observabilidad por contrato** | OpenTelemetry + semantic conventions (http.route, rpc.method, messaging.operation), Prometheus labels `api_version`, `operation` | Métricas RED (Rate, Errors, Duration) por operación/versión, alertas SLO, debugging distribuido. | Instrumentación automática (OTel auto-instrumentation) + manual en boundary. |

**Madurez de gobernanza (modelo evolutivo)**:
1. **Nivel 0**: Sin contratos formales (código como contrato). Alto riesgo.
2. **Nivel 1**: OpenAPI/AsyncAPI escritos a mano, docs generadas. Validación manual.
3. **Nivel 2**: Spec-first obligatorio, linting en CI, schema registry para eventos, breaking change detection automatizado.
4. **Nivel 3**: CDC (Pact) en todos los límites de servicio, API catalog con ownership, deprecation policy aplicada, observabilidad por operación/versión.
5. **Nivel 4**: Platform API management (gateway, developer portal, monetización, SLA contractual, governance federada).

## Seguridad: Autenticación, Autorización, Rate Limiting, Throttling

| Capa | Mecanismo | Estándares / Implementaciones | Consideraciones clave |
|------|-----------|-------------------------------|----------------------|
| **AuthN (Autenticación)** | **API Keys** (simples, rotation, scopes limitados) | Header `X-API-Key`, query param (desaconsejado) | Solo identificación, no autorización fina. Rotación obligatoria. |
| | **JWT / OIDC** (stateless, claims, delegación) | RFC 7519, OIDC Core, JWKS rotation | Validar `iss`, `aud`, `exp`, `nbf`, firma (RS256/ES256). Short-lived access tokens + refresh tokens. |
| | **mTLS** (identidad de servicio a servicio) | SPIFFE/SPIRE, Istio, Linkerd, cert-manager | Zero-trust network. Certificate rotation automatizado. |
| | **OAuth 2.0 Flows** | Authorization Code + PKCE (SPA/mobile), Client Credentials (machine-to-machine), Device Code (CLI/IoT) | PKCE obligatorio para public clients. Token exchange para impersonation/delegation. |
| **AuthZ (Autorización)** | **RBAC** (roles: admin, editor, viewer) | Casbin, OPA/Gatekeeper, Keycloak, Cloud IAM | Simple, pero grueso. Roles compuestos para granularidad. |
| | **ABAC / ReBAC** (atributos, relaciones) | OPA/Rego, Google Zanzibar (SpiceDB, OpenFGA), AuthZed | Políticas expresivas: `user.can("read", document) if user.org == document.org`. Evaluación en gateway o sidecar. |
| | **Scope-based (OAuth scopes)** | `read:orders`, `write:payments`, `admin:users` | Granularidad media. Scopes en JWT. Validar en gateway + resource server (defense in depth). |
| **Rate Limiting / Throttling** | **Token Bucket / Leaky Bucket** (algoritmos) | Redis (lua script), Envoy, Kong, NGINX, Cloudflare, AWS API Gateway, Azure APIM | Clave: `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `Retry-After` headers (RFC 6585, IETF draft). |
| | **Quotas por tier** (free: 100/min, pro: 1000/min, enterprise: custom) | Planes en API Gateway / Developer Portal | Quotas persistentes (ventana día/mes) + burst (ventana segundo/minuto). |
| | **Adaptive / Priority-based** | Priorizar tráfico crítico (pagos) vs batch (reportes) | Queueing con prioridad, shedding load no crítico bajo estrés. |
| **Protección adicional** | **WAF / API Protection** | ModSecurity, Coraza, Cloudflare WAF, AWS WAF, Traceable, Noname | OWASP API Top 10: Broken Object Level Auth (BOLA), Broken Auth, Excessive Data Exposure, Lack of Resources/Rate Limiting, Broken Function Level Auth, Mass Assignment, Security Misconfiguration, Injection, Improper Assets Management, Insufficient Logging. |
| | **Request/Response Validation** | Schema validation en gateway (OpenAPI/JSON Schema), sanitización, size limits | Rechazar temprano (fail-fast) en boundary. No confiar en validación solo en backend. |
| | **Audit Logging** | Structured logs con `user_id`, `client_id`, `operation`, `decision` (allow/deny), `policy_id` | Inmutable, tamper-evident (CloudTrail, Auditd, custom). Retención legal. |

**Zero Trust para APIs**:
- Never trust network location → authN/authZ en **cada hop** (gateway + service mesh + application).
- Short-lived credentials (SPIFFE, workload identity).
- Encryption in transit (mTLS/TLS 1.3) y at rest.
- Continuous verification (device posture, risk signals).

---

## Ejemplos concretos

### Ejemplo 1: OpenAPI 3.1 (REST resource-oriented) — Servicio de Pedidos
```yaml
openapi: 3.1.0
info:
  title: Orders API
  version: "2.1.0"
  description: |
    API para gestión de pedidos. Versionada en URL (/v2/).
    Deprecation policy: 12 meses, headers Sunset/Link.
servers:
  - url: https://api.example.com/v2
    description: Production
paths:
  /orders:
    post:
      operationId: createOrder
      summary: Crear pedido (idempotente)
      security:
        - BearerAuth: [orders:write]
      parameters:
        - $ref: '#/components/parameters/IdempotencyKey'
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/CreateOrderRequest'
      responses:
        '201':
          description: Pedido creado
          headers:
            Location:
              schema: { type: string, format: uri }
          content:
            application/json:
              schema: { $ref: '#/components/schemas/Order' }
        '409':
          $ref: '#/components/responses/IdempotencyConflict'
        '422':
          $ref: '#/components/responses/ValidationError'
        '429':
          $ref: '#/components/responses/RateLimited'
    get:
      operationId: listOrders
      summary: Listar pedidos del usuario autenticado
      security: [BearerAuth: [orders:read]]
      parameters:
        - $ref: '#/components/parameters/Cursor'
        - $ref: '#/components/parameters/Limit'
        - $ref: '#/components/parameters/StatusFilter'
      responses:
        '200':
          description: Página de pedidos
          content:
            application/json:
              schema: { $ref: '#/components/schemas/OrderPage' }
  /orders/{orderId}:
    get:
      operationId: getOrder
      parameters:
        - $ref: '#/components/parameters/OrderId'
      responses:
        '200': { description: OK, content: { application/json: { schema: { $ref: '#/components/schemas/Order' } } } }
        '404': { $ref: '#/components/responses/NotFound' }
    patch:
      operationId: updateOrder
      security: [BearerAuth: [orders:write]]
      parameters: [ { $ref: '#/components/parameters/OrderId' } ]
      requestBody:
        content:
          application/merge-patch+json:
            schema: { $ref: '#/components/schemas/UpdateOrderRequest' }
      responses:
        '200': { description: Actualizado, content: { application/json: { schema: { $ref: '#/components/schemas/Order' } } } }
        '409': { $ref: '#/components/responses/ConcurrencyConflict' }
        '422': { $ref: '#/components/responses/ValidationError' }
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
    Cursor:
      name: cursor
      in: query
      schema: { type: string }
      description: "Cursor opaco para paginación estable."
    Limit:
      name: limit
      in: query
      schema: { type: integer, minimum: 1, maximum: 100, default: 20 }
    StatusFilter:
      name: status
      in: query
      schema: { type: string, enum: [PENDING, PAID, SHIPPED, DELIVERED, CANCELLED] }
    OrderId:
      name: orderId
      in: path
      required: true
      schema: { type: string, format: uuid }
  schemas:
    CreateOrderRequest:
      type: object
      required: [cartId, shippingAddress, paymentMethodId]
      properties:
        cartId: { type: string, format: uuid }
        shippingAddress: { $ref: '#/components/schemas/Address' }
        paymentMethodId: { type: string, format: uuid }
      additionalProperties: false
    Order:
      type: object
      properties:
        id: { type: string, format: uuid }
        userId: { type: string, format: uuid }
        status: { type: string, enum: [PENDING, PAID, SHIPPED, DELIVERED, CANCELLED] }
        totalAmount: { type: string, pattern: '^\\d+\\.\\d{2}$' }
        currency: { type: string, enum: [EUR, USD, GBP] }
        items: { type: array, items: { $ref: '#/components/schemas/OrderItem' } }
        createdAt: { type: string, format: date-time }
        updatedAt: { type: string, format: date-time }
      required: [id, userId, status, totalAmount, currency, items, createdAt, updatedAt]
    OrderItem:
      type: object
      required: [productId, quantity, unitPrice]
      properties:
        productId: { type: string, format: uuid }
        quantity: { type: integer, minimum: 1 }
        unitPrice: { type: string, pattern: '^\\d+\\.\\d{2}$' }
    Address:
      type: object
      required: [line1, city, postalCode, country]
      properties:
        line1: { type: string, maxLength: 200 }
        line2: { type: string, maxLength: 200 }
        city: { type: string, maxLength: 100 }
        postalCode: { type: string, maxLength: 20 }
        country: { type: string, pattern: '^[A-Z]{2}$' }
    OrderPage:
      type: object
      required: [data, nextCursor]
      properties:
        data: { type: array, items: { $ref: '#/components/schemas/Order' } }
        nextCursor: { type: string, nullable: true }
  responses:
    ValidationError:
      description: Error de validación (422)
      content:
        application/problem+json:
          schema: { $ref: '#/components/schemas/ProblemDetails' }
    NotFound:
      description: Recurso no encontrado (404)
      content:
        application/problem+json:
          schema: { $ref: '#/components/schemas/ProblemDetails' }
    IdempotencyConflict:
      description: Idempotency-Key ya usada con payload distinto (409)
      content:
        application/problem+json:
          schema: { $ref: '#/components/schemas/ProblemDetails' }
    ConcurrencyConflict:
      description: Conflicto de concurrencia optimista (409)
      content:
        application/problem+json:
          schema: { $ref: '#/components/schemas/ProblemDetails' }
    RateLimited:
      description: Rate limit excedido (429)
      headers:
        Retry-After: { schema: { type: integer }, description: "Segundos hasta reintentar" }
        X-RateLimit-Limit: { schema: { type: integer } }
        X-RateLimit-Remaining: { schema: { type: integer } }
        X-RateLimit-Reset: { schema: { type: integer, format: unix-time } }
      content:
        application/problem+json:
          schema: { $ref: '#/components/schemas/ProblemDetails' }
    ProblemDetails:
      type: object
      required: [type, title, status, detail, instance]
      properties:
        type: { type: string, format: uri, description: "URI tipo error (RFC 9457)" }
        title: { type: string }
        status: { type: integer, minimum: 100, maximum: 599 }
        detail: { type: string }
        instance: { type: string, format: uri }
        errors: { type: array, items: { type: object } }
```

### Ejemplo 2: AsyncAPI 3.0 (Event-driven) — Eventos de Pedidos
```yaml
asyncapi: 3.0.0
info:
  title: Orders Domain Events
  version: "1.3.0"
  description: Eventos de dominio publicados por el servicio de Pedidos en Kafka. Schema registry: Confluent (Avro).
servers:
  kafka-prod:
    url: kafka.prod.example.com:9092
    protocol: kafka
    security: [SASL_SCRAM: []]
channels:
  orders.events.created:
    address: orders.events.created
    messages:
      OrderCreated:
        $ref: '#/components/messages/OrderCreated'
  orders.events.paid:
    address: orders.events.paid
    messages:
      OrderPaid:
        $ref: '#/components/messages/OrderPaid'
  orders.commands.cancel:
    address: orders.commands.cancel
    messages:
      CancelOrderCommand:
        $ref: '#/components/messages/CancelOrderCommand'
components:
  messages:
    OrderCreated:
      name: OrderCreated
      title: Pedido creado
      summary: Publicado tras crear pedido (transacción confirmada)
      contentType: application/avro
      payload: { $ref: '#/components/schemas/OrderCreatedPayload' }
      headers:
        type: object
        required: [eventId, eventType, timestamp, correlationId, causationId]
        properties:
          eventId: { type: string, format: uuid }
          eventType: { const: "OrderCreated" }
          timestamp: { type: string, format: date-time }
          correlationId: { type: string, format: uuid }
          causationId: { type: string, format: uuid }
          schemaVersion: { type: string, pattern: '^\\d+\\.\\d+\\.\\d+$' }
    OrderPaid:
      name: OrderPaid
      payload: { $ref: '#/components/schemas/OrderPaidPayload' }
    CancelOrderCommand:
      name: CancelOrderCommand
      payload: { $ref: '#/components/schemas/CancelOrderCommandPayload' }
  schemas:
    OrderCreatedPayload:
      type: object
      required: [orderId, userId, totalAmount, currency, items]
      properties:
        orderId: { type: string, format: uuid }
        userId: { type: string, format: uuid }
        totalAmount: { type: string, pattern: '^\\d+\\.\\d{2}$' }
        currency: { type: string, enum: [EUR, USD, GBP] }
        items:
          type: array
          items:
            type: object
            required: [productId, quantity, unitPrice]
            properties:
              productId: { type: string, format: uuid }
              quantity: { type: integer, minimum: 1 }
              unitPrice: { type: string, pattern: '^\\d+\\.\\d{2}$' }
    OrderPaidPayload:
      type: object
      required: [orderId, paymentId, paidAt]
      properties:
        orderId: { type: string, format: uuid }
        paymentId: { type: string, format: uuid }
        paidAt: { type: string, format: date-time }
    CancelOrderCommandPayload:
      type: object
      required: [orderId, reason]
      properties:
        orderId: { type: string, format: uuid }
        reason: { type: string, enum: [USER_REQUEST, PAYMENT_FAILED, FRAUD_SUSPECTED, OUT_OF_STOCK] }
```

### Ejemplo 3: Pact Consumer-Driven Contract (TypeScript/Jest) — Frontend consume Orders API
```typescript
// orders-api.consumer.test.ts
import { PactV3, MatchersV3 } from '@pact-foundation/pact';
import { OrdersClient } from './orders-client';

const { like, eachLike, uuid, iso8601DateTime } = MatchersV3;

const provider = new PactV3({
  consumer: 'web-frontend',
  provider: 'orders-service',
  dir: './pacts',
  logLevel: 'WARN',
});

describe('Orders API - Consumer Contract', () => {
  beforeAll(() => provider.setup());
  afterAll(() => provider.finalize());

  test('createOrder - success', async () => {
    await provider.addInteraction({
      state: 'carrito válido con items y stock disponible',
      uponReceiving: 'una petición para crear pedido',
      withRequest: {
        method: 'POST',
        path: '/v2/orders',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9...',
          'Idempotency-Key': like(uuid()),
        },
        body: {
          cartId: like(uuid()),
          shippingAddress: {
            line1: like('Calle Mayor 123'),
            city: like('Madrid'),
            postalCode: like('28013'),
            country: like('ES'),
          },
          paymentMethodId: like(uuid()),
        },
      },
      willRespondWith: {
        status: 201,
        headers: {
          'Content-Type': 'application/json',
          'Location': like('/v2/orders/{{uuid}}'),
        },
        body: {
          id: like(uuid()),
          userId: like(uuid()),
          status: 'PENDING',
          totalAmount: like('129.99'),
          currency: 'EUR',
          items: eachLike({
            productId: like(uuid()),
            quantity: like(2),
            unitPrice: like('64.99'),
          }),
          createdAt: like(iso8601DateTime()),
          updatedAt: like(iso8601DateTime()),
        },
      },
    });

    const client = new OrdersClient('http://localhost:' + provider.mockServer.port);
    const order = await client.createOrder({
      cartId: 'c1', shippingAddress: { line1: 'Calle Mayor 123', city: 'Madrid', postalCode: '28013', country: 'ES' },
      paymentMethodId: 'pm1',
      idempotencyKey: 'idem-1',
    });

    expect(order.status).toBe('PENDING');
    expect(order.totalAmount).toBe('129.99');
  });

  test('createOrder - idempotency conflict (409)', async () => {
    await provider.addInteraction({
      state: 'idempotency key ya usada con payload distinto',
      uponReceiving: 'una petición con Idempotency-Key duplicada',
      withRequest: {
        method: 'POST',
        path: '/v2/orders',
        headers: { 'Idempotency-Key': 'duplicate-key' },
        body: { cartId: 'c1', shippingAddress: { ... }, paymentMethodId: 'pm1' },
      },
      willRespondWith: {
        status: 409,
        headers: { 'Content-Type': 'application/problem+json' },
        body: {
          type: 'https://api.example.com/errors/idempotency-conflict',
          title: 'Idempotency key conflict',
          status: 409,
          detail: 'The provided idempotency key has already been used with a different payload',
          instance: '/v2/orders',
        },
      },
    });

    const client = new OrdersClient('http://localhost:' + provider.mockServer.port);
    await expect(client.createOrder({ ..., idempotencyKey: 'duplicate-key' }))
      .rejects.toThrow('Idempotency key conflict');
  });
});
```

### Ejemplo 4: Protobuf / gRPC (RPC interno) — Servicio de Pagos
```protobuf
// payment.proto
syntax = "proto3";

package payments.v1;

option go_package = "github.com/example/payments/gen/go/payments/v1";
option java_package = "com.example.payments.v1";
option java_multiple_files = true;

service PaymentService {
  // Cargar pago (idempotente)
  rpc Charge(ChargeRequest) returns (ChargeResponse);
  // Reembolso
  rpc Refund(RefundRequest) returns (RefundResponse);
  // Estado de pago
  rpc GetPayment(GetPaymentRequest) returns (Payment);
  // Streaming de eventos de pago (para notificaciones en tiempo real)
  rpc WatchPayments(WatchPaymentsRequest) returns (stream PaymentEvent);
}

message ChargeRequest {
  string idempotency_key = 1;           // UUID, obligatorio
  string order_id = 2;                  // UUID
  string user_id = 3;                   // UUID
  Money amount = 4;                     // Importe + moneda
  PaymentMethod payment_method = 5;     // Tokenizado, no PAN
  map<string, string> metadata = 6;     // Extensible
}

message ChargeResponse {
  Payment payment = 1;
  // Campos de idempotencia para cliente
  bool already_processed = 2;
  string original_request_id = 3;
}

message RefundRequest {
  string idempotency_key = 1;
  string payment_id = 2;
  Money amount = 3;          // Parcial o total
  string reason = 4;         // USER_REQUEST, FRAUD, DUPLICATE, etc.
}

message RefundResponse {
  Refund refund = 1;
}

message GetPaymentRequest {
  string payment_id = 1;
}

message WatchPaymentsRequest {
  string user_id = 1;
  repeated PaymentStatus status_filter = 2;
}

message Payment {
  string payment_id = 1;
  string order_id = 2;
  string user_id = 3;
  Money amount = 4;
  PaymentStatus status = 5;
  PaymentMethod payment_method = 6;
  google.protobuf.Timestamp created_at = 7;
  google.protobuf.Timestamp updated_at = 8;
  map<string, string> metadata = 9;
}

message Refund {
  string refund_id = 1;
  string payment_id = 2;
  Money amount = 3;
  RefundStatus status = 4;
  google.protobuf.Timestamp created_at = 5;
}

message PaymentEvent {
  string event_id = 1;
  string event_type = 2;  // PAYMENT_CHARGED, PAYMENT_REFUNDED, PAYMENT_FAILED
  google.protobuf.Timestamp timestamp = 3;
  Payment payment = 4;
}

message Money {
  string amount = 1;      // Decimal string: "129.99"
  string currency = 2;    // ISO 4217: "EUR", "USD"
}

enum PaymentStatus {
  PAYMENT_STATUS_UNSPECIFIED = 0;
  PENDING = 1;
  AUTHORIZED = 2;
  CAPTURED = 3;
  FAILED = 4;
  REFUNDED = 5;
  PARTIALLY_REFUNDED = 6;
}

enum RefundStatus {
  REFUND_STATUS_UNSPECIFIED = 0;
  PENDING = 1;
  PROCESSED = 2;
  FAILED = 3;
}

message PaymentMethod {
  oneof method {
    CardToken card_token = 1;
    BankAccountToken bank_account_token = 2;
    WalletToken wallet_token = 3;
  }
}

message CardToken {
  string token = 1;           // Token PCI DSS (no PAN)
  string brand = 2;           // VISA, MASTERCARD, AMEX
  string last4 = 3;
  string exp_month = 4;
  string exp_year = 5
}
```

---

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **API = Endpoint** | API = contrato completo (operaciones, datos, protocolos, errores, evolución). Endpoint = una operación. |
| **Contrato = OpenAPI** | Contrato = acuerdo semántico + artefactos (OpenAPI, Protobuf, AsyncAPI). OpenAPI es un formato. |
| **REST = HTTP + JSON** | REST = estilo arquitectónico (recursos, HATEOAS, cache, stateless). HTTP+JSON es implementación. |
| **Versionado = URL** | Versionado = política (SemVer, deprecation, compatibilidad). URL es una estrategia. |
| **Contrato = Documentación** | Contrato = artefacto verificable para tooling (validación, testing, codegen). Docs son subproducto. |
| **gRPC = Solo interno** | gRPC también sirve para APIs públicas (con gateway gRPC-Web/Envoy). |
| **GraphQL = Reemplaza REST** | GraphQL complementa REST (BFF, agregación). REST sigue siendo base para recursos cacheables. |
| **Contrato = Solo tipos** | Contrato = tipos + semántica de errores + versionado + SLA + auth + gobernanza. |
| **Testing de contrato = Opcional** | CDC (Pact) es crítico en microservicios para detectar breaking changes antes de deploy. |
| **Seguridad = Auth** | Seguridad = AuthN + AuthZ + Rate limiting + Validation + WAF + Audit + Zero Trust. |

---

## Idea clave

Una **API es la interfaz; el contrato es el artefacto gobernado que la materializa**. Sin contrato verificable (OpenAPI, Protobuf, AsyncAPI), la API es una promesa verbal; con contrato, es una especificación ejecutable que herramientas validan, testean y documentan. La gobernanza de contratos (linting, schema registry, CDC, versionado, deprecation) es lo que permite evolucionar sistemas distribuidos sin romper consumidores. **Diseña la API para el consumidor, gobierna el contrato para la organización**.

---

## Enlaces

- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Manejo de errores]]
- [[Principios de diseño]]
- [[MOC - Arquitectura]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Seguridad]]
- [[Patrones de diseño]]
- *Decisiones arquitectónicas y ADR* (pendiente en MOC Arquitectura)
- *Microservicios* (pendiente en MOC Arquitectura)
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO/IEC 25010 - Calidad de sistemas y software]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]