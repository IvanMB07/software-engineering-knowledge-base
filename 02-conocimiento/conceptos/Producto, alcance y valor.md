---
tipo: concept
ambitos:
  - requisitos
  - gestion
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
---


# Producto, alcance y valor

El **producto** es el sistema de software (o servicio, o incremento) que se entrega para satisfacer necesidades de *stakeholders*. El **alcance** (*scope*) define **qué está dentro y qué está fuera** del producto: límites funcionales, de calidad, técnicos, temporales y organizativos. El **valor** es el **beneficio neto percibido por los stakeholders** (ingresos, ahorro, riesgo reducido, satisfacción, cumplimiento) medido en resultados (*outcomes*), no en salidas (*outputs*).

La idea central es que **ingeniería de software sin foco en valor es desperdicio**. Definir el producto, acotar el alcance y medir el valor son actos de ingeniería previos y continuos a la construcción. El *Product Owner* (rol) y la *Product Management* (disciplina) son los dueños de esta tríada, pero **todo el equipo técnico debe entenderla** para tomar decisiones de *trade-off* correctas.

## Contexto

En la práctica, "producto", "alcance" y "valor" se confunden o tratan por separado:

| Concepto | Pregunta clave | Error frecuente |
|----------|----------------|-----------------|
| **Producto** | ¿Qué sistema/servicio entregamos? | Confundir *proyecto* (temporal) con *producto* (continuo, ciclo de vida largo) |
| **Alcance** | ¿Qué incluye y qué excluye esta entrega? | *Scope creep* no gestionado; límites difusos; "todo es prioridad alta" |
| **Valor** | ¿Qué beneficio neto genera para quién? | Medir *output* (features, story points) en vez de *outcome* (adopción, ingresos, NPS) |

## Explicación

### 1. Producto vs Proyecto — Mentalidad *Product over Project*

| Dimensión | **Proyecto** (Tradicional) | **Producto** (Moderno / DevOps / Agile at Scale) |
|-----------|---------------------------|--------------------------------------------------|
| **Horizonte** | Finito (inicio-fin) | Continuo (ciclo de vida: *conceive → retire*) |
| **Objetivo** | Entregar *scope* en tiempo/coste/calidad | Maximizar *value flow* sostenible |
| **Equipo** | Temporal, se disuelve al final | Estable, *long-lived*, *cross-functional* |
| **Presupuesto** | *Fixed* (proyecto) | *Recurring* (capacidad de equipo/valor) |
| **Métricas** | *Earned Value*, *Variance*, *On-time* | *DORA*, *Flow*, *Business Outcomes*, *NPS* |
| **Gobernanza** | *Steering Committee*, *Change Control Board* | *Product Board*, *Lean Portfolio Management* |

> **Implicación técnica**: Arquitectura evolutiva, *technical debt* gestionado, *CI/CD*, *observabilidad*, *feature flags*, *strangler fig* para migraciones — todo habilita sostenibilidad del producto.

### 2. Alcance — Definición, niveles y gestión

#### Niveles de alcance (PMBOK 7ª + SWEBOK + práctica ágil)

| Nivel | Qué define | Artefacto | Cambio |
|-------|------------|-----------|--------|
| **Visión / Product Goal** | *Por qué* existe el producto, *outcome* estratégico | *Product Vision Board*, *OKR*, *Impact Map* | Raro (pivote estratégico) |
| **Release / PI Scope** | Qué *features* + *enablers* en este *release* (3-6 meses) | *Release Plan*, *PI Objectives* (SAFe) | *PI Planning* (cada 8-12 semanas) |
| **Sprint Scope** | Qué *stories* en este sprint (1-4 semanas) | *Sprint Backlog*, *Sprint Goal* | *Daily Scrum* (no añadir *scope* tras *Sprint Planning*) |
| **Incremento / Done** | Qué *criterios* cumplen cada *story* (DoD) | *Definition of Done*, *Acceptance Criteria* | *Refinement* (mejora continua) |

#### Técnicas para acotar y comunicar alcance

| Técnica | Qué aporta | Cuándo |
|---------|------------|--------|
| **In/Out List (Lista dentro/fuera)** | Claridad binaria: esto sí, esto no | Inicio, *Release Planning*, *Change Request* |
| **User Story Map** | *Backbone* (actividades usuario) → *Steps* (historias) → *Releases* (cortes horizontales) | Descubrimiento, *Release Planning* |
| **Impact Map** | *Goal* → *Actors* → *Impacts* → *Deliverables* (historias) | Validación valor, priorización |
| **MoSCoW / WSJF** | Priorización explícita = alcance implícito | *Backlog Refinement*, *PI Planning* |
| **Feature Toggle / Flag** | Desplegar código sin exponer *scope* no validado | *Continuous Delivery*, *Canary*, *Dark Launch* |
| **Context Diagram / System Boundary** | Límites técnicos: actores, sistemas externos, interfaces | Arquitectura, *SRS* (IEEE 830) |

#### Gestión de cambios de alcance (Scope Change Control)

```mermaid
flowchart TD
    A[Nueva solicitud\ncambio alcance] --> B{¿Afecta\nSprint Goal?}
    B -->|Sí| C[No en este sprint\n→ Backlog]
    B -->|No| D[Análisis impacto\nTrazabilidad + WSJF]
    D --> E{¿Crítico /\nUrgente?}
    E -->|Sí| F[Expedite: PO decide\n+ equipo acepta]
    E -->|No| G[Priorizar en Backlog\nWSJF / MoSCoW]
    F --> H[Implementar\n+ Actualizar DoD/ACs]
    G --> I[Sprint Planning\nsiguiente]
    H --> J[Validación\nSprint Review]
    I --> J
    J --> K[Done / Feedback]
```

> **Regla**: *Scope freeze* durante sprint. Cambios = nuevo *backlog item* con priorización. Excepciones *expedite* solo por *Production Incident* o *Regulatory Deadline*.

### 3. Valor — Definición, medición y maximización

#### Value = Outcome − Cost (simplificado)

| Dimensión de valor | Métricas *Outcome* (resultado) | Métricas *Output* (salida) — **No usar solas** |
|--------------------|--------------------------------|-----------------------------------------------|
| **Financiero** | Ingresos incrementales, ahorro coste, *ROI*, *NPV* | # Features, *Story Points*, *Velocity* |
| **Cliente/Usuario** | *NPS*, *CSAT*, *Adoption Rate*, *Retention*, *Time-to-Value* | # Usuarios registrados, # Descargas |
| **Riesgo/Cumplimiento** | *Risk Exposure* reducido, *Audit Findings* cero, *Compliance Score* | # Controles implementados |
| **Operacional** | *MTTR* reducido, *Availability* ↑, *Change Failure Rate* ↓ | # Despliegues, # Servidores |
| **Estratégico/Aprendizaje** | *Validated Learning*, *Time-to-Market* hipótesis, *Innovation Rate* | # Experimentos, # Patentes |

#### Ciclo de valor (Value Loop) — Continuo

```mermaid
flowchart LR
    subgraph Descubrir[Descubrir Valor]
        D1[Problema /\nOportunidad] --> D2[Hipótesis\nValor]
        D2 --> D3[Experimento\nMVP / Prototipo]
    end
    
    subgraph Entregar[Entregar Valor]
        E1[Incremento\nDone] --> E2[Despliegue\nControlado]
        E2 --> E3[Medición\nOutcome]
    end
    
    subgraph Aprender[Aprender y Adaptar]
        A1[Feedback\nCuantitativo +\nCualitativo] --> A2[Decisión:\nPersevere / Pivot /\nStop]
        A2 --> A3[Backlog\nActualizado]
    end
    
    D3 --> E1
    E3 --> A1
    A3 --> D1
    
    style D3 fill:#e3f2fd,stroke:#1565c0
    style E2 fill:#e8f5e9,stroke:#2e7d32
    style A2 fill:#fff3e0,stroke:#ef6c00
```

#### Técnicas para maximizar valor

| Técnica | Qué hace | Aplicación |
|---------|----------|------------|
| **WSJF (Weighted Shortest Job First)** | Prioriza por *Cost of Delay* / *Duración* | *PI Planning*, *Backlog Refinement* |
| **Cost of Delay (CoD)** | Cuantifica coste de no tener feature *ahora* | Decisiones *release*, *portfolio* |
| **Kano Model** | Clasifica features: Básico, Lineal, Emocionante | *Product Discovery*, *Roadmap* |
| **OKRs (Objectives & Key Results)** | Alinea equipo a *outcomes* medibles | Trimestral, *Product Goal* |
| **Impact Mapping** | *Goal* → *Actors* → *Impacts* → *Deliverables* | *Discovery*, *Release Planning* |
| **Lean Startup / MVP** | *Build-Measure-Learn* loop | Nuevos productos, features inciertas |
| **Value Stream Mapping** | Visualiza *lead time*, *wait time*, *handoffs* | *Flow Optimization*, *DevOps Transformation* |

### 4. Triángulo Producto-Alcance-Valor — Trade-offs explícitos

| Decisión | Impacto en Producto | Impacto en Alcance | Impacto en Valor |
|----------|---------------------|-------------------|------------------|
| **Recortar alcance (descoping)** | Menos features, mismo producto | Alcance ↓ (excluir *Could/Won't*) | Valor ↑ si foco en *Must/Should* de alto WSJF |
| **Extender plazo (sin recortar)** | Mismo producto, más tarde | Alcance = (pero *delay cost*) | Valor ↓ por *Cost of Delay* |
| **Añadir deuda técnica (cortar calidad)** | Producto frágil, deuda ↑ | Alcance = (aparente) | Valor ↓↓ a medio plazo (interés deuda) |
| **Invertir en *Architectural Runway*** | Producto más sostenible | Alcance *enablers* ↑ (features ↓ temporal) | Valor ↑↑ largo plazo (velocidad sostenida) |
| **Pivote de producto** | Producto distinto | Alcance redefinido total | Valor ↑ si hipótesis validada; ↓ si no |

> **Principio**: **Valor > Alcance > Esfuerzo**. Nunca maximizar *output* (story points) a costa de *outcome*.

### 5. Roles y responsabilidades (RACI simplificado)

| Actividad | Product Owner / Product Manager | Equipo Dev (Tech Lead, Devs, QA) | Stakeholders / Sponsor | Scrum Master / Agile Coach |
|-----------|--------------------------------|----------------------------------|------------------------|----------------------------|
| **Visión / Product Goal** | **R/A** | C | I | C |
| **Release Scope / PI Objectives** | **R/A** | C (factibilidad) | I | F (facilita PI Planning) |
| **Sprint Scope / Sprint Goal** | **R** (propone) | **A** (compromete) | I | F (facilita Sprint Planning) |
| **Priorización (WSJF/MoSCoW)** | **R/A** | C (estimación, riesgo técnico) | I | F |
| **Definición de Valor (OKR, KPIs)** | **R/A** | C (métricas técnicas) | **A** (negocio) | I |
| **Validación de Valor (Sprint Review, UAT)** | **R** (organiza) | **R** (demuestra) | **A** (acepta) | F |
| **Gestión Cambios Alcance** | **R/A** (decide) | C (impacto técnico) | I | F (proceso) |

### 6. Métricas clave de salud Producto-Alcance-Valor

| Métrica | Qué mide | Frecuencia | Objetivo saludable |
|---------|----------|------------|---------------------|
| **Value Delivery Ratio** | *Business Value Delivered* / *Capacity Invested* | Por Release / PI | Tendencia ↑ |
| **Scope Volatility** | % *scope* cambiado tras *baseline* (Release/PI) | Por Release | < 15% (estable), < 30% (exploratorio) |
| **Cost of Delay Accuracy** | *CoD* estimado vs real (retrospectiva) | Por feature mayor | Error < 30% |
| **Adoption Rate** | % usuarios objetivo usando feature nueva | Post-release (30/60/90 días) | > 60% a 90 días |
| **NPS / CSAT** | Satisfacción neta / puntuación | Trimestral / Post-release | NPS > 30, CSAT > 4/5 |
| **Technical Debt Ratio** | *Remediation Cost* / *Development Cost* | Continuo (SonarQube/CI) | < 5% |
| **Flow Efficiency** | *Value-adding Time* / *Total Lead Time* | Semanal / Sprint | > 40% |
| **Release Predictability** | % *PI Objectives* / *Sprint Goals* cumplidos | Por PI / Sprint | > 85% |

## Ejemplo: Plataforma de facturación SaaS (B2B)

**Visión (Product Goal)**: "Convertirnos en la plataforma de facturación #1 para PYMEs en España para 2027, generando €10M ARR."

**Release 1.0 Scope (PI 1-2, 6 meses)**:
- **Must Have (WSJF alto)**: Facturación legal (FacturaE), Portal cliente, Conciliación bancaria (PSD2), Exportación asesoría
- **Should Have**: Plantillas sectoriales, Recordatorios pago, Multi-moneda básico
- **Could Have**: Branding personalizable, API webhooks, Marketplace plantillas
- **Won't Have (este release)**: Factoring, Financiación, IA predicción cobro, Multi-idioma

**Valor esperado (Outcomes)**:
- 500 PYMEs activas a 6 meses post-lanzamiento
- €500K ARR a 12 meses
- NPS > 40
- *Time-to-first-invoice* < 5 min (vs 30 min competencia)

**Métricas de validación continua**:
- *Sprint Review*: Demo a 5 PYMEs beta → feedback → backlog
- *Release Candidate*: UAT con 20 PYMEs → *Adoption Rate* > 70% features *Must*
- *Launch + 30 días*: *Activation Rate* > 60%, *Support Tickets* < 5% usuarios
- *Quarterly*: *NPS Survey*, *ARR Tracking*, *Churn Analysis* → *Roadmap* ajustado

## Límites y confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Producto = Proyecto** | Proyecto = temporal, presupuesto fijo, *output*. Producto = continuo, *value stream*, *outcome*. Un producto vive muchos proyectos. |
| **Alcance = Lista de features** | Alcance = límites (qué SÍ y qué NO). *In/Out list* + *MoSCoW* + *Story Map* > lista plana. |
| **Valor = Story Points / Velocity** | *Velocity* = *throughput* (capacidad). Valor = *outcome* de negocio. Alta *velocity* en features sin adopción = **desperdicio**. |
| **PO decide todo el alcance** | PO *propone* y *prioriza*; Equipo *compromete* (factibilidad técnica). *Sprint Goal* = acuerdo bilateral. |
| **Valor se mide al final** | Valor se **hipotetiza**, **valida** (MVP), **mide** (métricas), **aprende** y **adapta** continuamente. |
| **Deuda técnica no afecta valor** | Deuda técnica ↑ → *Lead time* ↑ → *Time-to-value* ↑ → **Valor neto ↓**. Deuda es *coste de oportunidad* futuro. |

## Visualización: Mapa Producto-Alcance-Valor

```mermaid
flowchart TD
    subgraph Estrategia[Estrategia de Producto]
        V[Visión / Product Goal\nOKR Estratégico]
        VM[Value Metrics\nNPS, ARR, Adoption, Risk Reduction]
    end
    
    subgraph Alcance[Gestión de Alcance]
        RM[Release Scope\nPI Objectives / Release Plan]
        SM[Sprint Scope\nSprint Goal / Sprint Backlog]
        IL[In/Out List\nMoSCoW / WSJF]
        FT[Feature Flags\nDespliegue controlado]
    end
    
    subgraph Valor[Maximización de Valor]
        WSJF[WSJF / Cost of Delay\nPriorización económica]
        IMP[Impact Mapping\nGoal → Actor → Impact → Deliverable]
        MVP[MVP / Experimentos\nBuild-Measure-Learn]
        VSM[Value Stream Mapping\nFlow Efficiency / Lead Time]
    end
    
    subgraph Entrega[Entrega Continua]
        CD[Continuous Delivery\nCI/CD + Quality Gates]
        OB[Observabilidad\nDORA / Business Metrics]
        FB[Feedback Loops\nSprint Review / UAT / Canary / A/B]
    end
    
    V --> RM
    VM --> WSJF
    RM --> SM
    IL --> RM
    FT --> CD
    WSJF --> IMP
    IMP --> MVP
    MVP --> VSM
    CD --> OB
    OB --> FB
    FB --> V
    FB --> RM
    
    style V fill:#e3f2fd,stroke:#1565c0
    style VM fill:#e3f2fd,stroke:#1565c0
    style WSJF fill:#fff3e0,stroke:#ef6c00
    style CD fill:#e8f5e9,stroke:#2e7d32
    style FB fill:#e8f5e9,stroke:#2e7d32
```

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Gestión y Procesos]]
- [[Problema, necesidad y oportunidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Priorización y trazabilidad]]
- [[Historias de usuario y casos de uso]]
- [[Validación de requisitos]]
- [[Software e Ingeniería del Software]]
- [[Evolución y mantenimiento del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Definition of Done y Quality Gates]]
- [[Definition of Ready]]
- [[Arquitectura evolutiva y fitness functions]]
- [[Gestión de riesgos en proyectos de software]]
- [[Estimación, planificación y priorización]]