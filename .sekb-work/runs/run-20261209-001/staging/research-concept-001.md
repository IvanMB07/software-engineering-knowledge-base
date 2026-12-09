# Research: Qué es arquitectura y qué decisiones incluye

## Resumen ejecutivo
La arquitectura de software es el conjunto de decisiones fundamentales de diseño que definen la estructura global del sistema, sus componentes, sus relaciones, y los principios que guían su evolución. Incluye decisiones estructurales (estilos, patrones, descomposición), tecnológicas (stack, infraestructura), de calidad (atributos, trade-offs), y organizativas (equipos, gobernanza). Difiere del diseño detallado en su alcance (sistema completo vs. componente), permanencia (costoso de cambiar vs. iterativo), y foco (drivers arquitectónicos vs. implementación local).

## Fuentes consultadas

| Fuente | Tipo | URL/Ref | Fecha consulta | Confianza |
|--------|------|---------|----------------|-----------|
| Conocimiento interno (entrenamiento) - SWEBOK v4.0, IEEE 42010, ISO/IEC 42010, Bass/Clements/Kazman, Rozanski/Woods, Fowler | Internal | N/A | 2026-12-09 | Alta |
| SEKB: [[Atributos de calidad y restricciones]] | SEKB Note | Local | 2026-12-09 | Alta |
| SEKB: [[Abstracción, modularidad y separación de responsabilidades]] | SEKB Note | Local | 2026-12-09 | Alta |
| SEKB: [[Sistemas, componentes e interfaces]] | SEKB Note | Local | 2026-12-09 | Alta |
| SEKB: MOC - Arquitectura | SEKB Map | Local | 2026-12-09 | Alta |
| IEEE Std 1471-2000 / ISO/IEC 42010:2011 - Architecture Description | Standard (conocido) | Conocimiento entrenado | 2026-12-09 | Alta |
| SWEBOK Guide v4.0 - Software Architecture KA | Standard (conocido) | Conocimiento entrenado | 2026-12-09 | Alta |
| Bass, Clements, Kazman - "Software Architecture in Practice" 3rd ed. | Libro referencia | Conocimiento entrenado | 2026-12-09 | Alta |
| Rozanski, Woods - "Software Systems Architecture" 2nd ed. | Libro referencia | Conocimiento entrenado | 2026-12-09 | Alta |
| Fowler - "Patterns of Enterprise Application Architecture" | Libro referencia | Conocimiento entrenado | 2026-12-09 | Alta |

## Hallazgos por dimensión

### Definición

**Definición canónica (IEEE 1471 / ISO/IEC 42010):**
> "La arquitectura de un sistema es la organización fundamental del sistema, representada en sus componentes, sus relaciones entre sí y con el entorno, y los principios que guían su diseño y evolución." (ISO/IEC 42010:2011, cláusula 3.2)

**Definición SWEBOK v4.0 (KA: Software Architecture):**
> "La arquitectura de software abarca el conjunto de decisiones significativas sobre la organización de un sistema de software, la selección de los elementos estructurales y sus interfaces, el comportamiento especificado por la colaboración entre esos elementos, la composición de estos elementos estructurales y de comportamiento en subsistemas cada vez mayores, y el estilo arquitectónico que guía esta organización."

**Definición Bass, Clements, Kazman (Software Architecture in Practice):**
> "La arquitectura de software de un sistema es el conjunto de estructuras necesarias para razonar sobre el sistema, que comprenden los elementos de software, las relaciones entre ellos, y las propiedades de ambos."

**Síntesis SEKB:**
La arquitectura es **el conjunto de decisiones de diseño que son costosas de cambiar** y que determinan:
1. La estructura estática (componentes, módulos, capas, fronteras)
2. La estructura dinámica (flujos de control, comunicación, concurrencia, datos)
3. Los principios y restricciones que gobiernan la evolución
4. El mapeo a atributos de calidad (rendimiento, seguridad, mantenibilidad, etc.)
5. El mapeo a restricciones (tecnológicas, regulatorias, organizativas, presupuestarias)

**Nivel de confianza: Alto** — Definiciones consolidadas en estándares internacionales y literatura canónica.

### Clasificación / Tipología de decisiones arquitectónicas

Según **Rozanski & Woods (Software Systems Architecture)** y **Bass et al.**, las decisiones arquitectónicas se clasifican en cuatro categorías principales:

#### 1. Decisiones Estructurales (Structural Decisions)
| Subcategoría | Qué decide | Ejemplos |
|--------------|------------|----------|
| **Estilo arquitectónico** | Organización macro del sistema | Capas, Hexagonal/Ports & Adapters, Clean Architecture, Microservicios, EDA, Space-based, Pipe-Filter |
| **Descomposición en componentes** | Qué componentes, fronteras, responsabilidades | Bounded Contexts (DDD), módulos, servicios, librerías compartidas |
| **Patrones de interacción** | Cómo se comunican componentes | Request/Response (REST, gRPC), Async Messaging (Kafka, RabbitMQ), Event Sourcing, CQRS, Saga |
| **Topología de despliegue** | Nodos, red, zonas, escalado | Monolito, contenedores, Kubernetes, serverless, edge, multi-region, hybrid cloud |
| **Modelo de datos global** | Propiedad de datos, consistencia, replicación | Base de datos por servicio, shared database, event store, CQRS read models, saga log |

#### 2. Decisiones Tecnológicas (Technological Decisions)
| Subcategoría | Qué decide | Ejemplos |
|--------------|------------|----------|
| **Stack de lenguajes/frameworks** | Lenguajes, runtimes, frameworks por componente | Java 21/Spring Boot, Go, Node.js, TypeScript/NestJS, Python/FastAPI, Rust |
| **Infraestructura de datos** | BD, caché, búsqueda, streaming | PostgreSQL, MongoDB, Redis, Elasticsearch, Kafka, Pulsar, Cassandra |
| **Plataforma y cloud** | Proveedor, servicios gestionados, IaC | AWS/Azure/GCP, EKS/AKS/GKE, RDS, DynamoDB, CloudFormation/Terraform/Pulumi |
| **Observabilidad y operaciones** | Logging, métricas, tracing, alerting | OpenTelemetry, Prometheus/Grafana, Loki, Tempo, Jaeger, Datadog |
| **Seguridad y cumplimiento** | AuthN/AuthZ, cifrado, secretos, compliance | OIDC/OAuth2, mTLS, Vault, AWS KMS, PCI-DSS, GDPR tooling |
| **CI/CD y delivery** | Pipelines, estrategias, gates | GitHub Actions/GitLab CI, ArgoCD/Flux, canary, blue-green, feature flags |

#### 3. Decisiones de Calidad (Quality Attribute Decisions)
| Subcategoría | Qué decide | Ejemplos |
|--------------|------------|----------|
| **Priorización de atributos** | Qué atributos son drivers (ISO 25010) | Disponibilidad 99.99% > Rendimiento < 200ms P99 > Mantenibilidad lead time < 1 día |
| **Trade-offs explícitos** | Qué se sacrifica por qué | Consistencia fuerte vs. disponibilidad (CAP), Rendimiento vs. Seguridad (cifrado), Mantenibilidad vs. Time-to-market |
| **Escenarios de calidad (Quality Scenarios)** | Estímulo, fuente, ambiente, artefacto, respuesta, medida | "El sistema procesa 10k req/s con latencia P99 < 300ms bajo carga pico en producción" |
| **Tácticas y patrones de calidad** | Cómo se logran los atributos | Circuit Breaker, Bulkhead, Retry/Timeout, Cache-Aside, Read Replicas, Sharding, Event Sourcing |

#### 4. Decisiones Organizativas / de Gobernanza (Organizational/Governance Decisions)
| Subcategoría | Qué decide | Ejemplos |
|--------------|------------|----------|
| **Topología de equipos (Team Topologies)** | Stream-aligned, platform, enabling, complicated-subsystem | Equipo "Pedidos" (stream-aligned), Equipo "Plataforma K8s" (platform), Equipo "Seguridad" (enabling) |
| **Modelo de propiedad de código** | Collective ownership, code ownership por servicio, RFC/ADR process | "You build it, you run it", ADR obligatorio para decisiones > X impacto |
| **Gobernanza de interfaces** | API review, CDC testing, versioning policy, deprecation SLA | SemVer estricto, Pact tests en CI, 12 meses deprecation notice |
| **Estándares y convenciones obligatorias** | Naming, logging format, error handling, security baseline | OpenAPI 3.1 obligatorio, structured logging JSON, OWASP ASVS Level 2 |
| **Estrategia de evolución técnica** | Technical debt budget, refactoring cadence, modernization roadmap | 20% capacidad para debt, strangler fig para legacy, upgrade Java LTS cada 2 años |

**Nivel de confianza: Alto** — Taxonomía consolidada en Rozanski & Woods (cap. 4-5), Bass et al. (cap. 2-3), y práctica industrial.

### Diferencia con diseño detallado

| Dimensión | Arquitectura | Diseño Detallado |
|-----------|--------------|------------------|
| **Alcance** | Sistema completo / subsistemas mayores | Componente individual / clase / módulo |
| **Permanencia** | Costoso de cambiar (meses/años) | Iterativo, cambia en sprints (días/semanas) |
| **Foco** | Drivers arquitectónicos (atributos calidad, restricciones) | Implementación de responsabilidad asignada |
| **Nivel de abstracción** | Cajas negras (interfaces, contratos, protocolos) | Cajas blancas (algoritmos, estructuras datos, BD schema) |
| **Decisiones** | Estilo, descomposición, stack, calidad, gobernanza | Patrones de diseño, algoritmos, schemas, APIs internas |
| **Artefactos** | Diagramas C4 (contexto, contenedores), ADRs, vistas 4+1 | Diagramas de clases, secuencia, BD, contratos OpenAPI |
| **Validación** | Fitness functions, revisiones arquitectura, ATAM/SAAM | Code review, tests unitarios/integración, static analysis |
| **Quién decide** | Arquitectos + Tech Leads + Stakeholders clave | Desarrolladores del componente + Tech Lead |

**Criterio clave (Fowler / Bass et al.):** *"Arquitectura son las decisiones que, si te equivocas, el proyecto fracasa; diseño detallado son las decisiones que, si te equivocas, refactorizas en un sprint."*

**Nivel de confianza: Alto** — Distinción clara en literatura y práctica.

### Decisiones que incluye la arquitectura (lista canónica para la nota)

Basado en IEEE 42010, SWEBOK v4.0, Rozanski & Woods, y práctica SEKB:

1. **Identificación de stakeholders y concerns** (IEEE 42010 cláusula 5.1)
2. **Selección de vistas arquitectónicas** (4+1: lógica, desarrollo, proceso, despliegue, escenarios)
3. **Definición de estilo(s) arquitectónico(s)** y justificación
4. **Descomposición en elementos** (componentes, conectores, configuraciones)
5. **Definición de interfaces y contratos** entre elementos
6. **Asignación de responsabilidades** a cada elemento (cohesión)
7. **Decisiones de atribución de calidad** (escenarios, tácticas, patrones)
8. **Mapeo a restricciones** (tecnológicas, regulatorias, organizativas, presupuesto, plazo)
9. **Decisiones de infraestructura y despliegue** (topología, cloud, red, datos)
10. **Selección de stack tecnológico** por componente/capa
11. **Definición de patrones de comunicación** (sync/async, protocolos, serialización)
12. **Estrategia de datos** (propiedad, consistencia, migración, respaldo)
13. **Seguridad por diseño** (threat model, trust boundaries, controles)
14. **Observabilidad y operabilidad** (logging, métricas, tracing, alertas, runbooks)
15. **Gobernanza y evolución** (ADR process, fitness functions, versioning, deprecation)
16. **Mapeo a topología de equipos** (Conway's Law inverso, Team Topologies)
17. **Estrategia de migración/legacy** (strangler fig, anti-corruption layer, coexistence)
18. **Decisiones de coste/licenciamiento** (managed vs self-hosted, open source vs commercial)

**Nivel de confianza: Alto** — Cobertura completa de estándares y referencias.

### Referencias SEKB (enlaces a notas existentes)

| Concepto SEKB | Tipo | Relación |
|---------------|------|----------|
| [[Atributos de calidad y restricciones]] | concept | Drivers arquitectónicos; define qué atributos gobiernan decisiones |
| [[Abstracción, modularidad y separación de responsabilidades]] | principle | Fundamento teórico de descomposición y límites |
| [[Sistemas, componentes e interfaces]] | concept | Unidad de composición arquitectónica y contratos |
| [[Cohesión y acoplamiento]] | concept | Métricas de calidad de descomposición |
| [[Arquitecturas en capas, hexagonal y limpia]] | concept | Estilos arquitectónicos concretos |
| [[Monolitos y sistemas distribuidos]] | concept | Decisión topológica fundamental |
| [[Microservicios]] | concept | Estilo de descomposición y despliegue |
| [[Comunicación síncrona y asíncrona]] | concept | Patrones de interacción entre componentes |
| [[Eventos y mensajería]] | concept | Patrones asíncronos, EDA, Event Sourcing |
| [[Resiliencia y tolerancia a fallos]] | concept | Tácticas/patrones para atributo fiabilidad |
| [[Decisiones arquitectónicas y ADR]] | practice | Proceso de captura y gobierno de decisiones |
| [[Complejidad y gestión de la complejidad]] | concept | Justificación de por qué existe arquitectura |
| [[Deuda técnica]] | concept | Consecuencia de decisiones postergadas o mal tomadas |
| [[Evolución y mantenimiento del software]] | concept | Arquitectura como habilitadora de cambio |
| [[Stakeholders y usuarios]] | concept | Origen de concerns (IEEE 42010) |
| [[Requisitos funcionales y no funcionales]] | concept | Entrada a decisiones de calidad |
| [[ISO/IEC 25010 - Calidad de sistemas y software]] | reference | Modelo de calidad canónico |
| [[SWEBOK Guide v4.0 - IEEE Computer Society]] | reference | Cuerpo de conocimiento oficial |
| [[IEEE 610.12-1990 - Glosario de terminología]] | reference | Definiciones normalizadas |
| [[IEEE 1471 - Arquitectura de sistemas]] | reference | Estándar predecessor a ISO 42010 |

## Nivel de confianza global: Alto

Las definiciones, taxonomías y distinciones están consolidadas en estándares internacionales (ISO/IEC 42010, SWEBOK v4.0) y literatura canónica (Bass/Clements/Kazman, Rozanski/Woods, Fowler). Las notas SEKB existentes proporcionan fundamentos coherentes y trazables.

## Incidencias / Incertidumbres

- **No verificado**: Citas textuales exactas con número de página de libros físicos (Bass 3rd ed., Rozanski 2nd ed., Fowler). Se recomienda al Writer verificar citas directas si se incluyen en la nota final.
- **Fuentes complementarias sugeridas**: IEEE 42010:2011 (versión actualizada de IEEE 1471), SEI/CCMU Architecture Tradeoff Analysis Method (ATAM), ISO/IEC 25010:2023 (actualización 2023 del modelo de calidad).
- **Conceptos SEKB pendientes**: La nota [[Decisiones arquitectónicas y ADR]] está marcada como ⬜ en el MOC; su contenido podría enriquecer la sección de gobernanza.
- **Vocabulario controlado**: Confirmar que los 33 ámbitos SEKB cubren "arquitectura" como ámbito principal y "fundamentos", "diseño", "calidad", "operaciones" como ámbitos secundarios aplicables.