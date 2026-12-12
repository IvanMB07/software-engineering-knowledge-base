---
tipo: source
ambitos:
  - fundamentos
  - metodologias
  - gestion
estado: deprecated
---

# CMMI v2.0 - Marco de madurez

> **Estado histórico:** CMMI V2.0 fue sustituido por CMMI V3.0, publicado el 6 de abril de 2023. Para información vigente, consulta [[CMMI v3.0 - Marco de madurez]].

**Referencia completa**: CMMI® V2.0 *Capability Maturity Model Integration* (DEV, SVC, SPP)

**Organismo**: CMMI Institute (anteriormente SEI, Carnegie Mellon University)

**Versión**: 2.0 (2018, actualizaciones 2020, 2022)

**Alcance**: Marco de mejora de capacidades que define **áreas de práctica** organizadas en **capacidades** (niveles 0-3) y **niveles de madurez** (1-5), aplicable a desarrollo (DEV), servicios (SVC) y proveedores (SPP).

## Estructura: Capacidades y Niveles de Madurez

### Niveles de capacidad (por área de práctica) — 0 a 3

| Nivel | Nombre | Significado |
|-------|--------|-------------|
| 0 | Incompleta | Práctica no realizada o parcialmente realizada |
| 1 | Inicial | Práctica realizada, pero caótica, dependiente de héroes |
| 2 | Gestionada | Práctica planificada, ejecutada, monitorizada, controlada |
| 3 | Definida | Práctica estandarizada, adaptada a la organización, con *tailoring* |

### Niveles de madurez (organizacional) — 1 a 5

| Nivel | Nombre | Foco | Áreas de práctica clave (DEV) |
|-------|--------|------|-------------------------------|
| 1 | Inicial | Héroes, reactivo | — |
| 2 | Gestionada | Proyectos controlados | **Planificación y estimación (PP/EP)**, **Monitoreo y control (MC)**, **Gestión de requisitos (REQM)**, **Gestión de configuración (CM)**, **Aseguramiento de calidad (PPQA)**, **Gestión de proveedores (SAM)** |
| 3 | Definida | Procesos estandarizados | **Definición de proceso (OPD)**, **Entrenamiento (OT)**, **Gestión de conocimiento (KM)**, **Ingeniería de requisitos (RD)**, **Diseño técnico (TD)**, **Validación (VAL)**, **Verificación (VER)**, **Integración (PI)**, **Transición (TS)** |
| 4 | Cuantitativamente gestionada | Control estadístico | **Gestión cuantitativa (QPM)**, **Rendimiento del proceso (OPM)** |
| 5 | Optimizando | Mejora continua | **Mejora de desempeño (OPF)**, **Innovación y despliegue (ODP)** |

## Áreas de práctica transversales (relevantes para SDLC)

| Área | Propósito | Relación con ciclo de vida |
|------|-----------|----------------------------|
| **PP (Planificación de proyecto)** | Estimar, planificar, comprometer | *Sprint/Release Planning*, WBS, estimación |
| **MC (Monitoreo y control)** | Seguimiento, desviaciones, acciones correctivas | *Daily Scrum*, *Sprint Review*, *Burn-down*, *Gate reviews* |
| **REQM (Gestión de requisitos)** | Trazabilidad, cambios, línea base | *Product Backlog*, *SRS*, *Traceability Matrix* |
| **CM (Gestión de configuración)** | Identificación, control, *baselines*, auditorías | *Git branching*, *Definition of Done*, *Release tags* |
| **PPQA (Aseguramiento de calidad)** | Auditorías, cumplimiento, reporte a gestión | *Quality Gates*, *Definition of Done*, *Peer reviews* |
| **RD (Ingeniería de requisitos)** | Elicitación, análisis, validación, trazabilidad | *Backlog refinement*, *User Stories*, *Acceptance Criteria* |
| **TD (Diseño técnico)** | Arquitectura, diseño, *trade-offs*, ADR | *Architecture Decision Records*, *Design reviews* |
| **VAL (Validación)** | ¿Producto correcto? Pruebas de aceptación, *beta* | *UAT*, *Beta testing*, *Operational readiness* |
| **VER (Verificación)** | ¿Producto bien construido? Revisiones, pruebas | *Code review*, *Static analysis*, *Unit/Integration/System test* |
| **PI (Integración)** | Estrategia, ensamblaje, entrega | *CI/CD*, *Incremental integration*, *System Demo* |
| **VAL/VER** | V&V integrada | *Test pyramid*, *Shift-left testing* |

## Mapeo CMMI ↔ ISO/IEC 12207 ↔ SDLC

| CMMI Práctica | ISO 12207 Proceso | Fase SDLC típica |
|---------------|-------------------|------------------|
| PP, MC | Planificación, Evaluación y control | Inicio, Planificación continua |
| REQM | Gestión de requisitos | Requisitos |
| RD | Análisis de requisitos | Requisitos, Análisis |
| TD | Diseño | Diseño |
| VER | Verificación | Pruebas unitarias/integración/sistema |
| VAL | Validación | Pruebas de aceptación, UAT |
| PI | Integración | Integración, Construcción |
| TS (Transición) | Transición | Despliegue, Puesta en marcha |
| Mantenimiento (CMMI SVC) | Mantenimiento | Operación, Mantenimiento |

## Niveles de madurez y SDLC

| Nivel | Característica del SDLC | Evidencia típica |
|-------|-------------------------|------------------|
| 1 | Ad-hoc, sin proceso repetible | Sin *Definition of Done*, sin *baselines*, sin trazabilidad |
| 2 | Proyectos usan proceso definido, hay *gates*, métricas básicas | *Sprint Planning*, *Sprint Review*, *Burn-down*, *Definition of Done*, *Traceability Matrix* |
| 3 | Proceso organizacional estandarizado, *tailoring* por proyecto | *Organizational Process Assets*, *Standard SDP*, *ADR template*, *Quality Gate checklist* |
| 4 | Control estadístico de calidad y plazo | *Control charts* (cycle time, defect density), *predictability* > 85% |
| 5 | Mejora continua basada en datos, innovación | *Root cause analysis* sistemático, *experimentos* de proceso, *Kaizen* |

## Uso en la práctica

- **Auto-evaluación**: *CMMI Appraisal* (Clase A, B, C) para certificación oficial
- **Gap analysis**: Comparar prácticas actuales vs. modelo objetivo
- **Mejora incremental**: *Process Action Plan* → implementar → medir → estandarizar
- **Contratos**: Requisito frecuente en defensa, aeroespacial, automotriz, gobierno (EE. UU., OTAN, Brasil, India)
- **Herramientas**: Jira/Confluence + *CMMI plugins*, Polarion, Jama, Siemens Polarion, Intland codeBeamer

## Críticas y consideraciones

| Crítica | Respuesta / Mitigación |
|---------|------------------------|
| **Burocrático, pesado** | CMMI v2.0 simplificó (menos prácticas, más genéricas); *tailoring* obligatorio; compatible con ágil (CMMI + Agile = *Agile CMMI*) |
| **Certificación ≠ calidad real** | La certificación es un *lagging indicator*; lo que importa es la *capacidad real* (prácticas vividas) |
| **Coste alto** | *ROI* demostrado en organizaciones grandes/complejas; para pequeñas, *CMMI DEV Level 2* puede ser suficiente |
| **Rigidez aparente** | v2.0 introduce *Practice Clusters* y *View* ágil; *tailoring* guiado por *business objectives* |

## Enlaces

- [[Ciclo de vida y proceso de desarrollo]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[Metodologías ágiles vs predictivas]]