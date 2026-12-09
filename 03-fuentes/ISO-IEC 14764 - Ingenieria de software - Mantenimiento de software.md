---
tipo: source
ambitos: [fundamentos, evolucion, gestion, calidad]
estado: draft
---

# ISO/IEC 14764 - Ingeniería de software — Mantenimiento de software

**Referencia completa**: ISO/IEC 14764:2006, *Software Engineering — Software Maintenance*. (Actualización: ISO/IEC 14764:2022).

**Alcance**: Estándar internacional que define el **proceso de mantenimiento de software** como parte integral del ciclo de vida. Proporciona marco para planificación, ejecución, control y mejora del mantenimiento. Alineado con ISO/IEC 12207.

## Contenido principal

### Definiciones clave

| Término | Definición (ISO/IEC 14764) |
|---|---|
| **Mantenimiento de software** | Modificación de un producto de software tras su entrega para corregir defectos, mejorar rendimiento u otros atributos, o adaptarse a un entorno modificado. |
| **Evolución del software** | Proceso continuo de cambio del sistema para satisfacer nuevas necesidades, aprovechar oportunidades tecnológicas o responder a cambios en el entorno. |
| **Mantenimiento preventivo** | Actividades para anticipar problemas futuros (refactoring, actualización de dependencias, hardening). |
| **Configuración base (Baseline)** | Especificación o producto formalmente revisado y acordado, que sirve de base para desarrollo posterior. |

### Tipos de mantenimiento (basados en Swanson 1976, adoptados por ISO)

| Tipo | Propósito | % esfuerzo típico | Disparadores típicos |
|---|---|---|---|
| **Correctivo** | Reparar defectos (bugs) detectados en producción | 15–25% | Incidentes, reportes usuarios, monitoreo, análisis de logs |
| **Adaptativo** | Ajustar software a cambios en entorno (OS, BD, APIs, regulación, HW) | 15–25% | Cambios de versión OS/BD, APIs externas, leyes, migración cloud |
| **Perfectivo** | Mejorar rendimiento, mantenibilidad, usabilidad, añadir funcionalidad | 50–60% | Nuevos requisitos, deuda técnica, optimización, refactoring, UX |
| **Preventivo** | Anticipar problemas futuros | 5–10% | Deuda técnica, CVE, obsolescencia tecnológica, métricas calidad |

> **Nota**: En entornos ágiles/DevOps modernos, la frontera perfectivo/preventivo se difumina; *refactoring continuo* y *actualización constante de dependencias* son parte del *Definition of Done*.

### Proceso de mantenimiento (ISO/IEC 14764 / 12207)

| Actividad | Descripción | Entradas | Salidas |
|---|---|---|---|
| **1. Análisis de petición** | Clasificar (correctivo/adaptativo/perfectivo/preventivo), estimar impacto, priorizar | *Change Request*, *Issue*, *Backlog* | *Change Request* clasificado, *Impact Analysis* preliminar, *Priority* |
| **2. Análisis de impacto** | Identificar módulos afectados, dependencias, tests necesarios, riesgo regresión | *Change Request*, *Architecture Docs*, *Traceability Matrix* | *Impact Analysis Report*, *Test Plan* preliminar, *Risk Assessment* |
| **3. Diseño de la solución** | Diseñar cambio, definir tests, planificar migración datos si aplica | *Impact Analysis*, *Requirements* | *Design Doc / ADR*, *Test Plan* detallado, *Migration Plan* |
| **4. Implementación** | Codificar, refactorizar, añadir tests, actualizar docs | *Design Doc*, *Coding Standards* | Código, tests, *ADR* si decisión arquitectónica |
| **5. Verificación y validación** | Ejecutar tests (unit, integración, contrato, E2E), *code review*, *static analysis* | Código, *Test Plan*, *Quality Gates* | *Test Report*, *Code Review*, *Quality Gate* resultado |
| **6. Despliegue y release** | *Build*, *staging*, *canary/blue-green*, *rollback plan*, *feature flags* | Artefactos verificados, *Release Plan* | *Release Notes*, *Deployment Log*, *Rollback Plan* |
| **7. Post-implementación** | Monitoreo, *post-implementation review*, cierre *change request* | *Deployment Log*, *Monitoring*, *User Feedback* | *PIR*, *Lessons Learned*, métricas DORA actualizadas |

### Roles y responsabilidades

| Rol | Responsabilidad principal |
|---|---|
| **Change Control Board (CCB)** | Aprobar/rechazar *change requests*, priorizar, gestionar alcance |
| **Maintainer / Developer** | Análisis impacto, diseño, implementación, tests, docs |
| **Tester / QA** | Planificación y ejecución de tests, validación no regresión |
| **Release Manager** | Coordinar despliegue, *rollback*, comunicación |
| **Operations / SRE** | Monitoreo post-deploy, incident response, *runbooks* |
| **Product Owner / Stakeholder** | Definir valor, prioridad, validar resultado |

### Métricas de mantenimiento (Anexo de ISO/IEC 14764)

| Métrica | Propósito | Objetivo típico |
|---|---|---|
| **Backlog de cambios** | Carga de trabajo pendiente | Tendencia estable/decreciente |
| **Tiempo medio de resolución (MTTR)** | Rapidez de respuesta | < 24h (crítico), < 1 semana (normal) |
| **Tasa de rechazo de cambios** | Calidad de *change requests* | < 10% |
| **Ratio correctivo / perfectivo** | Balance reactivo vs proactivo | < 0.5 (más perfectivo que correctivo) |
| **Cobertura de tests de regresión** | Confianza en no romper | > 80% |
| **Deuda técnica estimada** | Coste de remediación pendiente | Tendencia decreciente |

### Relación con ISO/IEC 12207

| Proceso 12207 | Relación con 14764 |
|---|---|
| **MAN.1** Análisis de petición de mantenimiento | Actividad 1 |
| **MAN.2** Análisis de impacto | Actividad 2 |
| **MAN.3** Diseño de modificación | Actividad 3 |
| **MAN.4** Implementación | Actividad 4 |
| **MAN.5** Pruebas de mantenimiento | Actividad 5 |
| **MAN.6** Aceptación de mantenimiento | Parte de Actividad 6 |
| **MAN.7** Entrega de mantenimiento | Actividad 6 |
| **MAN.8** Revisión post-entrega | Actividad 7 |

## Relación con otros estándares

- **ISO/IEC 12207** — Proceso de mantenimiento (MAN.1–MAN.8) es implementación de 14764
- **ISO/IEC 25010** — *Maintainability* (mantenibilidad) es característica de calidad evaluada en mantenimiento
- **SWEBOK KA "Software Maintenance"** — Mapea directamente a 14764
- **ITIL v4** — *Change Enablement*, *Release Management*, *Incident Management* alineados
- **CMMI v2.0** — *Service Delivery* + *Process Management* cubren mantenimiento

## Uso en esta biblioteca

- Base normativa para: *Evolución y mantenimiento del software*, *Gestión de cambios y releases*, *Definition of Done y Quality Gates*, *Refactorización*, *Deuda técnica*, *Estrategias de migración: Strangler Fig, Expand-Contract*
- Vocabulario: *mantenimiento correctivo/adaptativo/perfectivo/preventivo*, *análisis de impacto*, *change request*, *baseline*, *configuración base*, *post-implementation review*
- Métricas: *MTTR*, *lead time for changes*, *change failure rate*, *backlog aging*, *regression test coverage*