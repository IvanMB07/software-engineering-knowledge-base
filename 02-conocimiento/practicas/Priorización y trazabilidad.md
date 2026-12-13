---
tipo: practice
ambitos:
  - requisitos
  - gestion
  - calidad
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
---


# Priorización y trazabilidad

La **priorización** es el proceso de ordenar requisitos, historias o elementos de *backlog* según su valor, riesgo, coste y dependencias para maximizar el valor entregado por unidad de tiempo. La **trazabilidad** es la capacidad de vincular cada requisito hacia atrás (origen: *stakeholder*, problema, norma) y hacia adelante (diseño, código, pruebas, despliegue) para garantizar cobertura, gestionar cambios y demostrar cumplimiento.

La idea central es que **no todos los requisitos son iguales**: priorizar sin trazabilidad conduce a *scope creep* y decisiones opacas; trazabilidad sin priorización genera burocracia sin foco en valor. Juntas permiten **gestión de alcance basada en evidencia** y **cambio controlado**.

## Objetivo

- Entregar **máximo valor** temprano y continuamente
- Garantizar **cobertura completa** (ningún requisito sin test, ningún test sin requisito)
- Habilitar **análisis de impacto** ante cambios (¿qué se rompe si cambio X?)
- Soportar **auditoría y cumplimiento** (ISO, CMMI, regulación sectorial)

## Cuándo aplicarla

| Contexto | Priorización | Trazabilidad |
|----------|--------------|--------------|
| **Proyecto nuevo** | Desde *Product Backlog* inicial (WSJF, MoSCoW, Kano) | Desde *SRS* / *User Story Map* (hacia adelante y atrás) |
| **Sprint/Iteración** | *Sprint Planning* (capacidad + prioridad + dependencias) | acuerdos de preparación del backlog (si el equipo los utiliza), *Definition of Done* y trazabilidad historia→prueba |
| **Cambio de requisito** | Re-priorización *backlog* (WSJF actualizado) | Análisis de impacto via matriz trazabilidad |
| **Release / PI** | *Release Planning* / *PI Planning* (features + *enablers*) | *Traceability Matrix* completa para *Quality Gate* |
| **Auditoría / Certificación** | Evidencia de priorización por valor/riesgo | Matriz bidireccional requisito↔diseño↔código↔test |

## Cómo aplicarla

### 1. Priorización — Técnicas y marcos

#### WSJF (Weighted Shortest Job First) — Recomendado SAFe / Lean
```
WSJF = (Valor de usuario/negocio + Criticidad temporal + Reducción de riesgo / oportunidad habilitada) / Tamaño relativo
```
- **Valor de usuario/negocio**: ingresos, ahorro, satisfacción o valor estratégico.
- **Criticidad temporal**: cuánto se deteriora el valor si se retrasa.
- **Reducción de riesgo / oportunidad habilitada**: reduce incertidumbre o habilita trabajo futuro.
- Las puntuaciones son relativas y deben utilizar una escala acordada por el equipo.
- **Tamaño**: *Story Points* (Fibonacci: 1,2,3,5,8,13,21...)

> **Regla**: Mayor WSJF = mayor prioridad. Recalcular cada *PI Planning* o *Release Planning*.

#### MoSCoW — Simple, contractual
| Categoría | Significado | Compromiso |
|-----------|-------------|------------|
| **M**ust have | Imprescindible para *release* | 100% entrega |
| **S**hould have | Importante, *workaround* posible | Intentar 100% |
| **C**ould have | Deseable, bajo coste | Si hay capacidad |
| **W**on't have (this time) | Fuera de alcance actual | No en este *release* |

#### Kano Model — Valor percibido por cliente
| Tipo | Ejemplo | Prioridad |
|------|---------|-----------|
| **Básico (Must-be)** | Factura legalmente válida | Obligatorio (insatisfacción si falta) |
| **Lineal (Performance)** | Tiempo respuesta < 200ms | Cuanto más, mejor |
| **Emocionante (Delighter)** | Conciliación bancaria automática | Diferenciador, alta prioridad si factible |

#### Cost of Delay (CoD) — Cuantitativo
```
CoD = (Coste de no tener la feature por unidad de tiempo) × Tiempo de retraso
Prioridad = CoD / Duración estimada  (≈ WSJF)
```
Útil para decisiones de *portafolio* y *release train*.

### 2. Trazabilidad — Matriz y niveles

#### Tipos de trazabilidad (ISO/IEC/IEEE 29148 / CMMI / ISO/IEC/IEEE 12207)

| Dirección | Qué vincula | Propósito |
|-----------|-------------|-----------|
| **Hacia atrás (Backward)** | Requisito → Origen (*stakeholder*, problema, norma, *business case*) | Validar *por qué* existe; detectar *scope creep* |
| **Hacia adelante (Forward)** | Requisito → Diseño → Código → Pruebas → Despliegue | Verificar cobertura; análisis de impacto |
| **Bidireccional** | Ambos sentidos | Frecuentemente exigida o útil en sistemas críticos y regulados; el alcance concreto depende del contrato, la norma aplicable y el plan de aseguramiento. |

#### Niveles de granularidad de la matriz

| Nivel | Qué traza | Herramientas típicas |
|-------|-----------|---------------------|
| **Proyecto** | *Epics* ↔ *Features* ↔ *Stories* ↔ *Acceptance Criteria* | Jira/Azure DevOps *Issue Links*, *Portfolio* |
| **Sistema** | Requisito (SRS) ↔ Componente arquitectónico ↔ Interfaz (API) | *Architecture Decision Records*, *ArchUnit*, *OpenAPI* |
| **Detalle** | *Acceptance Criteria* ↔ Caso de prueba ↔ Código (método/clase) | *BDD* (Cucumber/Gherkin), *TestRail*, *JUnit* + *tags* |
| **Regulatorio** | Requisito norma ↔ Implementación ↔ Evidencia test ↔ Auditoría | *Polarion*, *Jama*, *DOORS*, *Git* + *labels* + *CI evidence* |

#### Estructura mínima de una entrada de trazabilidad

| Campo | Ejemplo |
|-------|---------|
| **Req ID** | REQ-FUNC-042 |
| **Título** | Cálculo prima renovación |
| **Origen** | Stakeholder: Actuario Jefe; Norma: Ley 20/2015 |
| **Tipo** | Funcional / No funcional (Rendimiento: <500ms) |
| **Prioridad** | WSJF=12.5 (Must have) |
| **Estado** | *Implemented* / *Tested* / *Done* |
| **Diseño** | ADR-015 (Motor cálculo), Componente `PricingEngine` |
| **Código** | `src/pricing/RenewalCalculator.java` (commit abc123) |
| **Pruebas** | TC-REQ-042-01 (unit), TC-REQ-042-02 (integración), TC-REQ-042-03 (aceptación) |
| **Evidencia CI** | Build #2341: 100% tests pass, coverage 92% |

### 3. Flujo integrado Priorización + Trazabilidad (por sprint)

```mermaid
flowchart TD
    A["Backlog Priorizado<br/>(WSJF actualizado)"] --> B[Sprint Planning\nSelección por capacidad]
    B --> C[Definition of Ready\nTrazabilidad: Req ID + ACs + Test IDs]
    C --> D[Desarrollo\nCommits referencian Req ID]
    D --> E[CI/CD Pipeline\nQuality Gates: tests, coverage, static analysis]
    E --> F[Definition of Done\nTrazabilidad completa: Req↔Code↔Test]
    F --> G[Sprint Review\nValidación con Stakeholders]
    G --> H{¿Cambio de prioridad\n/ nuevo requisito?}
    H -->|Sí| I[Análisis impacto\nMatriz trazabilidad]
    I --> J[Re-priorización WSJF\nActualizar backlog]
    J --> A
    H -->|No| A
```

### 4. Herramientas y automatización

| Necesidad | Herramientas | Automatización |
|-----------|--------------|----------------|
| **Backlog + Priorización** | Jira, Azure Boards, GitHub Projects, GitLab | *WSJF calculator* plugins, *Auto-ranking* por etiquetas |
| **Trazabilidad matriz** | Jira *Issue Links*, Azure DevOps *Traceability*, *Requirements Hub* | *Traceability reports* en CI, *Git hooks* validan *Req ID* en commits |
| **BDD / Living Docs** | Cucumber, SpecFlow, Behat, JBehave | *Gherkin* ↔ *Test results* ↔ *Documentación viva* |
| **Arquitectura + Código** | ArchUnit, NetArchTest, SonarQube, Structure101 | *Fitness functions* en CI: ciclos, capas, dependencias |
| **Regulatorio / Auditoría** | Polarion, Jama, DOORS, Codebeamer, ReqView | *Baseline exports*, *Audit trails*, *Compliance reports* |

## Señales de que funciona

| Señal | Indicador |
|-------|-----------|
| **Valor temprano** | *Lead time* decreciente; *Business value delivered* por sprint visible |
| **Cambios controlados** | < 5% *scope creep* no planificado por sprint; análisis impacto < 30 min |
| **Cobertura de requisitos críticos** | Objetivo de proyecto definido para el vínculo requisito ↔ prueba; documentar excepciones y requisitos no automatizables |
| **Auditoría sin estrés** | Evidencia generada automáticamente en CI; *traceability report* en < 5 min |
| **Equipo alineado** | *Three Amigos* (PO, Dev, QA) usan matriz trazabilidad en *refinement* |

## Enlaces

- [[MOC - Requisitos]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Historias de usuario y casos de uso]]
- [[Validación de requisitos]]
- [[Producto, alcance y valor]]
- [[Deuda técnica]]
- [[Complejidad y gestión de la complejidad]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC-IEEE 29148-2018]]
- [[ISO-IEC-IEEE 12207-2026]]
- [[CMMI v3.0 - Marco de madurez]]
- [[Cohn - User Stories Applied (2004)]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Gestión de riesgos]]
- [[Estimación planificación y priorización]] — la priorización se combina con la estimación para planificar.
