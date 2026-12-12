---
tipo: source
ambitos:
  - gestion
  - requisitos
  - metodologias
estado: draft
aliases:
  - "PMBOK - GuÃ­a de los fundamentos para la direcciÃ³n de proyectos"
  - "PMBOK - Guía de los fundamentos para la direcciÃ³n de proyectos"
---

# PMBOK - Guía de los fundamentos para la dirección de proyectos

**Referencia completa**: Project Management Institute (PMI). (2021). *A Guide to the Project Management Body of Knowledge (PMBOK® Guide)* – **7ª edición**. Newtown Square, PA: PMI. (Ediciones previas: 6ª ed. 2017, 5ª ed. 2013, 4ª ed. 2008, 3ª ed. 2004).

**Organismo**: Project Management Institute (PMI)

**Versión**: 7ª edición (2021) — cambio paradigmático: de *procesos* a *principios* + *dominios de desempeño* + *adaptación* (*tailoring*).

**Alcance**: Estándar global *de facto* para dirección de proyectos. La 7ª ed. define **12 principios**, **8 dominios de desempeño** y énfasis en *value delivery*, *stakeholder engagement*, *adaptabilidad* y *sostenibilidad*. Base para certificación PMP®, CAPM®, PMI-ACP®.

## Contenido principal (7ª edición)

### 1. 12 Principios de dirección de proyectos

| # | Principio | Aplicación a proyectos de software |
|---|-----------|-----------------------------------|
| 1 | **Liderazgo** (Stewardship) | *Servant leadership* / *Scrum Master* / *Tech Lead* como facilitadores |
| 2 | **Equipo** (Team) | Equipos autoorganizados, *cross-functional*, *T-shaped*, seguridad psicológica |
| 3 | **Stakeholders** | *Stakeholder mapping*, *engagement assessment matrix*, comunicación adaptada |
| 4 | **Valor** (Value) | *Outcomes over outputs*; *Product Goal*, *Sprint Goal*, *OKRs*, *WSJF* |
| 5 | **Pensamiento sistémico** (Systems Thinking) | Arquitectura, dependencias, deuda técnica, *value stream mapping* |
| 6 | **Liderazgo adaptativo** (Adaptive Leadership) | *Situational leadership*, cambio de estilo según madurez equipo/contexto |
| 7 | **Calidad** (Quality) | *Built-in quality*, *Definition of Done*, *shift-left testing*, *technical excellence* |
| 8 | **Complejidad** (Complexity) | *Cynefin framework*, *safe-to-fail experiments*, *spikes*, *architectural runway* |
| 9 | **Riesgo** (Risk) | *Risk-adjusted backlog*, *ROAM board*, *pre-mortem*, *risk burn-down* |
| 10 | **Adaptabilidad y resiliencia** (Adaptability & Resilience) | *Inspect & Adapt*, *retrospectivas*, *pivot*, *strangler fig*, *chaos engineering* |
| 11 | **Cambio** (Change) | *Change management* (ADKAR), *backlog refinement*, *scope negotiation* |
| 12 | **Pensamiento holístico** (Holistic Thinking) | *Value stream*, *DevOps*, *platform engineering*, *business-IT alignment* |

### 2. 8 Dominios de desempeño (Performance Domains)

| Dominio | Qué cubre | Artefactos/Prácticas clave en software |
|---------|-----------|----------------------------------------|
| **1. Stakeholders** | Identificar, analizar, involucrar, comunicar | *Stakeholder register*, *RACI*, *Sprint Review*, *Demo*, *Roadmap sharing* |
| **2. Equipo** | Formar, desarrollar, gestionar, liderar | *Team charter*, *Working Agreements*, *Tuckman*, *Skills matrix*, *Pair/Mob programming* |
| **3. Enfoque de desarrollo** (Development Approach) | **Predictivo, Adaptativo (Ágil), Híbrido** | **Scrum, Kanban, SAFe, LeSS, Scrumban**; *tailoring* por contexto |
| **4. Planificación** | Alcance, cronograma, coste, recursos, calidad | *Release Planning*, *PI Planning*, *Sprint Planning*, *Story Mapping*, *WSJF* |
| **5. Trabajo del proyecto** (Project Work) | Ejecución, seguimiento, control, cierre | *Daily Scrum*, *Sprint Review*, *Retrospective*, *Burn-down*, *CFD*, *DORA metrics* |
| **6. Entrega** (Delivery) | Valor, calidad, validación, transición | *Definition of Done*, *Continuous Delivery*, *Canary/Blue-Green*, *Feature Flags* |
| **7. Medición** (Measurement) | KPIs, métricas, reporting, toma de decisiones | *DORA 4 keys*, *Flow metrics*, *Business metrics*, *Health metrics*, *OKR tracking* |
| **8. Incertidumbre** (Uncertainty) | Riesgo, ambigüedad, complejidad, volatilidad | *Risk storming*, *Spike stories*, *Assumption mapping*, *Cost of Delay* |

> **Nota**: La 6ª ed. usaba **49 procesos en 5 grupos** (Iniciación, Planificación, Ejecución, M&C, Cierre) y **10 áreas de conocimiento**. La 7ª ed. los integra en los dominios arriba. Ambos modelos coexisten en práctica.

### 3. Gestión de alcance y requisitos (PMBOK 6ª/7ª — mapeo a ingeniería de requisitos)

| Área PMBOK 6ª | Práctica 7ª / Ágil | Técnicas de ingeniería de requisitos |
|---------------|-------------------|--------------------------------------|
| **Planificar la gestión del alcance** | *Product Vision*, *Roadmap*, *Product Backlog* | *Impact Mapping*, *Story Mapping*, *Product Goal* |
| **Recopilar requisitos** | *Discovery*, *Refinement*, *Three Amigos* | Entrevistas, *Event Storming*, *Job Stories*, *User Stories*, *Use Cases* |
| **Definir el alcance** | *Sprint Goal*, *Release Scope*, *Definition of Ready* | *INVEST*, *Splitting*, *Acceptance Criteria*, *MoSCoW* |
| **Crear la EAP (WBS)** | *Product Backlog* jerárquico (Initiative → Epic → Story) | *User Story Map*, *Feature Breakdown*, *Component breakdown* |
| **Validar el alcance** | *Sprint Review*, *UAT*, *Demo*, *Acceptance* | *Acceptance Tests*, *BDD Scenarios*, *Exploratory Testing* |
| **Controlar el alcance** | *Backlog Refinement*, *Change Control* (ligero) | *WSJF reprioritization*, *Scope negotiation*, *Technical Debt tracking* |

### 4. Gestión de stakeholders y valor (clave para requisitos)

**Matriz de compromiso de stakeholders (Engagement Assessment Matrix)**

| Stakeholder | Actual (C) | Deseado (D) | Acción |
|-------------|------------|-------------|--------|
| Sponsor | Resistant | Leading | 1:1 mensual, *roadmap review*, *budget visibility* |
| Usuario clave | Neutral | Supportive | *Sprint Review*, *Beta access*, *Feedback loops* |
| Equipo Dev | Supportive | Leading | *Autonomy*, *Tech debt capacity*, *Learning time* |
| Compliance | Unaware | Supportive | *Early involvement*, *ADR review*, *Audit trail* |

**Value Delivery System** (Sistema de entrega de valor):
- **Business Strategy** → **Portfolio** → **Program/Product** → **Team/ Sprint** → **Increment** → **Outcome**
- Métricas: *Time-to-value*, *Customer satisfaction*, *Revenue per feature*, *Adoption rate*, *NPS*

### 5. Enfoques de desarrollo (Development Approach) — Predictivo vs Adaptativo

| Dimensión | Predictivo (Waterfall/V) | Adaptativo (Ágil/Scrum/Kanban) | Híbrido (Común en empresa) |
|-----------|--------------------------|--------------------------------|----------------------------|
| **Alcance** | Fijo, *baseline* temprano | Variable, *emergente* | Fijo en *release*, variable en *sprint* |
| **Planificación** | *Upfront* detallada | *Just-in-time*, *rolling wave* | *Release plan* alto nivel + *Sprint plan* detalle |
| **Cambios** | *Change Control Board* formal | *Backlog refinement* continuo | *Change advisory* ligero + *PO authority* |
| **Entrega** | *Big bang* al final | *Incremental* cada sprint | *Release train* (PI) + *Continuous Delivery* |
| **Riesgo** | Análisis *upfront*, mitigación planificada | *Inspect & Adapt* continuo | *Risk-adjusted backlog* + *ROAM* |
| **Métricas** | *Earned Value*, *Variance* | *Velocity*, *Cycle time*, *DORA* | *Hybrid dashboard* (EVM + Flow) |

### 6. Tailoring (Adaptación) — Principio central 7ª ed.

> *"El tailoring es la selección deliberada de procesos, prácticas, herramientas y técnicas adecuadas al contexto del proyecto."*

**Factores de tailoring para software**:
- Tamaño y distribución del equipo
- Criticidad y regulación (ISO 26262, IEC 62304, PCI-DSS)
- Incertidumbre de requisitos (estable vs volátil)
- Madurez técnica y organizativa
- Cultura y gobernanza corporativa
- Herramientas y plataforma (cloud, legacy, embedded)

### 7. Métricas recomendadas (PMBOK 7ª + DORA + Flow)

| Categoría | Métricas | Frecuencia |
|-----------|----------|------------|
| **Resultado (Outcome)** | *Business value delivered*, *Customer satisfaction (NPS/CSAT)*, *Revenue impact*, *Adoption rate* | Por release / trimestre |
| **Flujo (Flow)** | *Cycle time*, *Lead time*, *WIP*, *Throughput*, *Flow efficiency*, *Flow load* | Sprint / semanal |
| **Calidad (Quality)** | *Change failure rate*, *MTTR*, *Defect escape rate*, *Technical Debt Ratio*, *Code coverage* | Sprint / CI gate |
| **Equipo (Team)** | *Happiness index*, *Bus factor*, *Skill coverage*, *Retro action completion* | Sprint / mensual |
| **Riesgo/Incertidumbre** | *Risk exposure*, *Assumptions validated*, *Spikes completed*, *Cost of Delay* | Continuo / PI |

## Relación con ingeniería de requisitos y estándares

| Estándar / Marco | Relación con PMBOK |
|------------------|-------------------|
| **ISO/IEC 12207** | Procesos "Gestión de proyecto", "Gestión de requisitos", "Gestión de configuración" mapean a dominios PMBOK |
| **IEEE 1074** | Planes de proyecto (SDP), *Quality Gates*, *Gate Reviews* = prácticas PMBOK |
| **SWEBOK KA "Software Engineering Management"** | Áreas: *Initiation & Scope*, *Planning*, *Execution & Control*, *Review & Evaluation*, *Closure* |
| **CMMI v2.0** | *PP (Project Planning)*, *MC (Monitoring & Control)*, *SAM (Supplier Agreement)*, *RSKM (Risk Management)* |
| **SAFe** | *PI Planning*, *ART*, *Lean Portfolio Management* = escalado PMBOK a empresa |
| **Scrum** | *Product Owner* ≈ *Project Manager* (valor/alcance); *Scrum Master* ≈ *Servant Leader*; *Sprint* = iteración PMBOK |
| **ISO/IEC 25010** | Calidad del producto = métrica en dominio *Delivery* y *Measurement* |

## Uso en esta biblioteca

- Base para: *Producto, alcance y valor*, *Priorización y trazabilidad*, *Descubrimiento, análisis y especificación de requisitos*, *Estimación, planificación y priorización*, *Gestión de riesgos en proyectos de software*, *Metodologías ágiles vs predictivas*
- Vocabulario: *Value delivery*, *Stakeholder engagement*, *Tailoring*, *Development Approach*, *Performance Domains*, *WSJF*, *Cost of Delay*, *Definition of Ready/Done*, *Increment*, *Outcome vs Output*
- Métricas: *DORA 4 keys*, *Flow metrics*, *Business value metrics*, *Risk-adjusted backlog*

## Enlaces

- [[Producto, alcance y valor]]
- [[Priorización y trazabilidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Estimación, planificación y priorización]]
- [[Gestión de riesgos en proyectos de software]]
- [[Metodologías ágiles vs predictivas]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[IEEE 830 - Especificación de requisitos de software]]