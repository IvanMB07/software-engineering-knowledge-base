---
tipo: concept
ambitos:
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
---


# Ciclo de vida y proceso de desarrollo

El **ciclo de vida del software (SDLC, Software Development Life Cycle)** es la secuencia de fases, actividades y decisiones que transforma una necesidad o problema en un producto de software operativo y mantenible. El **proceso de desarrollo** es el conjunto organizado de prácticas, roles, artefactos y criterios que gobiernan cómo se ejecuta ese ciclo en un proyecto concreto.

La idea central es que construir software no es un acto único sino una sucesión de transformaciones: necesidad → concepto → especificación → diseño → código → pruebas → operación → evolución. Cada fase produce artefactos verificables y criterios de salida que permiten controlar el riesgo y la calidad.

## Qué entendemos por ciclo de vida y proceso

En la práctica, "ciclo de vida" y "proceso" se usan a veces como sinónimos, pero conviene distinguirlos:

- **Ciclo de vida (SDLC)**: la arquitectura temporal del proyecto — las fases macro, sus hitos de decisión y el flujo de trabajo entre ellas. Responde a "¿qué etapas atravesamos y en qué orden?".
- **Proceso de desarrollo**: el "cómo" operativo — roles, prácticas, herramientas, criterios de calidad, revisiones, métricas y gobernanza que se aplican dentro de cada fase. Responde a "¿cómo trabajamos día a día?".

No existe un único ciclo de vida universal. La elección (y a menudo la combinación) de modelo depende del tipo de producto, la incertidumbre de requisitos, la criticidad del sistema, la cultura organizativa y las restricciones regulatorias.

## Modelos clásicos de ciclo de vida

### Modelo en cascada (Waterfall)

Fases secuenciales y no superpuestas: Requisitos → Diseño → Implementación → Pruebas → Despliegue → Mantenimiento. Cada fase tiene criterios de entrada/salida formales y produce documentación base (SRS, SDD, planes de prueba).

| Ventajas | Limitaciones |
|----------|--------------|
| Claridad contractual, trazabilidad completa, adecuado para requisitos estables y sistemas críticos | Rigidez ante cambios, feedback tardío, riesgo de "integración grande al final" |

**Cuándo aplica**: sistemas embebidos con certificación (DO-178C, IEC 61508), proyectos contractuales con requisitos congelados, entornos regulatorios estrictos.

### Modelo en V

Extensión de la cascada que empareja cada fase de desarrollo con su fase de verificación correspondiente: Requisitos ↔ Pruebas de aceptación, Diseño arquitectónico ↔ Pruebas de sistema, Diseño detallado ↔ Pruebas de integración, Codificación ↔ Pruebas unitarias.

Refuerza la **verificación y validación temprana** y la trazabilidad bidireccional. Es el modelo de facto en automoción (ISO 26262), ferroviario (EN 50128), médico (IEC 62304).

### Modelo en espiral (Boehm, 1988)

Combina desarrollo iterativo con gestión de riesgo explícita. Cada espiral tiene cuatro cuadrantes: (1) Objetivos y restricciones, (2) Análisis de riesgo y prototipos, (3) Desarrollo y verificación, (4) Planificación de la siguiente iteración.

El radio de la espiral representa el coste acumulado; el ángulo, el progreso. **El riesgo es el motor**: si el análisis revela riesgo inaceptable, la iteración se dedica a mitigarlo (protótipos, simulaciones, análisis formales).

### Modelos incremental e iterativo

- **Incremental**: el producto se construye y entrega en *incrementos* funcionales (subconjuntos de requisitos). Cada incremento atraviesa mini-cascadas.
- **Iterativo**: el producto evoluciona por *refinamientos sucesivos* (versiones completas pero imperfectas que mejoran en cada vuelta).

En la práctica moderna suelen combinarse: **iterativo-incremental** (entregar incrementos en iteraciones de duración fija).

## Modelos ágiles: mapeo al ciclo de vida

Los métodos ágiles (Scrum, Kanban, XP, Lean) no rechazan el ciclo de vida; **comprimen y repiten** sus fases en iteraciones cortas (sprints de 1-4 semanas).

| Fase clásica | En Scrum (sprint) | En Kanban (flujo continuo) |
|--------------|-------------------|----------------------------|
| Requisitos | *Product Backlog refinement*, *Sprint Planning* | *Backlog replenishment*, políticas de entrada |
| Diseño | *Sprint Planning* (técnico), *Daily Scrum* (emergente) | *Diseño justo a tiempo* (JIT) |
| Construcción | *Sprint* (incremento *Done*) | *Work In Progress* limitado, *pull* |
| Pruebas | *Definition of Done*, *Sprint Review* | *Pruebas continuas*, *Definition of Done* por columna |
| Despliegue | *Sprint Review*, *Release* opcional | *Despliegue continuo* (CD) |
| Mantenimiento | *Product Backlog* (bugs, deuda técnica) | *Clases de servicio*, *expedite* |

**Diferencia clave**: en ágil, las fases no son hitos de fase única sino actividades *continuas* dentro de cada iteración. La documentación se reduce al mínimo necesario (*just enough*), y la trazabilidad se gestiona via *backlog* + *Definition of Done* + *traceability matrix* ligera.

### Modelos híbridos (Wagile, Scrumban, SAFe)

En organizaciones grandes coexisten ciclos de vida:
- **Nivel portfolio/programa**: planificación predictiva (PI Planning en SAFe, hitos contractuales).
- **Nivel equipo**: desarrollo iterativo-incremental (Scrum/Kanban).
- **Integración**: *System Demo* + *Inspect & Adapt* sincronizan ambos mundos.

## Fases universales del ciclo de vida

Independiente del modelo, todo proyecto de software atraviesa (explícita o implícitamente) estas fases:

```mermaid
flowchart TD
    A[Inicio / Concepción] --> B[Requisitos y análisis]
    B --> C[Diseño arquitectónico y detallado]
    C --> D[Construcción / Codificación]
    D --> E[Pruebas y verificación]
    E --> F[Despliegue y puesta en marcha]
    F --> G[Operación y mantenimiento]
    G -->|Feedback, cambios| B
    G -->|Nueva versión| A
```

### 1. Inicio / Concepción
- Identificación de la necesidad, *business case*, *stakeholders*, alcance preliminar, estimación *rough order of magnitude* (ROM).
- **Artefactos**: *Project Charter*, *Vision Document*, *Stakeholder Register*.
- **Hito**: *Go/No-Go* para invertir en análisis detallado.

### 2. Requisitos y análisis
- Elicitación, análisis, especificación y validación de requisitos funcionales y no funcionales.
- **Artefactos**: *SRS (Software Requirements Specification)*, *Use Cases / User Stories*, *Traceability Matrix*, *Glossary*.
- **Hito**: *Requirements Baseline* (revisión formal, firma).

### 3. Diseño arquitectónico y detallado
- Decisiones estructurales: estilos (capas, hexagonal, microservicios), patrones, *trade-offs* de atributos de calidad (rendimiento, seguridad, escalabilidad).
- **Artefactos**: *SADD (Software Architecture Description Document)*, *Design Documents*, *ADR (Architecture Decision Records)*, *Interface Contracts (API specs)*.
- **Hito**: *Design Review*, *Architecture Baseline*.

### 4. Construcción / Codificación
- Implementación según diseño, estándares de código, *peer reviews*, *static analysis*, *unit testing*.
- **Artefactos**: *Código fuente*, *Unit Test Suite*, *Code Review Records*, *Build Scripts*.
- **Hito**: *Code Complete*, *Static Analysis Gate*.

### 5. Pruebas y verificación
- Niveles: unidad → integración → sistema → aceptación. Tipos: funcionales, rendimiento, seguridad, usabilidad, regresión.
- **Artefactos**: *Test Plans*, *Test Cases/Scripts*, *Defect Reports*, *Test Summary Reports*, *Traceability Matrix actualizada*.
- **Hito**: *Test Readiness Review*, *Quality Gate* (cobertura, densidad de defectos, criterios de salida).

### 6. Despliegue y puesta en marcha
- *Release management*, *deployment automation*, *smoke tests*, *rollback plan*, *data migration*, *user training*.
- **Artefactos**: *Release Notes*, *Deployment Runbooks*, *Runbook de rollback*, *Acceptance Sign-off*.
- **Hito**: *Production Release*, *Go-Live*.

### 7. Operación y mantenimiento
- *Incident management*, *problem management*, *change management*, *capacity management*, *security patching*, *evolutive enhancements*.
- **Artefactos**: *Service Level Agreements (SLA)*, *Runbooks operativos*, *Change Requests*, *Post-Implementation Reviews*.
- **Hito**: *End-of-Life / Sunset* (cuando procede).

## Procesos de apoyo (transversales)

| Proceso | Propósito | Estándares de referencia |
|---------|-----------|--------------------------|
| Gestión de configuración (SCM) | Identificar, controlar, auditar y reportar *baselines* y cambios | ISO/IEC 12207, IEEE 828 |
| Aseguramiento de la calidad (SQA) | Verificar que procesos y productos cumplen estándares | ISO/IEC 12207, IEEE 730 |
| Verificación y Validación (V&V) | Confirmar que el producto cumple especificación y necesidad real | ISO/IEC 12207, IEEE 1012 |
| Gestión de proyecto | Planificar, estimar, rastrear, reportar, gestionar riesgos | PMBOK, ISO 21500, CMMI PP |
| Gestión de requisitos | Trazabilidad, priorización, gestión de cambios | ISO/IEC 12207, IEEE 830 |
| Gestión de riesgos | Identificar, analizar, mitigar, monitorizar | ISO 31000, CMMI RSKM |

## Estándares y marcos de referencia

| Estándar / Marco | Alcance | Relación con SDLC |
|------------------|---------|-------------------|
| **ISO/IEC 12207:2017** | Procesos de ciclo de vida del software | Estándar internacional *de facto*; define 43 procesos en 8 grupos |
| **IEEE 1074** | Procesos de ciclo de vida | Detalla actividades, entradas/salidas, roles por fase |
| **SWEBOK v4.0** (KA "Software Engineering Process", "Software Engineering Management") | Cuerpo de conocimiento | Mapea áreas de conocimiento a procesos de ciclo de vida |
| **CMMI v2.0** (DEV, SVC) | Madurez de procesos | Niveles 1-5; áreas de proceso mapeadas a fases de SDLC |
| **ISO/IEC 15504 (SPICE)** | Evaluación de procesos | Marco de evaluación compatible con 12207 |
| **IEEE 1012** | V&V | Planes y actividades de verificación/validación por fase |
| **ISO 26262 / IEC 61508 / IEC 62304** | Seguridad funcional | Exigen modelos en V con evidencia por fase |

## Trade-offs y criterios de elección

| Criterio | Favorece predictivo (cascada/V) | Favorece adaptativo (ágil/iterativo) |
|----------|----------------------------------|--------------------------------------|
| Estabilidad de requisitos | Alta (congelados) | Baja (cambiantes/inciertos) |
| Criticidad / regulación | Alta (certificación) | Media/Baja (feedback rápido) |
| Tamaño del equipo | Grande, distribuido | Pequeño/mediano, co-localizado |
| Cultura organizativa | Jerárquica, contractual | Colaborativa, empoderada |
| Necesidad de documentación | Exhaustiva (contractual) | *Just enough* (valor) |
| Ventana de entrega | Larga (años) | Corta (meses, entrega continua) |

**La realidad es híbrida**: la mayoría de organizaciones combinan planificación predictiva a nivel de *portfolio/release* con desarrollo iterativo a nivel de *equipo/sprint*.

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **SDLC = cascada** | SDLC es el concepto general; cascada es *un* modelo de SDLC. Ágil también tiene SDLC (comprimido e iterativo). |
| **Proceso = burocracia** | Proceso bien diseñado *reduce* fricción (plantillas, gates automatizados, *Definition of Done*). Proceso mal diseñado añade residuo. |
| **Iterativo = sin plan** | Iterativo *requiere* planificación continua (*release planning*, *sprint planning*, *PI planning*). |
| **Ágil = sin documentación** | Ágil documenta *lo que aporta valor* (ADR, *Definition of Done*, *architecture decision log*, *living docs*). |
| **Modelo = receta rígida** | Los modelos son *marcos de referencia*; la adaptación al contexto es obligatoria (tailoring). |

## Visualización: comparación de modelos

```mermaid
flowchart LR
    subgraph Cascada
        C1[Requisitos] --> C2[Diseño] --> C3[Impl] --> C4[Pruebas] --> C5[Despliegue]
    end
    subgraph V
        V1[Reqs] --> V2[Arq] --> V3[Detalle] --> V4[Cod] --> V5[Unit] --> V6[Integ] --> V7[Sist] --> V8[Acep]
    end
    subgraph Espiral
        E1[Objetivos] --> E2[Riesgo] --> E3[Desarrollo] --> E4[Planif] --> E1
    end
    subgraph Ágil[Iterativo-Incremental]
        A1[Sprint 1] --> A2[Sprint 2] --> A3[Sprint N]
        A1 -->|Incremento| Done1[Incremento 1]
        A2 -->|Incremento| Done2[Incremento 2]
    end
```

## Ejemplo: elegir SDLC para un sistema de pagos bancarios

**Contexto**: Nueva plataforma de pagos core, alta criticidad (dinero real), regulación estricta (PCI-DSS, SOX), requisitos mayormente estables (estándares ISO 20022), equipo distribuido 50+ personas, ventana de entrega 18 meses.

**Análisis**:
- Requisitos estables + alta criticidad + regulación → favorece modelo en **V** con hitos formales.
- Equipo grande + distribuido → necesita *PI Planning* (SAFe) para sincronización.
- Entrega continua deseada para *time-to-market* de features no críticas → *DevOps/CD* dentro de cada sprint.

**Decisión híbrida**:
- **Nivel programa**: Modelo en V con *PIs* de 3 meses (hitos: *Architecture Baseline*, *Code Complete*, *System Test Complete*, *UAT*, *Go-Live*).
- **Nivel equipo**: Scrum 2 semanas + *Definition of Done* que incluye *unit/integration tests*, *static analysis*, *security scan*, *documentation update*.
- **Integración continua**: *System Demo* cada PI + *Inspect & Adapt*.
- **Evidencia para auditoría**: *Requirements Traceability Matrix*, *Test Evidence Pack*, *ADR log*, *Change Request Log*.

## Idea clave

El ciclo de vida no es una gabardina que hay que ponerse tal cual; es un **esqueleto adaptable**. La ingeniería de software consiste en elegir, combinar y *tailorizar* el modelo (o modelos) que mejor gestionen el riesgo y la incertidumbre del proyecto concreto, manteniendo trazabilidad, calidad y capacidad de cambio.

## Enlaces

- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ágil Scrum Kanban y cuándo aplican]] — contraste entre enfoques predictivos y ágiles
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Decisiones arquitectónicas y ADR]]
- [[Verificación y validación]]
- [[Gestión de riesgos]]
- [[Problema, necesidad y oportunidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Validación de requisitos]]
- [[Ciclo de desarrollo y modelos de proceso]] — profundiza en los modelos de proceso que concretan el ciclo de vida en fases.
- [[Gestión de cambios y releases]] — la fase de despliegue y mantenimiento se gobierna con este procedimiento.
