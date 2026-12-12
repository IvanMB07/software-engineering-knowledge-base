---
tipo: concept
ambitos:
  - arquitectura
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
---

# Qué es arquitectura y qué decisiones incluye

La **arquitectura de software** es la estructura fundamental de un sistema: los elementos significativos que lo componen, las relaciones entre ellos y con su entorno, y los principios que guían su diseño y evolución. Comprende el conjunto de **decisiones arquitectónicas**: aquellas con impacto sistémico, costosas de revertir y que condicionan la capacidad del sistema para satisfacer sus atributos de calidad.

La idea central es que la arquitectura no es "todo el diseño", sino el subconjunto de decisiones que definen la forma del sistema y acotan el resto del trabajo. Distinguir qué es arquitectura y qué es diseño detallado permite concentrar el esfuerzo de deliberación donde más importa, documentar las decisiones que serán difíciles de cambiar y evitar que la estructura del sistema surja por accidente.

## Qué es arquitectura de software

Existen definiciones complementarias que convergen en la misma idea. La práctica recomendada **IEEE 1471-2000** introdujo una formulación ampliamente utilizada sobre la organización fundamental de un sistema, sus componentes, relaciones y principios de diseño y evolución. La familia normativa evolucionó a ISO/IEC/IEEE 42010; la edición vigente consultada es **ISO/IEC/IEEE 42010:2022**, que especifica requisitos para la estructura y expresión de una descripción de arquitectura, distinguiéndola de la arquitectura de la entidad descrita. **Bass, Clements y Kazman** (SEI) la definen como el *conjunto de estructuras necesarias para razonar sobre el sistema, que comprenden elementos de software, relaciones entre ellos y propiedades de ambos*. El **SWEBOK v4.0** la trata como una de sus áreas de conocimiento centrales, subrayando que incluye tanto las estructuras como las decisiones y su justificación.

De estas definiciones se extraen tres rasgos recurrentes:

- **Estructura**: identifica los elementos relevantes (módulos, componentes, servicios) y sus relaciones.
- **Principios y decisiones**: no basta con la forma estática; importa *por qué* se eligió esa forma y qué alternativas se descartaron.
- **Alto coste de cambio**: la arquitectura agrupa las decisiones difíciles o caras de revertir, frente a las decisiones locales y fácilmente modificables.

## Qué decisiones incluye (tipología)

Las decisiones arquitectónicas pueden agruparse en categorías. No todas las decisiones de un proyecto son arquitectónicas; lo son aquellas con alcance sistémico o coste de cambio elevado.

| Categoría | Qué decide | Ejemplos |
|-----------|------------|----------|
| **Estructural** | Estilo, límites de componentes, módulos e interfaces | Capas, hexagonal, microservicios, event-driven, monolito modular |
| **De calidad** | Atributos prioritarios y sus trade-offs | Rendimiento frente a consistencia, seguridad frente a usabilidad, disponibilidad frente a coste |
| **Tecnológica** | Stack principal e infraestructura core | Lenguaje, base de datos (SQL/NoSQL), mensajería, proveedor cloud, framework |
| **De datos** | Modelos, propiedad, consistencia, particionamiento | Ownership de datos, ACID frente a consistencia eventual, sharding, migración de esquema |
| **De integración** | APIs, contratos, protocolos, límites de contexto | REST frente a gRPC frente a GraphQL, API Gateway frente a BFF, bounded contexts (DDD) |
| **Operativa** | Observabilidad, despliegue, configuración, recuperación | Logging, trazas y métricas, CI/CD, feature flags, disaster recovery, canary releases |
| **Organizativa** | Ownership, topología de equipos, carga cognitiva | Ley de Conway, Team Topologies (stream-aligned, platform, enabling) |

> **Criterio operativo**: una decisión es arquitectónica si cambiarla obliga a tocar varios módulos o servicios y a coordinar equipos. Si puede resolverse dentro de un módulo con pruebas locales, es diseño detallado.

## Arquitectura frente a diseño detallado

La confusión más habitual es tratar arquitectura y diseño detallado como sinónimos. Se diferencian en nivel de abstracción, coste de cambio y horizonte temporal.

| Dimensión | Arquitectura | Diseño detallado |
|-----------|--------------|------------------|
| **Nivel de abstracción** | Macro: sistema, subsistemas, fronteras | Micro: clases, funciones, algoritmos |
| **Coste de cambio** | Alto (estructural, transversal) | Bajo o medio (local, encapsulado) |
| **Horizonte** | Vida del sistema (años) | Iteraciones o sprints (semanas) |
| **Stakeholders** | Negocio, arquitectura, tech leads, producto | Desarrolladores, QA, tech leads |
| **Verificación** | Fitness functions, revisiones de arquitectura | Pruebas unitarias, revisión de código, análisis estático |
| **Reversibilidad** | Difícil (patrón strangler fig, migraciones) | Fácil (refactoring continuo) |

## Gobernanza: cómo se toman y documentan las decisiones

La arquitectura no se define una sola vez; se gobierna. Tres mecanismos sostienen esa gobernanza:

1. **ADR (Architecture Decision Records)**: registran cada decisión significativa con su contexto, la decisión tomada, las consecuencias y las alternativas consideradas. Formato ligero en Markdown, versionado en el repositorio.
2. **Fitness functions**: pruebas automatizadas que verifican propiedades arquitectónicas en integración continua (por ejemplo, "sin ciclos entre capas", "latencia p99 < 200 ms", "cobertura > 80 %").
3. **Arquitectura evolutiva**: los cambios se hacen de forma incremental y guiados por fitness functions, evitando reescrituras "big bang".

## Ventajas y limitaciones

La arquitectura aporta beneficios claros, pero también introduce riesgos si se sobre-dimensiona.

**Ventajas**

- **Alineación técnico-negocio**: los atributos de calidad explícitos traducen objetivos de negocio en restricciones técnicas.
- **Reducción de riesgo**: las decisiones costosas se toman conscientemente, con alternativas evaluadas.
- **Comunicación**: diagramas, ADR y vocabulario común entre stakeholders.
- **Evolución controlada**: las fitness functions habilitan refactoring seguro.

**Limitaciones y trade-offs**

| Riesgo | Descripción | Mitigación |
|--------|-------------|------------|
| **Sobre-arquitectura** | Decisiones prematuras que añaden complejidad innecesaria | YAGNI, diferir hasta el "último momento responsable", spikes/POC |
| **Parálisis por análisis** | Exceso de deliberación que retrasa la entrega | Time-boxing, responsable de decisión, clasificar reversible frente a irreversible |
| **Deriva (drift)** | La arquitectura documentada difiere de la real | Fitness functions en CI, revisiones periódicas, gobernanza ligera |
| **Coste de oportunidad** | Tiempo invertido en decisiones que podrían delegarse | Clasificar decisión: arquitectónica frente a diseño frente a implementación |

## Ejemplo: monolito modular frente a microservicios

Una plataforma de e-commerce nueva debe decidir su estilo arquitectónico inicial. La comparación ayuda a razonar el trade-off:

| Dimensión | Monolito modular | Microservicios |
|-----------|------------------|----------------|
| **Estructura** | Módulos por dominio en un mismo proceso | Servicios independientes por bounded context |
| **Despliegue** | Unitario y simple | Independiente; requiere orquestación (K8s) |
| **Datos** | Base de datos compartida, transacciones ACID sencillas | Base de datos por servicio, consistencia eventual, sagas |
| **Equipo** | Equipo único o pequeño, baja carga cognitiva | Varios equipos, ownership claro, alta autonomía |
| **Latencia** | Llamadas en proceso (ns-µs) | Llamadas de red (ms); requiere circuit breakers y reintentos |
| **Pruebas** | Integración sencilla, aislamiento difícil | Contract testing, contratos dirigidos por el consumidor |
| **Escalabilidad** | Vertical y réplicas completas | Horizontal granular por servicio |

El resultado puede registrarse como un ADR:

```markdown
## ADR-001: Monolito modular para MVP de e-commerce

### Contexto
Producto nuevo, equipo de 6 desarrolladores, time-to-market crítico, dominio en exploración.

### Decisión
Arrancar con monolito modular (Spring Boot / Node.js + PostgreSQL). Módulos por bounded context
con límites estrictos y sin tablas compartidas. Extraer servicios solo cuando: (a) la carga cognitiva
supere al equipo, (b) se requiera escalabilidad diferenciada, o (c) se necesite despliegue independiente.

### Consecuencias
+ Velocidad inicial alta, depuración simple, transacciones ACID.
- Riesgo de acoplamiento accidental (mitigado con tests de ArchUnit en CI).
- La extracción futura exige esfuerzo (planificada con el patrón strangler fig).

### Alternativas consideradas
- Microservicios desde el día 1: descartado por complejidad operativa y carga cognitiva.
- Serverless (FaaS): descartado por vendor lock-in, cold starts y depuración difícil.
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **Arquitectura = diseño detallado** | La arquitectura son las decisiones costosas de revertir con impacto sistémico; el diseño detallado implementa dentro de esos límites |
| **Arquitectura = infraestructura** | La infraestructura (K8s, cloud, CI/CD) soporta la arquitectura; no la define por sí misma |
| **Arquitectura = patrones** | Los patrones son soluciones recurrentes a problemas; la arquitectura es el conjunto de decisiones que los selecciona y compone |
| **Arquitectura emergente = no tener arquitectura** | Es arquitectura que evoluciona con retroalimentación real, gobernada por fitness functions; no es ausencia de decisiones |
| **Arquitectura = documentación extensa** | La documentación sirve si ayuda a razonar, decidir y evolucionar; su volumen no demuestra calidad |

## Visualización

```mermaid
flowchart TD
    A[Requerimientos de negocio + atributos de calidad] --> B{Decisiones arquitectónicas}
    B --> C[Estructura: estilos y límites]
    B --> D[Calidad: priorización y trade-offs]
    B --> E[Tecnología: stack e infraestructura]
    B --> F[Datos: modelos y consistencia]
    B --> G[Integración: APIs y contratos]
    B --> H[Operación: observabilidad y despliegue]
    B --> I[Organización: equipos y ownership]

    C --> J[ADR: documentación viva]
    D --> J
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J

    J --> K[Fitness functions: validación en CI]
    K --> L[Arquitectura real = arquitectura documentada]
    L --> M[Evolución controlada]
```

*El diagrama muestra cómo las decisiones arquitectónicas se documentan en ADR y se validan con fitness functions para mantener la arquitectura real alineada con la documentada y favorecer una evolución controlada.*

## Idea clave

La arquitectura es el conjunto de decisiones que determinan la forma del sistema y que resultan caras de revertir. Su valor no reside en la cantidad de documentación, sino en hacer **explícitos** los trade-offs, **justificar** las decisiones (ADR) y **verificarlas** de forma continua (fitness functions). Sin atributos de calidad medibles la arquitectura es opinión; sin registro de decisiones se convierte en conocimiento que se pierde; sin verificación, la arquitectura documentada deja de coincidir con la real.

## Enlaces

- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Fundamentos]]
- [[Atributos de calidad y restricciones]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Complejidad y gestión de la complejidad]]
- [[Deuda técnica]]
- [[Evolución y mantenimiento del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]

