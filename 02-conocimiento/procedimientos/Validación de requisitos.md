---
tipo: procedure
ambitos:
  - requisitos
  - calidad
  - testing
  - gestion
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 830 - Especificación de requisitos de software]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[Cockburn - Writing Effective Use Cases (2000)]]"
  - "[[Cohn - User Stories Applied (2004)]]"
aliases:
  - "Definition of Done y Quality Gates"
  - "Definition of Ready"
  - "BDD y Specification by Example"
---


# Validación de requisitos

La **validación de requisitos** es el proceso de confirmar que los requisitos especificados **reflejan fielmente las necesidades reales de los stakeholders** y que la solución basada en ellos **resolverá el problema correcto** en el contexto operativo real. Es distinta de la *verificación* (¿cumple la especificación?): la validación pregunta **¿construimos el producto correcto?**.

La idea central es que **validar temprano y continuamente** (shift-left validation) evita el coste exponencial de descubrir errores de requisitos en fases tardías (código, pruebas, producción). Según datos de NIST/Boehm, corregir un error de requisito en producción cuesta **50-200x** más que en fase de especificación.

## Objetivo

- Confirmar que los requisitos **resuelven el problema real** (validación del *problem statement*)
- Verificar que los requisitos son **claros, completos, consistentes y testables** (cualidades IEEE 830)
- Obtener **acuerdo explícito de stakeholders** (*sign-off*) antes de invertir en diseño/construcción
- Establecer **baseline de requisitos** trazable para gestión de cambios

## Prerequisitos

| Prerequisito | Verificación |
|--------------|--------------|
| **Problema/necesidad validado** | [[Problema, necesidad y oportunidad]] confirmado con *stakeholders* clave |
| **Stakeholders identificados y comprometidos** | *Stakeholder register* + *RACI* + disponibilidad para revisiones |
| **Requisitos documentados** | SRS (IEEE 830) / *User Stories* + ACs / *Use Cases* Sea Level en repositorio versionado |
| **Trazabilidad inicial** | Matriz requisito ← origen (stakeholder, norma, problema) |
| **Criterios de validación definidos** | *Validation Plan* (IEEE 1012): técnicas, responsables, calendario, criterios de paso |
| **Entorno de validación** | Acceso a usuarios reales, datos representativos, prototipos, *sandbox*/*staging* |

## Pasos

### Fase 1: Preparación y Planificación (Pre-Validación)

| Paso | Acción | Responsable | Evidencia |
|------|--------|-------------|-----------|
| 1.1 | Definir **Validation Plan** (IEEE 1012): alcance, técnicas, roles, calendario, criterios de aceptación | *Requirements Engineer* / *PO* / *QA Lead* | Documento *Validation Plan* aprobado |
| 1.2 | Identificar **qué validar**: requisitos funcionales críticos, no funcionales (rendimiento, seguridad, usabilidad), reglas de negocio, interfaces | *PO* + *Arquitecto* + *Tech Lead* | Lista *Validation Scope* priorizada (WSJF/riesgo) |
| 1.3 | Preparar **artefactos de validación**: prototipos (*mockups*, *wireframes*, *clickable*), *user story maps*, *use case scenarios*, datos de prueba representativos | *UX/BA* + *Dev* + *QA* | Artefactos en repositorio / herramienta (Figma, Miro, Cucumber, Postman) |
| 1.4 | Convocar **sesiones de validación** con *stakeholders* correctos por área (usuarios finales, expertos dominio, compliance, operaciones) | *PO* / *Scrum Master* | Calendario + invitaciones + materiales pre-lectura |

### Fase 2: Ejecución — Técnicas de validación (IEEE 1012 + SWEBOK)

| Técnica | Qué valida | Cuándo | Participantes | Salida |
|---------|------------|--------|---------------|--------|
| **Revisión por inspección (Fagan)** | Completitud, consistencia, ambigüedad, trazabilidad, estándares (IEEE 830) | Tras *baseline* borrador SRS/Backlog | *Moderador*, *Autor*, *Inspectores* (Dev, QA, BA, Usuario) | *Inspection Report*: defectos clasificados (crítico/mayor/menor) |
| **Walkthrough / Revisión informal** | Entendimiento compartido, factibilidad técnica, detección temprana | Durante *refinement* / *grooming* | *Three Amigos* (PO, Dev, QA) + *Stakeholder* opcional | *Action items* + *Decision log* |
| **Prototipado / Mockups navegables** | Usabilidad, flujos UI, *look & feel*, validación *happy path* | Temprano (descubrimiento) y pre-sprint | Usuarios finales + *UX* + *PO* | Feedback grabado + *Change requests* |
| **Ejemplos concretos / *Example Mapping*** | Reglas de negocio, casos frontera, ACs (*Given/When/Then*) | *Refinement* / *Three Amigos* | *PO*, *Dev*, *QA* (obligatorio) | ACs refinados + *Test cases* borrador |
| **Simulación / *Wizard of Oz*** | Flujos complejos, integraciones, rendimiento percibido | Pre-implementación *high-risk* | *BA* + *Dev* + Usuario experto | *Validation Report* + *Assumptions validadas* |
| **Pruebas de aceptación (UAT) con datos reales** | Funcionalidad completa, integración, rendimiento, seguridad, usabilidad | *Sprint Review* / *Release Candidate* / *Pre-Prod* | Usuarios reales + *QA* + *PO* | *UAT Sign-off* / *Defect list* priorizada |
| **Beta / *Canary* / *A/B testing*** | Valor real, adopción, comportamiento en producción | Post-despliegue controlado | Subconjunto usuarios reales | Métricas adopción + *Feedback* cuantitativo |
| **Análisis de trazabilidad** | Cobertura: ¿todo requisito tiene test? ¿todo test tiene requisito? | Continuo (CI) + Hitos (*Quality Gates*) | *QA Lead* + *Requirements Engineer* | *Traceability Matrix* + *Coverage Report* |

> **Regla**: Combinar **múltiples técnicas**. No confiar solo en revisiones de documentos (inspección) ni solo en UAT tardía.

### Fase 3: Registro y Gestión de Hallazgos

| Paso | Acción | Responsable | Herramienta/Evidencia |
|------|--------|-------------|----------------------|
| 3.1 | Registrar cada hallazgo como **Defecto de Requisito** (tipo: *ambigüedad, omisión, inconsistencia, incorrecto, no testable, fuera de alcance*) | *Moderador* / *BA* | Jira/Azure DevOps: *Issue Type = Requirement Defect* |
| 3.2 | Clasificar severidad: **Crítico** (bloquea validación), **Mayor** (cambio significativo), **Menor** (mejora), **Cosmético** | *Equipo de revisión* | Campos *Severity* + *Priority* |
| 3.3 | Asignar **dueño y fecha objetivo** de resolución | *PO* / *Requirements Engineer* | *Assignee* + *Due Date* |
| 3.4 | **Resolver**: corregir requisito, dividir, añadir ACs, mover a *Won't have*, escalar decisión | *PO* + *BA* + *Stakeholder* | Comentarios + *Resolution* + *Linked commits/PRs* |
| 3.5 | **Verificar corrección** (re-revisión o test de aceptación) | *QA* / *Moderador* | *Verification status* = *Passed* |
| 3.6 | **Cerrar** defecto con evidencia | *Moderador* | *Status = Done* + *Evidence attached* |

### Fase 4: Baseline y Sign-off (Hito de Validación)

| Paso | Acción | Responsable | Evidencia |
|------|--------|-------------|-----------|
| 4.1 | Confirmar **0 defectos Críticos abiertos**, < X Mayores según umbral acordado | *QA Lead* / *PO* | *Defect Dashboard* |
| 4.2 | Generar **Matriz de Trazabilidad** completa (Requisito ↔ Origen ↔ Diseño ↔ Test) | *Requirements Engineer* / *QA* | *Traceability Report* (export herramienta) |
| 4.3 | Obtener **Sign-off formal** de *stakeholders* autorizados (firma digital, *approval* en herramienta) | *PO* / *Project Manager* | *Sign-off Record* (PDF/Tool) con fecha, versión, firmantes |
| 4.4 | Establecer **Baseline de Requisitos** (versión *baselineada*, *tag* en Git, *label* en Jira) | *Configuration Manager* / *DevOps* | *Baseline Tag* (ej: `REQ-BASELINE-v1.0-SPRINT-3`) |
| 4.5 | Comunicar **baseline activo** al equipo; cambios requieren *Change Control* | *PO* / *Scrum Master* | *Release Notes* + *Changelog* + notificación canal equipo |

### Fase 5: Validación Continua (Post-Baseline)

| Actividad | Frecuencia | Técnica | Métrica |
|-----------|------------|---------|---------|
| **Validación en Sprint Review** | Cada sprint | Demo + feedback usuarios | *Acceptance Rate* (% historias aceptadas) |
| **Validación en Release Candidate** | Por release | UAT completo + *Exploratory Testing* | *UAT Defect Escape Rate* |
| **Validación en Producción (Canary/Beta)** | Por feature flag | *A/B testing*, métricas adopción | *Adoption Rate*, *NPS*, *Error Rate* |
| **Re-visión de trazabilidad** | Continuo (CI) | *Traceability Fitness Function* (ArchUnit/CI) | *Traceability Coverage* % |
| **Gestión de cambios de requisito** | Bajo demanda | *Change Request* + Análisis impacto (matriz) | *Change Lead Time*, *Scope Volatility* |

## Verificación

| Criterio de verificación | Cómo comprobar | Umbral éxito |
|--------------------------|----------------|--------------|
| **Cobertura validación** | % requisitos en *Validation Scope* con técnica ejecutada | 100% críticos, > 90% totales |
| **Defectos críticos resueltos** | *Defect Dashboard* filtrado *Severity=Critical & Status≠Done* | 0 |
| **Trazabilidad completa** | *Traceability Report*: Requisito → Origen, Diseño, Código, Test | 100% bidireccional para *Must Have* |
| **Sign-off obtenido** | *Sign-off Record* firmado por *stakeholders* autorizados | Sí (versión, fecha, firmantes) |
| **Baseline establecida** | *Tag/Label* en repositorio/herramienta; *Change Control* activo | Sí |
| **Validación continua activa** | *Sprint Review* + *UAT* + *Canary* ejecutados según calendario | 100% hitos planificados |

## Recuperación ante errores

| Escenario de fallo | Acción correctiva | Prevención |
|--------------------|-------------------|------------|
| **Defecto crítico encontrado en UAT/Producción** | 1. *Hotfix* / *Rollback* inmediato<br>2. *Root Cause Analysis* (5 Whys)<br>3. Añadir técnica validación faltante al *Validation Plan*<br>4. Actualizar *Definition of Ready/Done* | *Shift-left*: prototipado, *Example Mapping*, inspección temprana |
| **Stakeholder clave no disponible para validación** | 1. Identificar *proxy* experto dominio<br>2. Validar con *proxy* + documentar riesgo<br>3. Programar validación real ASAP<br>4. No *sign-off* final sin stakeholder real | *Stakeholder Engagement Plan* con suplentes; *RACI* claro |
| **Requisitos cambian tras baseline (scope creep)** | 1. *Change Request* formal<br>2. Análisis impacto (trazabilidad)<br>3. Re-priorización (WSJF)<br>4. Re-validación solo delta afectado | *Change Control Board* ligero; *Definition of Ready* estricta; *Scope freeze* en sprint |
| **Trazabilidad rota (código sin requisito, test sin requisito)** | 1. *Traceability Fitness Function* en CI (fallo build)<br>2. *Technical Debt* item para recuperar<br>3. *Refinement* obligatorio incluye trazabilidad | *Git hooks* validan *Req ID* en commits; *PR template* requiere *Req ID* |

## Enlaces

- [[MOC - Requisitos]]
- [[Problema, necesidad y oportunidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Priorización y trazabilidad]]
- [[Historias de usuario y casos de uso]]
- [[Producto, alcance y valor]]
- [[Evolución y mantenimiento del software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[Gestión de riesgos]]
- [[Verificación y validación]] — concepto general del que la validación de requisitos es una aplicación temprana.
- [[Requisitos funcionales y no funcionales]] — son los elementos que se validan.
