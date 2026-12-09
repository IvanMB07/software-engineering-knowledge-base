---
tipo: concept
ambitos: [fundamentos]
estado: draft
fuentes:
  - "ISO/IEC/IEEE 42010:2011 - Systems and software engineering — Architecture description"
  - "Bass, L., Clements, P., Kazman, R. - Software Architecture in Practice (3rd ed.)"
  - "Fowler, M. - 'Who needs an architect?' / 'Architecture vs Design' (martinfowler.com)"
  - "Ford, N., Parsons, R., Kua, P. - Building Evolutionary Architectures"
---

# Qué es arquitectura y qué decisiones incluye

> La arquitectura de software es la estructura fundamental de un sistema, comprendiendo sus componentes significativos, sus relaciones y los principios que guían su diseño y evolución. Las decisiones arquitectónicas son aquellas con impacto sistémico, costosas de revertir y que afectan atributos de calidad críticos.

## Contexto

Todo sistema de software tiene una arquitectura, sea explícita o implícita. Entender qué constituye la arquitectura y qué decisiones la definen permite:

- Distinguir lo esencial de lo accidental en el diseño
- Tomar decisiones conscientes sobre trade-offs que serán costosos de cambiar
- Comunicar la estructura del sistema a stakeholders técnicos y no técnicos
- Establecer gobernanza ligera (ADRs, fitness functions) para evitar deriva arquitectónica

## Explicación

### Definición

Según **ISO 42010/IEEE 1471**, la arquitectura es: *"Organización fundamental de un sistema, encarnada en sus componentes, sus relaciones entre sí y con el entorno, y los principios que guían su diseño y evolución"* [^1].

Para **Bass, Clements y Kazman (SEI)**: *"El conjunto de estructuras necesarias para razonar sobre el sistema, que comprenden elementos de software, relaciones entre ellos y propiedades de ambos"* [^2].

**Distinción clave**: Arquitectura ≠ Diseño detallado. La arquitectura define lo *esencial* y *costoso de cambiar*; el diseño detallado completa la implementación dentro de los límites arquitectónicos.

### Tipología de decisiones arquitectónicas

| Categoría | Qué decide | Ejemplos |
|-----------|------------|----------|
| **Estructura** | Estilo/patrón, límites de componentes, módulos | Capas, microservicios, event-driven, hexagonal, modular monolith |
| **Calidad** | Atributos prioritarios y sus trade-offs | Rendimiento vs consistencia, seguridad vs usabilidad, disponibilidad vs costo |
| **Tecnológicas** | Stack principal, infraestructura core | Lenguaje principal, DB (SQL/NoSQL), mensajería, cloud provider, frameworks |
| **Datos** | Modelos, propiedad, consistencia, particionamiento | Ownership de datos, ACID vs eventual consistency, sharding, migración de esquema |
| **Integración** | APIs, contratos, protocolos, límites de contexto | REST vs gRPC vs GraphQL, API Gateway vs BFF, bounded contexts (DDD) |
| **Operativas** | Observabilidad, deployment, configuración, DR | Logging/tracing/metrics, CI/CD, feature flags, disaster recovery, canary releases |
| **Organizativas/Equipo** | Ownership, topología de equipos, carga cognitiva | Conway's Law, team topologies (stream-aligned, platform, enabling), cognitive load |

[^1]: ISO/IEC/IEEE 42010:2011
[^2]: Bass, Clements, Kazman - *Software Architecture in Practice*

### Mecánica de gobernanza

1. **ADRs (Architecture Decision Records)**: Documentan cada decisión significativa con: contexto, decisión, consecuencias, alternativas consideradas. Formato ligero (Markdown), versionado en repo.
2. **Fitness functions**: Pruebas automatizadas que validan restricciones arquitectónicas (ej. "no ciclos entre capas", "latencia p99 < 200ms", "cobertura de tests > 80%"). Ejecutadas en CI/CD.
3. **Arquitectura evolutiva** (Ford, Parsons, Kua): Cambios incrementales guiados por fitness functions, evitando "big bang rewrites".

### Ventajas

- **Alineación técnico-negocio**: Atributos de calidad explícitos traducen requerimientos de negocio a restricciones técnicas
- **Reducción de riesgo**: Decisiones costosas tomadas conscientemente, con alternativas evaluadas
- **Comunicación compartida**: Diagramas, ADRs y vocabulario común entre stakeholders
- **Evolución controlada**: Fitness functions habilitan refactoring seguro y arquitectura evolutiva

### Limitaciones y trade-offs

| Riesgo | Descripción | Mitigación |
|--------|-------------|------------|
| **Over-architecture** | Decisiones prematuras que aumentan complejidad innecesaria | YAGNI, defer decisions until "last responsible moment", spike/POC |
| **Analysis paralysis** | Exceso de deliberación retrasa entrega de valor | Time-boxing, decision owner, reversible vs irreversible classification |
| **Drift** | Arquitectura documentada ≠ arquitectura real | Fitness functions en CI, revisiones periódicas, governance ligero |
| **Costo de oportunidad** | Tiempo en decisiones que podrían delegarse/postergarse | Clasificar decisiones: arquitectónicas vs de diseño vs implementación |

## Ejemplo

**Decisión**: *Elegir entre monolito modular vs microservicios para una plataforma de e-commerce nueva*

| Dimensión | Monolito modular | Microservicios |
|-----------|------------------|----------------|
| **Estructura** | Módulos por dominio (catálogo, pedidos, usuarios) en mismo proceso | Servicios independientes por bounded context |
| **Deployment** | Unitario, simple | Independiente, requiere orquestación (K8s) |
| **Datos** | DB compartida, transacciones ACID fáciles | DB por servicio, eventual consistency, sagas |
| **Equipo** | Equipo único o pocos, low cognitive load | Múltiples equipos, ownership claro, alta autonomía |
| **Latencia** | Llamadas en proceso (ns-µs) | Red (ms), requiere circuit breakers, retries |
| **Testing** | Fácil integración, difícil aislar | Contract testing, consumer-driven contracts |
| **Escalabilidad** | Vertical + réplicas completas | Horizontal granular por servicio |

**ADR resultante** (extracto):
```markdown
## ADR-001: Monolito modular para MVP e-commerce

### Contexto
Nuevo producto, equipo de 6 devs, time-to-market crítico, dominio en exploración.

### Decisión
Arrancar con monolito modular (Spring Boot / Node.js + PostgreSQL). Módulos por bounded context con límites estrictos (no shared DB tables). Extraer servicios solo cuando: (a) carga cognitiva > equipo, (b) escalabilidad diferenciada requerida, (c) deployment independiente necesario.

### Consecuencias
+ Velocidad inicial alta, debugging simple, transacciones ACID
- Riesgo de acoplamiento accidental (mitigado: ArchUnit tests en CI)
- Extracción futura requiere esfuerzo (planificado: strangler fig pattern)

### Alternativas consideradas
- Microservicios desde día 1: descartado por complejidad operativa y cognitive load
- Serverless (FaaS): descartado por vendor lock-in, cold starts, debugging difícil
```

## Límites y confusiones frecuentes

| Concepto | Diferencia clave |
|----------|------------------|
| **Arquitectura vs Diseño detallado** | Arquitectura = decisiones costosas de revertir, impacto sistémico. Diseño = cómo implementar dentro de esos límites |
| **Arquitectura vs Infraestructura** | Infraestructura (K8s, cloud, CI/CD) soporta la arquitectura; no la define |
| **Arquitectura vs Patrones** | Patrones (layered, CQRS, event sourcing) son *soluciones recurrentes* a problemas arquitectónicos; la arquitectura es el *conjunto de decisiones* que los selecciona y compone |
| **Arquitectura emergente vs Big Design Up Front** | No es "sin arquitectura"; es arquitectura que evoluciona con feedback real, gobernada por fitness functions |

## Visualización

```mermaid
graph TD
    A[Requerimientos de negocio\n+ Atributos de calidad ISO 25010] --> B{Decisiones\narquitectónicas}
    B --> C[Estructura\nEstilos, límites]
    B --> D[Calidad\nPriorización, trade-offs]
    B --> E[Tecnológicas\nStack, infra]
    B --> F[Datos\nModelos, consistencia]
    B --> G[Integración\nAPIs, contratos]
    B --> H[Operativas\nObservabilidad, deploy]
    B --> I[Organizativas\nEquipos, ownership]

    C --> J[ADRs\nDocumentación viva]
    D --> J
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J

    J --> K[Fitness Functions\nValidación automática en CI]
    K --> L[Arquitectura real\n= Arquitectura documentada]
    L --> M[Evolución controlada\n+ Refactoring seguro]
```

*Diagrama: Flujo desde requerimientos a decisiones, documentación (ADRs) y validación continua (fitness functions) para evitar drift.*

## Enlaces

- [[ADR - Architecture Decision Records]] (por crear)
- [[Atributos de Calidad - ISO 25010]] (por crear)
- [[Patrones Arquitectónicos]] (por crear)
- [[Arquitectura Evolutiva]] (por crear)
- [[Conway's Law y Team Topologies]] (por crear)

> **Nota**: Las notas enlazadas marcadas como "por crear" no existen aún en el vault SEKB. Se incluyen como referencias futuras para mantener coherencia cuando se desarrollen.