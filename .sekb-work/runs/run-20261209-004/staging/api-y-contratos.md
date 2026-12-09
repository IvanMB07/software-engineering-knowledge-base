---
tipo: concept
ambitos:
  - diseño
  - arquitectura
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[ISO/IEC 25010 - Calidad de sistemas y software]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---

# API y contratos

Una **API** (Application Programming Interface) es el conjunto de definiciones, protocolos y herramientas que permite la comunicación entre componentes de software, estableciendo *qué* operaciones están disponibles, *cómo* invocarlas y *qué* respuestas esperar. Un **contrato** es la especificación formal, máquina-leíble y versionada de esa interfaz: define la estructura de datos, reglas de validación, códigos de error, semántica de versión y políticas de compatibilidad. Juntos, API y contrato son la **frontera explícita** entre componentes, servicios o sistemas.

La idea central es que **el contrato es la única fuente de verdad de la interfaz**. No el código, no la documentación prose, no las pruebas: el contrato (OpenAPI, AsyncAPI, Protobuf, Pact) define lo que el proveedor garantiza y lo que el consumidor puede esperar. Esto permite evolución independiente, validación automática (contract testing), generación de código/clients/stubs, y gobernanza de compatibilidad sin acoplamiento temporal ni organizativo.

## Qué es una API y un contrato

**Definición canónica (SWEBOK v4.0 KA "Software Architecture"):**
> "An interface defines the interaction between components. It specifies the services provided by a component and the requirements for using those services. Interfaces are the primary mechanism for achieving loose coupling between components."

**Definición complementaria (IEEE 1471 / ISO/IEC/IEEE 42010):**
Las interfaces son puntos de contacto entre componentes que se describen mediante **vistas de interfaz** en la arquitectura. Cada vista expone operaciones, flujos de datos, protocolos y restricciones de calidad (latencia, disponibilidad, seguridad) relevantes para los stakeholders.

**Síntesis SEKB:**
- **API** = superficie de interacción (operaciones, parámetros, respuestas, errores, protocolos de transporte)
- **Contrato** = especificación formal, versionada, máquina-leíble que captura la API + reglas de validación + semántica de versión + políticas de compatibilidad + SLAs
- **Contrato ≠ Implementación**: el proveedor puede cambiar implementación sin romper el contrato; el consumidor migra cuando el contrato evoluciona (versionado semántico)

| Concepto | Alcance | Ejemplo |
|----------|---------|---------|
| **API** | Interfaz completa (transporte + operaciones + semántica) | "API REST de Pagos sobre HTTPS/JSON" |
| **Contrato** | Esquema formal + reglas + versionado + compatibilidad | `openapi.yaml` v3.1 + `x-semver: 2.3.0` + política `backward-compatible` |
| **Esquema** | Estructura de datos (tipos, validación) | `PaymentRequest` { amount: number, currency: ISO-4217, idempotencyKey: string } |
| **Protocolo** | Reglas de intercambio (transporte, serialización, errores) | HTTP/1.1 + JSON + RFC 7807 Problem Details |

## Estilos de API

La elección del estilo condiciona acoplamiento, latencia, herramientado, gobernanza y experiencia de desarrollador. No hay "mejor" universal: hay *adecuado al contexto* (atributos de calidad, restricciones, equipo, ecosistema).

```mermaid
flowchart TD
    ESTILOS[Estilos de API]
    
    ESTILOS --> REST[REST / HTTP + JSON\nRecursos, verbos, HATEOAS opcional]
    ESTILOS --> RPC[RPC / gRPC, tRPC, Connect\nProcedimientos, contratos fuertes, codegen]
    ESTILOS --> GRAPHQL[GraphQL\nConsulta flexible, un endpoint, schema stitching]
    ESTILOS --> ASYNC[Async / Event-driven\nKafka, RabbitMQ, NATS, AsyncAPI]
    ESTILOS --> MQTT[MQTT / IoT\nPub/Sub ligero, QoS, temas jerárquicos]
    ESTILOS --> GRPC_WEB[gRPC-Web / gRPC-Transcoding\nBrowser-friendly, REST gateway]
```

| Estilo | Acoplamiento | Latencia típica | Herramientas | Casos de uso ideales |
|--------|--------------|-----------------|--------------|----------------------|
| **REST** | Bajo (hipermedia opcional) | Media (HTTP/JSON) | OpenAPI, Postman, Swagger UI | CRUD, recursos web, APIs públicas, integraciones B2B |
| **gRPC** | Medio (contrato Protobuf) | Baja (HTTP/2, binario) | Protobuf, buf, grpcurl, Envoy | Microservicios internos, streaming, alta performance, poliglota |
| **GraphQL** | Bajo (consumidor define forma) | Variable (resolver N+1) | Apollo, Relay, GraphQL Codegen | UIs complejas, móviles, agregación de backends, federación |
| **AsyncAPI** | Muy bajo (event-driven) | Variable (broker) | AsyncAPI, Kafka, Schema Registry | Eventos de dominio, CQRS, saga, notificaciones, IoT |
| **tRPC / Connect** | Bajo (TypeScript end-to-end) | Baja (HTTP/2 o HTTP/1.1) | tRPC, ConnectRPC, Vite | Full-stack TypeScript, monorepos, DX prioritario |

**Criterios de decisión (extraídos de atributos de calidad y restricciones):**

| Atributo / Restricción | Favorece | Penaliza |
|------------------------|----------|----------|
| **Interoperabilidad / Ecosistema heterogéneo** | REST, GraphQL | gRPC (requiere stubs), tRPC (TypeScript-only) |
| **Performance / Baja latencia / Streaming** | gRPC, AsyncAPI | REST (overhead HTTP/JSON), GraphQL (resolver overhead) |
| **Evolución independiente / Desacoplamiento temporal** | AsyncAPI, GraphQL | RPC sincrónico (acoplamiento temporal) |
| **Experiencia desarrollador / Type-safety end-to-end** | tRPC, Connect, GraphQL | REST (sin codegen), AsyncAPI (tooling maduro pero disperso) |
| **Gobernanza centralizada / Schema registry** | gRPC (Protobuf), AsyncAPI (Avro/Protobuf/JSON Schema) | REST (OpenAPI disperso), GraphQL (schema registry emergente) |
| **Equipo full-stack TypeScript / Monorepo** | tRPC, Connect | REST (duplicación tipos), gRPC (tooling extra) |
| **API pública / Consumidores externos no controlados** | REST (estándar universal), GraphQL (introspección) | gRPC (barrera entrada), tRPC (no público) |

## Contratos: formatos y herramientas

Un contrato completo incluye: **esquema de datos**, **definición de operaciones/eventos**, **códigos de error**, **políticas de versionado**, **ejemplos**, **metadatos de gobernanza** (owner, SLA, deprecación).

### Formatos principales

| Formato | Estilo | Serialización | Ecosistema | Versionado nativo | Validación |
|---------|--------|---------------|------------|-------------------|------------|
| **OpenAPI 3.1** | REST, HTTP | JSON, YAML | Maduro (Swagger, Redoc, Scalar, Stoplight) | `info.version` + `servers` + `x-semver` | JSON Schema 2020-12 (completo) |
| **AsyncAPI 3.0** | Event-driven | JSON, YAML, Avro, Protobuf | Kafka, RabbitMQ, NATS, MQTT, Solace | `info.version` + `channels` + `x-semver` | JSON Schema / Avro / Protobuf |
| **Protobuf (proto3)** | gRPC, RPC | Binario (wire format) | gRPC, Connect, buf, Envoy, Buf Schema Registry | Package + option `java_multiple_files` + Buf breaking rules | Fuerte (tipado, required/optional removido) |
| **Pact** | Consumer-driven | JSON (Pact spec) | Pact Broker, Pactflow, CI/CD | Consumer version + Provider verification | Matching rules (type, regex, min/max, eachLike) |
| **JSON Schema 2020-12** | Agnóstico | JSON | Universal (Valibot, Zod, AJV, Hyperjump) | `$id` + `$schema` + version en URI | Completo (vocabularios, anchoring, bundling) |

### Herramientas de gobernanza de contratos

| Categoría | Herramientas | Propósito |
|-----------|--------------|-----------|
| **Linting / Estilo** | `vacuum`, `spectral`, `buf lint`, `pactflow lint` | Reglas de nomenclatura, versionado, ejemplos, security schemes |
| **Breaking change detection** | `buf breaking`, `oasdiff`, `openapi-diff`, `pactflow can-i-deploy` | Comparar versiones, detectar cambios incompatibles, bloquear PR |
| **Schema Registry** | Buf Schema Registry, Confluent Schema Registry, Apicurio, AsyncAPI Registry | Almacenamiento centralizado, versionado, gobernanza, codegen |
| **Contract Testing** | Pact, Spring Cloud Contract, Specmatic, Microcks | Verificar compatibilidad consumidor/proveedor en CI |
| **Codegen / SDKs** | `openapi-generator`, `swagger-codegen`, `buf generate`, `graphql-codegen`, `orval`, `hey-api` | Clients, servers, stubs, types, validación runtime |
| **Documentación interactiva** | Scalar, Redocly, Swagger UI, RapiDoc, Stoplight Elements | Docs vivas, playground, autenticación, ejemplos ejecutables |

## Versionado y compatibilidad

La **política de compatibilidad** define qué cambios son permitidos sin versión mayor. Es la decisión de gobernanza más impactante para la evolvibilidad.

### Versionado semántico aplicado a contratos

```
MAJOR.MINOR.PATCH
  MAJOR: Cambio incompatible (breaking) → nuevo contrato, migración consumidor
  MINOR: Cambio compatible hacia atrás (additive) → consumidor existente sigue funcionando
  PATCH: Corrección sin cambio de interfaz (docs, ejemplos, metadata) → transparente
```

### Reglas de compatibilidad (backward / forward)

| Cambio | Backward compatible (proveedor nuevo, consumidor viejo) | Forward compatible (proveedor viejo, consumidor nuevo) |
|--------|--------------------------------------------------------|--------------------------------------------------------|
| **Añadir campo opcional** | ✅ | ✅ |
| **Añadir campo obligatorio** | ❌ (consumidor viejo no lo envía) | ✅ |
| **Eliminar campo** | ❌ (consumidor viejo lo espera) | ✅ (consumidor nuevo lo ignora) |
| **Cambiar tipo de campo** | ❌ (salvo widening seguro: int→long, string→enum superset) | ❌ |
| **Cambiar nombre de campo** | ❌ (equivale a eliminar + añadir) | ❌ |
| **Añadir valor a enum** | ⚠️ (consumidor viejo puede no manejarlo) | ✅ |
| **Eliminar valor de enum** | ❌ | ✅ |
| **Añadir operación/endpoint/evento** | ✅ | ✅ |
| **Eliminar operación/endpoint/evento** | ❌ | ✅ |
| **Cambiar código de error** | ❌ (consumidor viejo maneja específico) | ✅ |
| **Añadir header/query param opcional** | ✅ | ✅ |
| **Cambiar restricciones (minLength, pattern, maximum)** | ⚠️ (más estricto = breaking para consumidor) | ✅ (más permisivo = seguro) |

### Estrategias de versionado en la práctica

| Estrategia | Cómo se expresa | Ventajas | Desventajas |
|------------|-----------------|----------|-------------|
| **URL path** | `/v1/payments`, `/v2/payments` | Explícito, cacheable, routing simple | Fragmenta clientes, duplicación código |
| **Header `Accept-Version`** | `Accept: application/vnd.miapi.v2+json` | Limpio, negociación contenido, un endpoint | Menos visible, caching complejo, requiere middleware |
| **Query param** | `/payments?version=2` | Simple, debuggable | No RESTful, caching, seguridad (logs) |
| **Content-Type versionado** | `application/vnd.miapi.v1+json` | Estándar HTTP, negociación nativa | Verboso, tooling limitado |
| **Package/namespace (Protobuf/gRPC)** | `package payments.v2;` | Nativo, codegen aislado, buf breaking | Requiere regeneración stubs |

**Recomendación SEKB:** Para APIs REST públicas → **URL path** (visibilidad, simplicidad). Para APIs internas gRPC/AsyncAPI → **Package/namespace** (tooling nativo, breaking detection automático). **Nunca** mezclar estrategias en la misma API.

### Política de deprecación y ciclo de vida

```mermaid
flowchart LR
    ACTIVO[Activo\nSoporte completo] --> DEPRECADO[Deprecado\nWarning headers, docs, timeline]
    DEPRECADO --> SUNSET[Sunset\nFecha fin soporte, solo seguridad]
    SUNSET --> RETIRADO[Retirado\n410 Gone, redirect a versión nueva]
    
    style ACTIVO fill:#e8f5e9,stroke:#2e7d32
    style DEPRECADO fill:#fff3e0,stroke:#ef6c00
    style SUNSET fill:#ffcdd2,stroke:#c62828
    style RETIRADO fill:#f5f5f5,stroke:#757575
```

**Headers de deprecación estándar (RFC 8594 / Sunset Header):**
```
Deprecation: true
Sunset: Sat, 01 Jan 2027 00:00:00 GMT
Link: <https://api.ejemplo.com/v2/payments>; rel="successor-version"
Warning: 299 - "v1 será retirado 2027-01-01. Migre a v2."
```

## Diseño: patrones y principios

### Principios de diseño de contratos (derivados de Parnas, Yourdon/Constantine, ISO 25010)

| Principio | Descripción | Aplicación práctica |
|-----------|-------------|---------------------|
| **Ocultación de información (Parnas 1972)** | El contrato expone *qué*, no *cómo*. Detalles de implementación (BD, framework, algoritmos) no filtran al contrato. | No exponer IDs de BD internos, nombres de tablas, stack tecnológico en rutas o payloads. |
| **Cohesión alta, acoplamiento bajo (Yourdon/Constantine)** | Cada operación/evento tiene una responsabilidad única. Contratos finos (fine-grained) vs gruesos (chatty). | `POST /orders/{id}/payment` no `POST /orders/{id}/doEverything`. Evitar "God APIs". |
| **Diseño por contrato (Design by Contract - Meyer)** | Precondiciones, postcondiciones, invariantes expresadas en el esquema (validación) y documentación. | `amount > 0` (pre), `idempotencyKey` único (invariante), respuesta incluye `createdAt` (post). |
| **Principio de robustez (Postel)** | "Sé conservador en lo que envías, liberal en lo que aceptas" — **matizado**: validación estricta en entrada, tolerancia controlada en evolución. | Rechazar campos desconocidos en `additionalProperties: false`; permitir enums extensibles con `x-extensible: true`. |
| **Contrato como documentación viva** | El contrato *es* la especificación. Genera docs, tests, mocks, clients. Single source of truth. | `openapi.yaml` → Scalar docs, Pact tests, Orval client, Zod validators, Spectral lint. |

### Patrones de diseño de APIs y contratos

| Patrón | Problema | Solución | Trade-off |
|--------|----------|----------|-----------|
| **API Gateway / Backend for Frontend (BFF)** | Clientes heterogéneos (web, móvil, TV) con necesidades distintas | Capa de agregación/adaptación por cliente; contratos específicos por BFF | Latencia extra, duplicación lógica, gobernanza múltiple |
| **Versionado por compatibilidad (no breaking)** | Evolución sin romper consumidores | Solo cambios additive; deprecation policy; feature flags | Acumulación debt, complejidad schema, testing combinatorio |
| **Consumer-Driven Contracts (CDC / Pact)** | Proveedor rompe consumidores sin saberlo | Consumidor publica contrato esperado; proveedor verifica en CI | Requiere cultura/colaboración, tooling Pact, false positives |
| **Schema Registry + Codegen** | Drift entre contrato y código; tipos duplicados | Contrato centralizado → genera types/clients/validators en build | Pipeline complejo, regeneración breaking, versionado tooling |
| **Idempotency Keys** | Reintentos seguros en operaciones no idempotentes (pagos) | Cliente genera `Idempotency-Key`; servidor deduplica (TTL 24-48h) | Storage, TTL, claves colisionadas, complejidad distribuida |
| **Problem Details (RFC 7807)** | Errores inconsistentes, sin máquina-leíbles | Estructura estándar: `type`, `title`, `status`, `detail`, `instance`, extensions | Requiere disciplina, no cubre todos casos (validación campo a campo) |
| **Cursor / Keyset Pagination** | Offset/limit ineficiente en datasets grandes | `cursor` opaco (base64 de clave ordenación) o keyset (`created_at > ? AND id > ?`) | No saltar páginas, cursor opaco no debuggable, keyset requiere índice compuesto |
| **Webhooks / Callbacks** | Polling ineficiente para eventos asíncronos | Proveedor POST a URL consumidor; retry con backoff; firma HMAC | Confiabilidad red, seguridad (HMAC, mTLS), idempotencia receptor |

### Anti-patrones frecuentes

| Anti-patrón | Síntoma | Corrección |
|-------------|---------|------------|
| **Chatty API** | 10+ calls para una tarea UI | BFF, GraphQL, batch endpoints, composite responses |
| **God Object / Fat API** | Un endpoint con 50+ campos, múltiples responsabilidades | Descomponer por bounded context, cohesión funcional |
| **Leaky Abstraction** | Nombres de tablas, IDs internos, stack en contrato | DTOs dedicados, mapeo interno, anti-corruption layer |
| **Versionado "big bang"** | v1→v2 rompe todo, migración masiva | Evolución incremental, deprecation policy, feature flags |
| **Sin contract testing** | Rompimientos en producción | Pact / Spring Cloud Contract en CI obligatorio |
| **Esquemas sin ejemplos** | Consumidores adivinan formatos | `examples` en OpenAPI, `x-pact-example` en Pact |
| **Validación solo en cliente** | Datos inválidos llegan a BD | Validación en gateway + contrato (JSON Schema) + servidor |

## Gobernanza

La gobernanza de APIs/contratos no es burocracia: es **habilitador de velocidad segura**. Sin ella, cada equipo define sus propias convenciones → fragmentación, duplicación, rompimientos silenciosos, onboarding costoso.

### Modelo de gobernanza federada (recomendado)

```mermaid
flowchart TB
    subgraph PLATAFORMA[Equipo Plataforma / API Platform]
        STANDARDS[Estándares obligatorios\nNaming, versionado, errores, seguridad, observabilidad]
        TOOLING[Tooling compartido\nLinting CI, Schema Registry, Portal, Codegen templates]
        REVIEW[Design Review\nOpcional para APIs públicas/críticas]
    end
    
    subgraph EQUIPOS[Equipos de producto (autónomos)]
        EQUIPO_A[Equipo A\nDiseña, desarrolla, opera su API]
        EQUIPO_B[Equipo B\nDiseña, desarrolla, opera su API]
        EQUIPO_C[Equipo C\nDiseña, desarrolla, opera su API]
    end
    
    STANDARDS -.->|Guía, no frena| EQUIPO_A
    STANDARDS -.->|Guía, no frena| EQUIPO_B
    STANDARDS -.->|Guía, no frena| EQUIPO_C
    TOOLING -->|Habilita| EQUIPO_A
    TOOLING -->|Habilita| EQUIPO_B
    TOOLING -->|Habilita| EQUIPO_C
    REVIEW -->|Valida| EQUIPO_A
    REVIEW -->|Valida| EQUIPO_B
    REVIEW -->|Valida| EQUIPO_C
    
    style PLATAFORMA fill:#e3f2fd,stroke:#1565c0
    style EQUIPOS fill:#f3e5f5,stroke:#7b1fa2
```

### Estándares mínimos obligatorios (baseline)

| Categoría | Estándar | Ejemplo |
|-----------|----------|---------|
| **Naming** | `kebab-case` paths, `camelCase` JSON, `PascalCase` tipos | `/payment-methods`, `paymentMethodId`, `PaymentMethod` |
| **Versionado** | SemVer en `info.version` + URL path `/v1/` | `info.version: 2.3.0` + `servers[0].url: /v2` |
| **Errores** | RFC 7807 Problem Details + códigos aplicación | `type: "https://api.ejemplo.com/errors/insufficient-funds"` |
| **Paginación** | Cursor-based obligatorio para listas > 100 | `?cursor=eyJpZCI6MTAwfQ==&limit=50` |
| **Idempotencia** | Header `Idempotency-Key` en POST/PUT/PATCH mutantes | `Idempotency-Key: 550e8400-e29b-41d4-a716-446655440000` |
| **Seguridad** | OAuth 2.1 + OIDC + scopes finos + mTLS interno | `scope: payments:write refunds:read` |
| **Observabilidad** | `traceparent` (W3C), `x-request-id`, métricas RED | `traceparent: 00-0af7651916cd43dd8448eb211c80319c-b7ad6b7169203331-01` |
| **Metadatos contrato** | `x-owner`, `x-sla`, `x-deprecation`, `x-semver` en `info` | `x-owner: team-pagos`, `x-sla: 99.9% P99<300ms` |

### Proceso de Design Review (lightweight)

1. **Draft**: Autor crea `openapi.yaml` / `asyncapi.yaml` en branch, ejecuta `spectral lint` + `buf breaking` (si aplica)
2. **Self-review**: Autor verifica checklist (naming, errores, paginación, idempotencia, seguridad, ejemplos, versionado)
3. **Peer review** (opcional, obligatorio para APIs públicas/críticas): 1-2 revisores validan checklist + breaking changes + alignment con domain model
4. **Merge**: PR aprobado → merge a `main` → CI publica a Schema Registry → Portal actualiza docs
5. **Deprecation tracking**: Bot/Job escanea `x-deprecation` / `Sunset` headers → alerta 90/30/7 días antes

## Seguridad

La seguridad en la capa de contrato/API no sustituye defensa en profundidad, pero **reduce superficie de ataque y hace cumplir políticas en el borde**.

### Controles en el contrato

| Control | Dónde se expresa | Ejemplo |
|---------|------------------|---------|
| **Autenticación** | `securitySchemes` (OpenAPI) / `security` (AsyncAPI) | `OAuth2`, `API Key`, `Mutual TLS`, `JWT Bearer` |
| **Autorización / Scopes** | `security` por operación + `x-scopes` extensión | `security: [{ OAuth2: ['payments:write'] }]` |
| **Rate limiting / Cuotas** | `x-rate-limit` extensión + headers respuesta | `X-RateLimit-Limit: 1000`, `X-RateLimit-Remaining: 999` |
| **Validación de entrada** | JSON Schema estricto (`additionalProperties: false`, `pattern`, `maxLength`, `enum`) | `accountNumber: { pattern: '^ES\\d{22}$', maxLength: 24 }` |
| **Sanitización / Inyección** | Reglas de validación + `x-content-type-options: nosniff` | Rechazar HTML/JS en campos texto, `Content-Security-Policy` |
| **Cifrado en tránsito** | `servers[].url` solo `https://` / `wss://` + `x-tls-min-version: 1.3` | `servers: [{ url: 'https://api.ejemplo.com/v1' }]` |
| **Auditoría / Trazabilidad** | `x-audit: true` en operaciones sensibles + `traceparent` obligatorio | `POST /payments { x-audit: true }` |

### Amenazas específicas de APIs (OWASP API Top 10 2023 mapping)

| API Top 10 | Mitigación en contrato/infra |
|------------|------------------------------|
| **API1: Broken Object Level Authorization** | Validación `objectId` vs `userId` en handler; scopes por recurso; tests de autorización |
| **API2: Broken Authentication** | OAuth 2.1 + PKCE, rotación tokens, revocación, MFA, `x-fapi-auth-date` |
| **API3: Broken Object Property Level Authorization** | `readOnly` / `writeOnly` en esquema; campos sensibles solo en respuestas autorizadas |
| **API4: Unrestricted Resource Consumption** | Rate limiting (token bucket), timeouts, pagination obligatoria, `maxPageSize` |
| **API5: Broken Function Level Authorization** | RBAC/ABAC por operación; `security` por endpoint; deny-by-default |
| **API6: Unrestricted Access to Sensitive Business Flows** | Business logic tests, anomaly detection, CAPTCHA/WebAuthn en flujos críticos |
| **API7: Server Side Request Forgery** | Allowlist URLs salientes, no seguir redirects, timeout, validación SSRF en schema |
| **API8: Security Misconfiguration** | Security headers obligatorios, CORS restrictivo, no debug endpoints en prod |
| **API9: Improper Inventory Management** | API Portal / Registry como fuente verdad; deprecation tracking; discovery automatizado |
| **API10: Unsafe Consumption of APIs** | Validación respuesta proveedor (contract testing), timeouts, circuit breaker, sanitización |

## Ejemplos

### Ejemplo 1: OpenAPI 3.1 completo (API REST de Pagos)

```yaml
openapi: 3.1.0
info:
  title: API de Pagos
  version: 2.3.0
  x-semver: "2.3.0"
  x-owner: team-pagos
  x-sla: "availability: 99.9%, latency-p99: 300ms"
  x-deprecation:
    version: "1.0.0"
    sunset: "2027-01-01"
    successor: "/v2/payments"
  description: |
    Gestión de pagos, reembolsos y métodos de pago.
    Versión 2.x: Soporte multi-PSP, idempotencia obligatoria, webhooks.
servers:
  - url: https://api.ejemplo.com/v2
    description: Producción
  - url: https://api-staging.ejemplo.com/v2
    description: Staging
security:
  - OAuth2: [payments:write, payments:read]
  - ApiKey: []
paths:
  /payments:
    post:
      operationId: createPayment
      summary: Iniciar un pago
      security:
        - OAuth2: [payments:write]
      parameters:
        - $ref: '#/components/parameters/IdempotencyKey'
      requestBody:
        description: Datos del pago
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/CreatePaymentRequest'
            examples:
              tarjeta:
                summary: Pago con tarjeta tokenizada
                value:
                  amount: 9990
                  currency: EUR
                  paymentMethod:
                    type: card_token
                    token: "tok_visa_1234"
                  idempotencyKey: "550e8400-e29b-41d4-a716-446655440000"
                  metadata:
                    orderId: "ord_abc123"
                    customerId: "cus_xyz789"
      responses:
        '201':
          description: Pago creado (pendiente autorización)
          headers:
            RateLimit-Limit:
              schema: { type: integer, example: 1000 }
              description: Límite requests/minuto
            RateLimit-Remaining:
              schema: { type: integer, example: 999 }
              description: Requests restantes ventana actual
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/PaymentResponse'
              examples:
                pendiente:
                  $ref: '#/components/examples/PaymentPending'
        '400':
          $ref: '#/components/responses/ValidationError'
        '409':
          $ref: '#/components/responses/IdempotencyConflict'
        '422':
          $ref: '#/components/responses/BusinessRuleViolation'
        '429':
          $ref: '#/components/responses/RateLimited'
      x-rate-limit: "1000/min"
      x-audit: true
  /payments/{paymentId}:
    get:
      operationId: getPayment
      summary: Consultar estado de un pago
      security:
        - OAuth2: [payments:read]
      parameters:
        - $ref: '#/components/parameters/PaymentId'
      responses:
        '200':
          description: Detalle del pago
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/PaymentResponse'
        '404':
          $ref: '#/components/responses/NotFound'
  /payments/{paymentId}/refund:
    post:
      operationId: refundPayment
      summary: Reembolsar un pago
      security:
        - OAuth2: [payments:refund]
      parameters:
        - $ref: '#/components/parameters/PaymentId'
        - $ref: '#/components/parameters/IdempotencyKey'
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/RefundRequest'
      responses:
        '201':
          description: Reembolso iniciado
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/RefundResponse'
components:
  securitySchemes:
    OAuth2:
      type: oauth2
      flows:
        authorizationCode:
          authorizationUrl: https://auth.ejemplo.com/oauth/authorize
          tokenUrl: https://auth.ejemplo.com/oauth/token
          scopes:
            payments:write: Crear y gestionar pagos
            payments:read: Consultar pagos
            payments:refund: Procesar reembolsos
    ApiKey:
      type: apiKey
      in: header
      name: X-API-Key
  parameters:
    IdempotencyKey:
      name: Idempotency-Key
      in: header
      description: Clave de idempotencia (UUID v4). Obligatoria en operaciones mutantes.
      required: true
      schema:
        type: string
        format: uuid
        example: "550e8400-e29b-41d4-a716-446655440000"
    PaymentId:
      name: paymentId
      in: path
      required: true
      schema:
        type: string
        pattern: '^pay_[a-zA-Z0-9]{16,}$'
      example: "pay_abc123def456ghi7"
  schemas:
    CreatePaymentRequest:
      type: object
      required: [amount, currency, paymentMethod, idempotencyKey]
      additionalProperties: false
      properties:
        amount:
          type: integer
          minimum: 1
          maximum: 999999999
          description: Importe en céntimos (minor units)
          example: 9990
        currency:
          type: string
          pattern: '^[A-Z]{3}$'
          description: ISO 4217
          example: EUR
        paymentMethod:
          $ref: '#/components/schemas/PaymentMethod'
        idempotencyKey:
          $ref: '#/components/schemas/IdempotencyKey'
        metadata:
          type: object
          maxProperties: 20
          additionalProperties:
            type: string
            maxLength: 500
          description: Pares clave-valor para conciliación y auditoría
    PaymentMethod:
      oneOf:
        - $ref: '#/components/schemas/CardTokenPaymentMethod'
        - $ref: '#/components/schemas/BankTransferPaymentMethod'
        - $ref: '#/components/schemas/WalletPaymentMethod'
      discriminator:
        propertyName: type
        mapping:
          card_token: '#/components/schemas/CardTokenPaymentMethod'
          bank_transfer: '#/components/schemas/BankTransferPaymentMethod'
          wallet: '#/components/schemas/WalletPaymentMethod'
    CardTokenPaymentMethod:
      type: object
      required: [type, token]
      additionalProperties: false
      properties:
        type: { type: string, enum: [card_token] }
        token:
          type: string
          pattern: '^tok_[a-zA-Z0-9_]{10,}$'
          description: Token de tarjeta (proveedor PSP o vault interno)
          example: "tok_visa_1234"
    PaymentResponse:
      type: object
      required: [id, status, amount, currency, createdAt]
      additionalProperties: false
      properties:
        id:
          type: string
          pattern: '^pay_[a-zA-Z0-9]{16,}$'
          example: "pay_abc123def456ghi7"
        status:
          type: string
          enum: [pending, authorized, captured, failed, cancelled, refunded, partially_refunded]
          example: "authorized"
        amount:
          type: integer
          example: 9990
        currency:
          type: string
          example: EUR
        paymentMethod:
          $ref: '#/components/schemas/PaymentMethod'
        metadata:
          type: object
        createdAt:
          type: string
          format: date-time
          example: "2026-12-09T10:30:00Z"
        authorizedAt:
          type: string
          format: date-time
          nullable: true
        capturedAt:
          type: string
          format: date-time
          nullable: true
    RefundRequest:
      type: object
      required: [amount, reason]
      additionalProperties: false
      properties:
        amount:
          type: integer
          minimum: 1
          description: Importe a reembolsar en céntimos. Debe ser <= amount capturado - refunded.
        reason:
          type: string
          enum: [duplicate, fraudulent, requested_by_customer, expired_uncaptured]
        metadata:
          type: object
    RefundResponse:
      type: object
      required: [id, paymentId, amount, status, createdAt]
      additionalProperties: false
      properties:
        id:
          type: string
          pattern: '^re_[a-zA-Z0-9]{16,}$'
        paymentId:
          type: string
          pattern: '^pay_[a-zA-Z0-9]{16,}$'
        amount:
          type: integer
        status:
          type: string
          enum: [pending, completed, failed]
        createdAt:
          type: string
          format: date-time
  responses:
    ValidationError:
      description: Error de validación (RFC 7807)
      content:
        application/problem+json:
          schema:
            $ref: '#/components/schemas/ProblemDetails'
          example:
            type: "https://api.ejemplo.com/errors/validation-error"
            title: "Validation error"
            status: 400
            detail: "amount must be greater than 0"
            instance: "/v2/payments"
            errors:
              - field: "amount"
                code: "MIN_VALUE"
                message: "must be >= 1"
    IdempotencyConflict:
      description: Clave de idempotencia ya usada con payload distinto
      content:
        application/problem+json:
          schema:
            $ref: '#/components/schemas/ProblemDetails'
    BusinessRuleViolation:
      description: Regla de negocio violada (saldo insuficiente, método no disponible, etc.)
      content:
        application/problem+json:
          schema:
            $ref: '#/components/schemas/ProblemDetails'
    RateLimited:
      description: Límite de tasa excedido
      headers:
        Retry-After:
          schema: { type: integer }
          description: Segundos hasta próxima ventana
      content:
        application/problem+json:
          schema:
            $ref: '#/components/schemas/ProblemDetails'
    NotFound:
      description: Recurso no encontrado
      content:
        application/problem+json:
          schema:
            $ref: '#/components/schemas/ProblemDetails'
  examples:
    PaymentPending:
      summary: Pago pendiente de autorización
      value:
        id: "pay_abc123def456ghi7"
        status: "pending"
        amount: 9990
        currency: "EUR"
        paymentMethod:
          type: "card_token"
          token: "tok_visa_1234"
        metadata:
          orderId: "ord_abc123"
        createdAt: "2026-12-09T10:30:00Z"
        authorizedAt: null
        capturedAt: null
  schemas:
    ProblemDetails:
      type: object
      required: [type, title, status, detail, instance]
      additionalProperties: true
      properties:
        type:
          type: string
          format: uri
          description: URI que identifica el tipo de error
        title:
          type: string
          description: Resumen legible por humano
        status:
          type: integer
          description: Código HTTP
        detail:
          type: string
          description: Explicación específica
        instance:
          type: string
          format: uri
          description: URI de la ocurrencia concreta
        errors:
          type: array
          items:
            type: object
            properties:
              field: { type: string }
              code: { type: string }
              message: { type: string }
    IdempotencyKey:
      type: string
      format: uuid
      description: UUID v4 generado por el cliente para deduplicación
```

### Ejemplo 2: AsyncAPI 3.0 (Eventos de dominio - Pedidos)

```yaml
asyncapi: 3.0.0
info:
  title: Eventos de Pedidos
  version: 1.2.0
  x-semver: "1.2.0"
  x-owner: team-pedidos
  x-sla: "delivery: at-least-once, latency-p99: 5s"
  description: |
    Eventos de ciclo de vida de pedidos para consumidores downstream
    (inventario, facturación, notificaciones, analytics).
servers:
  kafka-prod:
    url: kafka.ejemplo.com:9093
    protocol: kafka
    protocolVersion: "3.6"
    description: Kafka producción (SASL_SSL)
    security:
      - saslScram: []
  kafka-staging:
    url: kafka-staging.ejemplo.com:9093
    protocol: kafka
    protocolVersion: "3.6"
    security:
      - saslScram: []
defaultContentType: application/json
channels:
  pedidos.creado:
    address: pedidos.creado.v1
    messages:
      pedidoCreado:
        $ref: '#/components/messages/PedidoCreado'
    bindings:
      kafka:
        topic: pedidos.creado.v1
        partitions: 12
        replicationFactor: 3
        config:
          retention.ms: 604800000
          cleanup.policy: delete
  pedidos.pagado:
    address: pedidos.pagado.v1
    messages:
      pedidoPagado:
        $ref: '#/components/messages/PedidoPagado'
  pedidos.enviado:
    address: pedidos.enviado.v1
    messages:
      pedidoEnviado:
        $ref: '#/components/messages/PedidoEnviado'
  pedidos.cancelado:
    address: pedidos.cancelado.v1
    messages:
      pedidoCancelado:
        $ref: '#/components/messages/PedidoCancelado'
components:
  messages:
    PedidoCreado:
      name: PedidoCreado
      title: Pedido creado
      summary: Emitido cuando un pedido se crea en estado PENDING_PAYMENT
      contentType: application/json
      payload:
        $ref: '#/components/schemas/PedidoCreadoPayload'
      headers:
        type: object
        required: [eventId, occurredAt, correlationId, causationId]
        properties:
          eventId:
            type: string
            format: uuid
            description: ID único del evento (para idempotencia consumidor)
          occurredAt:
            type: string
            format: date-time
            description: Timestamp de generación del evento (UTC)
          correlationId:
            type: string
            format: uuid
            description: ID de correlación (traza flujo negocio end-to-end)
          causationId:
            type: string
            format: uuid
            description: ID del evento/comando que causó este evento
          schemaVersion:
            type: string
            pattern: '^\d+\.\d+\.\d+$'
            enum: ["1.0.0", "1.1.0", "1.2.0"]
            default: "1.2.0"
      examples:
        - name: Pedido estándar
          headers:
            eventId: "a1b2c3d4-e5f6-7890-abcd-ef1234567890"
            occurredAt: "2026-12-09T10:30:00.123Z"
            correlationId: "c1d2e3f4-a5b6-7890-cdef-1234567890ab"
            causationId: "b2c3d4e5-f6a7-8901-bcde-2345678901bc"
            schemaVersion: "1.2.0"
          payload:
            pedidoId: "ped_abc123def456"
            clienteId: "cus_xyz789"
            lineas:
              - productoId: "prod_001"
                cantidad: 2
                precioUnitario: 2990
                moneda: "EUR"
            total: 5980
            moneda: "EUR"
            direccionEnvio:
              calle: "Calle Mayor 123"
              ciudad: "Madrid"
              codigoPostal: "28013"
              pais: "ES"
            creadoEn: "2026-12-09T10:30:00Z"
    PedidoPagado:
      name: PedidoPagado
      title: Pedido pagado
      summary: Emitido cuando el pago se autoriza/captura exitosamente
      payload:
        $ref: '#/components/schemas/PedidoPagadoPayload'
      headers:
        $ref: '#/components/schemas/EventHeaders'
    PedidoEnviado:
      name: PedidoEnviado
      title: Pedido enviado
      summary: Emitido cuando el almacén marca el pedido como enviado
      payload:
        $ref: '#/components/schemas/PedidoEnviadoPayload'
      headers:
        $ref: '#/components/schemas/EventHeaders'
    PedidoCancelado:
      name: PedidoCancelado
      title: Pedido cancelado
      summary: Emitido cuando un pedido se cancela (cliente, fraude, stock)
      payload:
        $ref: '#/components/schemas/PedidoCanceladoPayload'
      headers:
        $ref: '#/components/schemas/EventHeaders'
  schemas:
    EventHeaders:
      type: object
      required: [eventId, occurredAt, correlationId, causationId, schemaVersion]
      properties:
        eventId: { type: string, format: uuid }
        occurredAt: { type: string, format: date-time }
        correlationId: { type: string, format: uuid }
        causationId: { type: string, format: uuid }
        schemaVersion: { type: string, pattern: '^\d+\.\d+\.\d+$' }
    PedidoCreadoPayload:
      type: object
      required: [pedidoId, clienteId, lineas, total, moneda, direccionEnvio, creadoEn]
      additionalProperties: false
      properties:
        pedidoId:
          type: string
          pattern: '^ped_[a-zA-Z0-9]{12,}$'
        clienteId:
          type: string
          pattern: '^cus_[a-zA-Z0-9]{12,}$'
        lineas:
          type: array
          minItems: 1
          maxItems: 100
          items:
            type: object
            required: [productoId, cantidad, precioUnitario, moneda]
            additionalProperties: false
            properties:
              productoId:
                type: string
                pattern: '^prod_[a-zA-Z0-9]{8,}$'
              cantidad:
                type: integer
                minimum: 1
                maximum: 999
              precioUnitario:
                type: integer
                minimum: 1
              moneda:
                type: string
                pattern: '^[A-Z]{3}$'
        total:
          type: integer
          minimum: 1
        moneda:
          type: string
          pattern: '^[A-Z]{3}$'
        direccionEnvio:
          type: object
          required: [calle, ciudad, codigoPostal, pais]
          additionalProperties: false
          properties:
            calle: { type: string, maxLength: 200 }
            ciudad: { type: string, maxLength: 100 }
            codigoPostal: { type: string, pattern: '^[A-Z0-9]{3,10}$' }
            pais: { type: string, pattern: '^[A-Z]{2}$' }
        creadoEn:
          type: string
          format: date-time
    PedidoPagadoPayload:
      type: object
      required: [pedidoId, pagoId, importe, moneda, metodoPago, pagadoEn]
      additionalProperties: false
      properties:
        pedidoId: { type: string, pattern: '^ped_[a-zA-Z0-9]{12,}$' }
        pagoId: { type: string, pattern: '^pay_[a-zA-Z0-9]{16,}$' }
        importe: { type: integer, minimum: 1 }
        moneda: { type: string, pattern: '^[A-Z]{3}$' }
        metodoPago:
          type: object
          required: [tipo]
          properties:
            tipo: { type: string, enum: [card, transfer, wallet, cash] }
            detalles: { type: object }
        pagadoEn: { type: string, format: date-time }
    PedidoEnviadoPayload:
      type: object
      required: [pedidoId, envioId, transportista, trackingUrl, enviadoEn]
      additionalProperties: false
      properties:
        pedidoId: { type: string, pattern: '^ped_[a-zA-Z0-9]{12,}$' }
        envioId: { type: string, pattern: '^shp_[a-zA-Z0-9]{12,}$' }
        transportista: { type: string, maxLength: 100 }
        trackingUrl: { type: string, format: uri }
        enviadoEn: { type: string, format: date-time }
    PedidoCanceladoPayload:
      type: object
      required: [pedidoId, motivo, canceladoEn]
      additionalProperties: false
      properties:
        pedidoId: { type: string, pattern: '^ped_[a-zA-Z0-9]{12,}$' }
        motivo:
          type: string
          enum: [cliente_solicita, fraude_detectado, stock_insuficiente, pago_expirado, duplicado]
        detalle:
          type: string
          maxLength: 500
        canceladoEn:
          type: string
          format: date-time
  securitySchemes:
    saslScram:
      type: scramSha512
      description: SASL/SCRAM-SHA-512 para autenticación Kafka
```

### Ejemplo 3: Pact (Consumer-Driven Contract - Consumidor Notificaciones → Proveedor Pedidos)

```json
{
  "consumer": {
    "name": "servicio-notificaciones"
  },
  "provider": {
    "name": "servicio-pedidos"
  },
  "interactions": [
    {
      "description": "Recibir evento PedidoCreado para enviar email de confirmación",
      "request": {
        "method": "POST",
        "path": "/webhooks/pedidos",
        "headers": {
          "Content-Type": "application/json",
          "X-Event-Type": "PedidoCreado",
          "X-Schema-Version": "1.2.0"
        },
        "body": {
          "eventId": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
          "occurredAt": "2026-12-09T10:30:00.123Z",
          "correlationId": "c1d2e3f4-a5b6-7890-cdef-1234567890ab",
          "causationId": "b2c3d4e5-f6a7-8901-bcde-2345678901bc",
          "schemaVersion": "1.2.0",
          "payload": {
            "pedidoId": "ped_abc123def456",
            "clienteId": "cus_xyz789",
            "lineas": [
              {
                "productoId": "prod_001",
                "cantidad": 2,
                "precioUnitario": 2990,
                "moneda": "EUR"
              }
            ],
            "total": 5980,
            "moneda": "EUR",
            "direccionEnvio": {
              "calle": "Calle Mayor 123",
              "ciudad": "Madrid",
              "codigoPostal": "28013",
              "pais": "ES"
            },
            "creadoEn": "2026-12-09T10:30:00Z"
          }
        },
        "matchingRules": {
          "$.body.eventId": { "match": "uuid" },
          "$.body.occurredAt": { "match": "timestamp" },
          "$.body.correlationId": { "match": "uuid" },
          "$.body.causationId": { "match": "uuid" },
          "$.body.schemaVersion": { "match": "regex", "regex": "^\\d+\\.\\d+\\.\\d+$" },
          "$.body.payload.pedidoId": { "match": "regex", "regex": "^ped_[a-zA-Z0-9]{12,}$" },
          "$.body.payload.clienteId": { "match": "regex", "regex": "^cus_[a-zA-Z0-9]{12,}$" },
          "$.body.payload.lineas[*].productoId": { "match": "regex", "regex": "^prod_[a-zA-Z0-9]{8,}$" },
          "$.body.payload.lineas[*].cantidad": { "match": "type" },
          "$.body.payload.lineas[*].precioUnitario": { "match": "type" },
          "$.body.payload.lineas[*].moneda": { "match": "regex", "regex": "^[A-Z]{3}$" },
          "$.body.payload.total": { "match": "type" },
          "$.body.payload.moneda": { "match": "regex", "regex": "^[A-Z]{3}$" },
          "$.body.payload.direccionEnvio.calle": { "match": "type" },
          "$.body.payload.direccionEnvio.ciudad": { "match": "type" },
          "$.body.payload.direccionEnvio.codigoPostal": { "match": "regex", "regex": "^[A-Z0-9]{3,10}$" },
          "$.body.payload.direccionEnvio.pais": { "match": "regex", "regex": "^[A-Z]{2}$" },
          "$.body.payload.creadoEn": { "match": "timestamp" }
        }
      },
      "response": {
        "status": 202,
        "headers": {
          "Content-Type": "application/json"
        },
        "body": {
          "received": true,
          "eventId": "a1b2c3d4-e5f6-7890-abcd-ef1234567890"
        },
        "matchingRules": {
          "$.body.received": { "match": "type" },
          "$.body.eventId": { "match": "uuid" }
        }
      },
      "providerStates": [
        {
          "name": "Un pedido válido existe",
          "params": {
            "pedidoId": "ped_abc123def456",
            "clienteId": "cus_xyz789"
          }
        }
      ]
    }
  ],
  "metadata": {
    "pactSpecification": { "version": "3.0.0" },
    "pactRust": { "version": "0.2.0" }
  }
}
```

### Ejemplo 4: Protobuf (gRPC - Servicio de Pagos)

```protobuf
syntax = "proto3";

package pagos.v2;

option go_package = "github.com/ejemplo/pagos/gen/go/pagos/v2";
option java_package = "com.ejemplo.pagos.v2";
option java_multiple_files = true;
option csharp_namespace = "Ejemplo.Pagos.V2";

// ===== Mensajes de petición/respuesta =====

message CreatePaymentRequest {
  int64 amount_cents = 1 [(buf.validate.field) = {int64: {gt: 0, lt: 1000000000}}];
  string currency = 2 [(buf.validate.field) = {string: {pattern: "^[A-Z]{3}$"}}];
  PaymentMethod payment_method = 3 [(buf.validate.field) = {required: true}];
  string idempotency_key = 4 [(buf.validate.field) = {string: {uuid: true}}];
  map<string, string> metadata = 5 [(buf.validate.field) = {map: {max_pairs: 20}}];
}

message CreatePaymentResponse {
  Payment payment = 1;
}

message GetPaymentRequest {
  string payment_id = 1 [(buf.validate.field) = {string: {pattern: "^pay_[a-zA-Z0-9]{16,}$"}}];
}

message RefundPaymentRequest {
  string payment_id = 1 [(buf.validate.field) = {string: {pattern: "^pay_[a-zA-Z0-9]{16,}$"}}];
  int64 amount_cents = 2 [(buf.validate.field) = {int64: {gt: 0}}];
  RefundReason reason = 3;
  string idempotency_key = 4 [(buf.validate.field) = {string: {uuid: true}}];
  map<string, string> metadata = 5;
}

message RefundPaymentResponse {
  Refund refund = 1;
}

// ===== Tipos de dominio =====

message Payment {
  string id = 1 [(buf.validate.field) = {string: {pattern: "^pay_[a-zA-Z0-9]{16,}$"}}];
  PaymentStatus status = 2;
  int64 amount_cents = 3;
  string currency = 4;
  PaymentMethod payment_method = 5;
  map<string, string> metadata = 6;
  google.protobuf.Timestamp created_at = 7;
  google.protobuf.Timestamp authorized_at = 8;
  google.protobuf.Timestamp captured_at = 9;
}

message Refund {
  string id = 1 [(buf.validate.field) = {string: {pattern: "^re_[a-zA-Z0-9]{16,}$"}}];
  string payment_id = 2 [(buf.validate.field) = {string: {pattern: "^pay_[a-zA-Z0-9]{16,}$"}}];
  int64 amount_cents = 3;
  RefundStatus status = 4;
  google.protobuf.Timestamp created_at = 5;
}

message PaymentMethod {
  oneof method {
    CardTokenPaymentMethod card_token = 1;
    BankTransferPaymentMethod bank_transfer = 2;
    WalletPaymentMethod wallet = 3;
  }
}

message CardTokenPaymentMethod {
  string token = 1 [(buf.validate.field) = {string: {pattern: "^tok_[a-zA-Z0-9_]{10,}$"}}];
}

message BankTransferPaymentMethod {
  string iban = 1 [(buf.validate.field) = {string: {pattern: "^[A-Z]{2}\\d{2}[A-Z0-9]{11,30}$"}}];
  string bic = 2 [(buf.validate.field) = {string: {pattern: "^[A-Z]{6}[A-Z0-9]{2}([A-Z0-9]{3})?$"}}];
}

message WalletPaymentMethod {
  string wallet_type = 1; // apple_pay, google_pay, paypal
  string token = 2;
}

enum PaymentStatus {
  PAYMENT_STATUS_UNSPECIFIED = 0;
  PAYMENT_STATUS_PENDING = 1;
  PAYMENT_STATUS_AUTHORIZED = 2;
  PAYMENT_STATUS_CAPTURED = 3;
  PAYMENT_STATUS_FAILED = 4;
  PAYMENT_STATUS_CANCELLED = 5;
  PAYMENT_STATUS_REFUNDED = 6;
  PAYMENT_STATUS_PARTIALLY_REFUNDED = 7;
}

enum RefundReason {
  REFUND_REASON_UNSPECIFIED = 0;
  REFUND_REASON_DUPLICATE = 1;
  REFUND_REASON_FRAUDULENT = 2;
  REFUND_REASON_REQUESTED_BY_CUSTOMER = 3;
  REFUND_REASON_EXPIRED_UNCAPTURED = 4;
}

enum RefundStatus {
  REFUND_STATUS_UNSPECIFIED = 0;
  REFUND_STATUS_PENDING = 1;
  REFUND_STATUS_COMPLETED = 2;
  REFUND_STATUS_FAILED = 3;
}

// ===== Errores (RFC 7807 mapeado a gRPC) =====

message ErrorDetail {
  string field = 1;
  string code = 2;
  string message = 3;
}

message ProblemDetails {
  string type = 1;           // URI tipo error
  string title = 2;          // Resumen humano
  int32 status = 3;          // Código HTTP equivalente
  string detail = 4;         // Explicación específica
  string instance = 5;       // URI ocurrencia
  repeated ErrorDetail errors = 6;
}

// ===== Servicio gRPC =====

service PagosService {
  // Crear pago (idempotente via idempotency_key)
  rpc CreatePayment(CreatePaymentRequest) returns (CreatePaymentResponse) {
    option (google.api.http) = {
      post: "/v2/payments"
      body: "*"
    };
  }
  
  // Consultar pago
  rpc GetPayment(GetPaymentRequest) returns (Payment) {
    option (google.api.http) = {
      get: "/v2/payments/{payment_id}"
    };
  }
  
  // Reembolsar pago (idempotente)
  rpc RefundPayment(RefundPaymentRequest) returns (RefundPaymentResponse) {
    option (google.api.http) = {
      post: "/v2/payments/{payment_id}/refund"
      body: "*"
    };
  }
  
  // Stream de pagos (para reconciliation, analytics)
  rpc ListPayments(ListPaymentsRequest) returns (stream Payment) {
    option (google.api.http) = {
      get: "/v2/payments"
    };
  }
}

message ListPaymentsRequest {
  int32 page_size = 1 [(buf.validate.field) = {int32: {gte: 1, lte: 100}}];
  string page_token = 2; // cursor opaco
  PaymentStatus status_filter = 3;
  google.protobuf.Timestamp created_after = 4;
  google.protobuf.Timestamp created_before = 5;
}
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **API = Contrato** | API = interfaz completa (transporte + operaciones + semántica + gobernanza). Contrato = especificación formal máquina-leíble de esa interfaz (esquema + versionado + compatibilidad). |
| **OpenAPI = Contrato** | OpenAPI es *un formato* para expresar contratos REST. El contrato incluye además: políticas de versionado, deprecación, SLA, ejemplos, metadatos de gobernanza, contract tests. |
| **Versionado = Romper todo en v2** | Versionado semántico bien aplicado = mayoría de cambios son MINOR (additive). MAJOR solo para incompatibilidades reales. Deprecation policy evita "big bang". |
| **Contract testing = Testing de integración** | Contract testing (Pact) verifica *compatibilidad de interfaz* (consumidor/proveedor) en aislamiento, rápido, determinista. Testing de integración verifica *comportamiento del sistema* con dependencias reales. |
| **gRPC = Solo para microservicios internos** | gRPC + gRPC-Web / Connect / gRPC-Transcoding permite exponer APIs públicas con clientes generados, REST gateway, streaming bidireccional. No es exclusivo de interno. |
| **AsyncAPI = Solo para Kafka** | AsyncAPI 3.0 soporta Kafka, RabbitMQ, NATS, MQTT, Solace, HTTP Webhooks, WebSockets, Server-Sent Events, AMQP, Pulsar, Kinesis. Es agnóstico al broker. |
| **Más campos en el contrato = Mejor** | Contratos gruesos (fat) acoplan consumidores a detalles innecesarios. Principio de segregación de interfaces: contratos finos, cohesivos, específicos por caso de uso / bounded context. |
| **Validación en contrato = Validación de negocio** | JSON Schema / Protobuf validan *estructura y restricciones básicas* (tipo, formato, rangos, enums). Reglas de negocio complejas (saldo, stock, reglas temporales) pertenecen a la capa de aplicación, no al contrato. |
| **Schema Registry = Solo para Avro/Protobuf** | Buf Schema Registry, Apicurio, Confluent SR soportan JSON Schema, OpenAPI, AsyncAPI, Protobuf, Avro. El registro es agnóstico al formato. |
| **API Gateway = Sustituto de gobernanza de contratos** | Gateway aplica políticas transversales (auth, rate limit, logging, routing). Gobernanza de contratos (linting, breaking detection, versionado, design review) es responsabilidad de los equipos + plataforma, no del gateway. |

## Idea clave

**El contrato es la frontera explícita que permite la autonomía.** Sin contratos máquina-leíbles, versionados y gobernados, cada integración es acoplamiento implícito, rompimientos en producción y coordinación manual. Con contratos: equipos autónomos, evolución independiente, validación automática (linting, breaking detection, contract testing), generación de código/clients/docs, y observabilidad de la superficie de integración. La madurez de ingeniería de una organización se mide por **qué tan bien gestiona sus contratos**, no por cuántos microservicios tiene.

## Enlaces

- [[MOC - Arquitectura]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Seguridad]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Manejo de errores]]
- [[Patrones de diseño]]
- *Decisiones arquitectónicas y ADR* (pendiente en MOC Arquitectura)
- [[Microservicios]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[ISO/IEC 25010 - Calidad de sistemas y software]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]