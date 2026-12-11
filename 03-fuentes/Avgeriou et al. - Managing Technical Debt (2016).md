---
tipo: source
ambitos:
  - fundamentos
  - calidad
  - gestion
  - arquitectura
estado: draft
---

# Avgeriou et al. - Managing Technical Debt (2016)

**Referencia completa**: Avgeriou, P., Kruchten, P., Ozkaya, I., & Seaman, C. (Eds.). (2016). *Managing Technical Debt: Reducing Friction in Software Development*. Dagstuhl Reports, 6(4), 1–52. Schloss Dagstuhl – Leibniz-Zentrum für Informatik. (Resultado del seminario **Dagstuhl Seminar 16162 "Managing Technical Debt"**, abril 2016.)

**Autores/Editores**:
- **Paris Avgeriou** (Universidad de Groningen, arquitectura de software, deuda técnica)
- **Philippe Kruchten** (UBC, arquitectura, RUP, 4+1 views, deuda técnica)
- **Ipek Ozkaya** (SEI/CMU, arquitectura, deuda técnica, sistemas socio-técnicos)
- **Carolyn Seaman** (UMBC, medición de deuda técnica, evidencia empírica)

**Año**: 2016 (publicado 2017).

**Alcance**: **Referencia canónica** que consolida el estado del arte sobre deuda técnica tras 20+ años desde Cunningham. Define **taxonomía, procesos de gestión, métricas, gobernanza y agenda de investigación**. Es el documento base para quien quiera tratar la deuda técnica con rigor ingenieril.

## Contenido principal

### 1. Definición consensuada

> *"Technical debt is a collection of design or implementation constructs that are expedient in the short term, but set up a technical context that can make future changes more costly or impossible. Technical debt presents an actual or contingent liability whose impact is limited to internal system qualities, primarily maintainability and evolvability."*

> *"La deuda técnica es un conjunto de construcciones de diseño o implementación que son convenientes a corto plazo, pero establecen un contexto técnico que puede hacer que futuros cambios sean más costosos o imposibles. La deuda técnica presenta una responsabilidad real o contingente cuyo impacto se limita a cualidades internas del sistema, principalmente mantenibilidad y evolvibilidad."*

**Claves**:
- **Expediente a corto plazo** (trade-off consciente o no).
- **Impacto en cualidades internas** (mantenibilidad, evolvibilidad), no necesariamente funcionales.
- **Responsabilidad real o contingente** (puede no manifestarse hasta que se toca el área).

### 2. Taxonomía canónica (13 tipos, agrupados en 3 dimensiones)

| Dimensión | Tipos | Descripción breve |
|-----------|-------|-------------------|
| **Artefacto** (qué) | **Código** | Code smells, violaciones de estándares, complejidad, duplicación |
| | **Diseño** | Violaciones de principios (SOLID, GRASP), patrones mal aplicados |
| | **Arquitectura** | Violaciones de estilos, límites de contexto, acoplamiento entre módulos/servicios |
| | **Pruebas** | Cobertura baja, tests frágiles, ausencia de niveles (integración, contrato, E2E) |
| | **Documentación** | Ausente, desactualizada, inconsistente, ADR faltantes |
| | **Infraestructura / Entorno** | Herramientas legacy, CI/CD frágil, dependencias obsoletas, sin IaC |
| | **Datos / Base de datos** | Esquema sin normalizar, migraciones pendientes, deuda de modelo de datos |
| | **Requisitos / Especificación** | Requisitos ambiguos, contradictorios, scope creep no gestionado |
| **Origen** (por qué) | **Deliberada** | Decisión consciente: "entregamos ahora, arreglamos después" |
| | **Inadvertida** | Por desconocimiento, error, falta de competencia, descubrimiento posterior |
| **Naturaleza** (cómo se manifiesta) | **Visible** | Detectable por herramientas (linters, analizadores estáticos, tests) |
| | **Invisible / Latente** | Requiere conocimiento experto, análisis arquitectónico, revisión manual |

> **Nota**: La taxonomía original del reporte Dagstuhl identifica **13 tipos**. La tabla arriba agrupa los 9 de "Artefacto" + 2 de "Origen" + 2 de "Naturaleza" = 13 categorías analíticas.

### 3. Proceso de gestión de deuda técnica (TD Management Process)

Ciclo continuo de 5 actividades:

```mermaid
flowchart LR
    A[Identificar] --> B[Medir / Cuantificar]
    B --> C[Priorizar]
    C --> D[Remediar / Pagar]
    D --> E[Prevenir / Monitorizar]
    E --> A
```

| Actividad | Qué hacer | Técnicas / Herramientas |
|-----------|-----------|-------------------------|
| **1. Identificar** | Descubrir ítems de deuda en código, arquitectura, docs, infra, proceso | Análisis estático (SonarQube, CodeClimate), revisiones de arquitectura (ArchUnit, NetArchTest), retrospectivas, *tech debt retrospectives*, auditorías, feedback de desarrolladores |
| **2. Medir / Cuantificar** | Estimar principal (esfuerzo de pago) e interés (coste futuro de no pagar) | **TDR** (Technical Debt Ratio), **DORA metrics** (lead time, CFR, MTTR), **WSJF**, *Cost of Delay*, encuestas a desarrolladores (*developer experience*), *code churn*, *hotspots* (Adam Tornhill) |
| **3. Priorizar** | Decidir qué pagar, cuándo, y qué aceptar/monitorizar | Matriz **Impacto × Esfuerzo**, **WSJF**, *Risk-based* (probabilidad × impacto), alineación con *business goals* (OKRs), *Technical Debt Register* con *owner* y *due date* |
| **4. Remediar / Pagar** | Ejecutar refactoring, re-architecture, rewrite, actualización, doc, tests | **Boy Scout Rule** (continuo), *Sprints de deuda* (periódicos), *Strangler Fig* (arquitectura), *Expand-Contract* (migración BD), *Feature toggles* para migración segura, *Testcontainers* para tests de integración |
| **5. Prevenir / Monitorizar** | Evitar nueva deuda imprudente; vigilar evolución de deuda existente | **Definition of Done** + **Quality Gates** en CI, **ADR** obligatorios, *Architecture Fitness Functions* (ArchUnit, NetArchTest), *Tech Radar*, *Code Ownership* + *Bus factor* tracking, % capacidad dedicado (15–25%) |

### 4. Métricas y indicadores recomendados

| Categoría | Métricas | Propósito |
|-----------|----------|-----------|
| **Basadas en código (estáticas)** | TDR (SonarQube), complejidad ciclomática, duplicación, *code smells* density, *cognitive complexity* | Proxy de deuda de código/diseño; trackeable en CI |
| **Basadas en arquitectura** | # violaciones de reglas (ciclos, capas, dependencias prohibidas), *instability* (Ca/Ce), *abstractness*, distancia de la *main sequence* | Deuda arquitectónica; requiere reglas explícitas (ArchUnit) |
| **Basadas en pruebas** | Cobertura (línea, rama, mutación), *test execution time*, *flakiness rate*, # tests por nivel (pirámide) | Deuda de pruebas; indicador de confianza en cambios |
| **Basadas en flujo (DORA / Accelerate)** | *Lead time for changes*, *Deployment frequency*, *Change failure rate*, *MTTR* | Impacto real de la deuda en *delivery performance* |
| **Basadas en personas** | *Developer Experience* (encuestas), *onboarding time*, *bus factor*, *knowledge distribution* (Truck Factor), *cognitive load* | Deuda de conocimiento/proceso; a menudo la más costosa |
| **Basadas en dependencias** | % dependencias con CVE crítico/alto, *dependency freshness* (versión actual vs. usada), *license risk* | Deuda de infra/seguridad; automatizable (Dependabot, Renovate, Snyk) |

### 5. Gobernanza y cultura

| Práctica | Descripción |
|----------|-------------|
| **Technical Debt Register** | Backlog visible, priorizado, con *owner*, *estimación*, *fecha objetivo*, *estado*. Integrado en Jira/GitHub Projects/Azure Boards. |
| **Quality Gates en CI** | *Pull request* no se mergea si: TDR > umbral, cobertura < umbral, 0 vulnerabilidades críticas, 0 violaciones arquitectura, *lint* pasa. |
| **Definition of Done (DoD) extendida** | Incluye: tests unit/integración, docs actualizadas, ADR si decisión arquitectónica, *security scan*, *performance budget*, *accessibility check*. |
| **% Capacidad dedicada** | Regla organizativa: 15–25% de capacidad de sprint a *debt reduction + improvement* (no solo features). |
| **Architecture Decision Records (ADR)** | Decisiones irreversibles documentadas con contexto, decisión, consecuencias, alternativas. Evita deuda de diseño inadvertida. |
| **Tech Radar organizativo** | *Adopt / Trial / Assess / Hold* para tecnologías, patrones, herramientas. Previene deuda por obsolescencia. |
| **Technical Debt Retrospectives** | Retrospectivas enenfocadas *solo* en deuda (trimestrales): ¿Qué deuda apareció? ¿Qué pagamos? ¿Qué duele más? ¿Qué prevenimos? |

### 6. Agenda de investigación (extracto relevante para practicantes)

- **Cuantificación precisa**: Modelos que vayan más allá de TDR (incorporar arquitectura, tests, conocimiento).
- **Priorización basada en valor**: Vincular deuda a *business outcomes* (revenue at risk, cost of delay).
- **Deuda en sistemas socio-técnicos**: Cómo la organización, equipos, comunicación, incentivos generan/pagan deuda.
- **Herramientas de apoyo integradas**: IDE plugins que muestren deuda en contexto, *what-if* analysis para refactoring.
- **Educación y competencia**: Cómo formar desarrolladores para *no generar* deuda inadvertida (patrones, principios, testing, arquitectura).

## Principios clave para la práctica

| Principio | Aplicación concreta |
|-----------|---------------------|
| **Deuda no gestionada = deuda tóxica** | Si no está en backlog visible con owner y fecha, se pudre. |
| **No toda deuda se paga** | Deuda de bajo impacto + alto coste de pago → *aceptar y monitorizar* (registro + revisión trimestral). |
| **Pago incremental > Big Bang** | *Strangler Fig*, *Boy Scout Rule*, sprints dedicados pequeños > *rewrite total* (riesgo altísimo). |
| **Métricas de proxy + juicio experto** | TDR, DORA, cobertura son *señales*; la decisión final requiere *contexto* (arquitecto, tech lead, PO). |
| **Prevención > Curación** | DoD + Quality Gates + ADR + %capacidad dedicado evitan la mayor parte de deuda *imprudente*. |
| **Deuda es responsabilidad compartida** | Negocio fija plazos/scope → genera presión. Producto prioriza. Equipo implementa. Gestión habilita capacidad. Todos pagan. |

## Relación con otros marcos y estándares

| Marco / Estándar | Relación |
|------------------|----------|
| **SWEBOK v4.0** (KA Maintenance, Quality) | Deuda técnica como tema central de *software maintenance* y *quality management* |
| **ISO/IEC 25010** | Deuda degrada *Mantenibilidad* (modularidad, reutilizabilidad, analiticidad, modificabilidad, testabilidad) |
| **ISO/IEC 12207** | Proceso de *Mantenimiento* (correctivo, adaptativo, perfectivo, preventivo) = pago de deuda |
| **CMMI v2.0** (DEV) | *Technical Debt* mapea a *Technical Solution (TS)*, *Verification (VER)*, *Validation (VAL)*, *Process Quality Assurance (PPQA)* |
| **DORA / Accelerate** | Deuda técnica es *predictor* de *Low/High performance* en *Software Delivery Performance* |
| **SAFe** | *Enabler* stories, *Architectural Runway*, *Investment Horizons*, *PI Objectives* incluyen deuda |
| **DevOps / Platform Engineering** | *Internal Developer Platform* reduce deuda de infra/proceso; *Golden Paths* previenen deuda inadvertida |

## Uso en la práctica (Checklist para equipos)

- [ ] **Registro de deuda** creado y visible (Jira/GitHub/Azure Boards con etiqueta `tech-debt`).
- [ ] **Quality Gates** en CI: TDR, cobertura, vulnerabilidades, arquitectura, lint.
- [ ] **DoD** incluye tests, docs, ADR, security scan.
- [ ] **% capacidad** dedicado a deuda acordado con PO/Stakeholders (mínimo 15%).
- [ ] **ADR** obligatorio para decisiones: límites de contexto, tecnología, patrón, API pública.
- [ ] **Métricas DORA** trackeadas y revisadas en *Sprint Review* / *PI Review*.
- [ ] **Retrospectiva de deuda** trimestral con acción concreta (máx 3 items prioritarios).
- [ ] **Tech Radar** actualizado semestralmente.
- [ ] **Bus factor** conocido por módulo crítico; *pairing/mobbing* en áreas de riesgo.

## Enlaces

- [[Deuda técnica]]
- [[Cunningham - The WyCash Portfolio Management System (1992)]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[Refactoring]]
- [[Arquitectura evolutiva y fitness functions]]
- [[Definition of Done y Quality Gates]]
- [[Métricas de calidad de código]]
- [[Gestión de riesgos en proyectos de software]]