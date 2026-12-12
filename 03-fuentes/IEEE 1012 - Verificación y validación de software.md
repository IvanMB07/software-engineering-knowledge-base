---
tipo: source
ambitos:
  - requisitos
  - calidad
  - testing
estado: draft
aliases:
  - "IEEE 1012 - VerificaciÃ³n y validaciÃ³n de software"
  - "IEEE Std 1012-2016"
---

# IEEE 1012 - Verificación y validación de software

**Referencia completa**: IEEE Std 1012-2016 *IEEE Standard for System, Software, and Hardware Verification and Validation*

**Organismo**: IEEE Computer Society

**Versión**: 2016 (revisión de 2012, 2004, 1998)

**Alcance**: Estándar IEEE que define los procesos, actividades, tareas y criterios para la **verificación** (¿construimos el producto bien? — cumple especificación) y **validación** (¿construimos el producto correcto? — cumple necesidad real) a lo largo de todo el ciclo de vida del software.

## Contenido principal

### 1. Diferencia fundamental: Verificación vs Validación

| Aspecto | Verificación (Verification) | Validación (Validation) |
|---------|----------------------------|-------------------------|
| **Pregunta** | ¿Estamos construyendo el producto *bien*? | ¿Estamos construyendo el *producto correcto*? |
| **Foco** | Conformidad con especificación, estándares, diseño | Adecuación a necesidades del usuario/stakeholder |
| **Actividades** | Revisiones, inspecciones, análisis estático, pruebas unitarias/integración | Pruebas de aceptación, UAT, beta testing, pruebas operacionales |
| **Artefactos** | Código, diseño, SRS, arquitectura | Producto en uso, entorno real, feedback usuario |
| **Cuándo** | Continuo (cada fase, cada incremento) | Hitos clave + operación continua |

> **Regla**: La verificación *precede* y *habilita* la validación. No se puede validar un producto que no se ha verificado.

### 2. Procesos V&V por fase del ciclo de vida (IEEE 1012)

| Fase SDLC | Actividades de Verificación | Actividades de Validación |
|-----------|----------------------------|---------------------------|
| **Concepto / Inicio** | Revisión *Business Case*, *Vision Document* | Validación *stakeholder needs*, *market analysis* |
| **Requisitos** | Inspección SRS (IEEE 830), trazabilidad, consistencia | Revisión con usuarios, prototipos, *user story mapping* |
| **Diseño arquitectónico** | Revisiones arquitectura (ATAM, SAAM), ADR review | Validación *quality attributes* (escenarios, trade-offs) |
| **Diseño detallado** | Inspecciones diseño, *design walkthroughs*, análisis estático | — |
| **Implementación** | *Code review*, *static analysis*, pruebas unitarias, cobertura | — |
| **Integración** | Pruebas de integración, *contract testing*, *component testing* | Pruebas de sistema extremo-a-extremo |
| **Sistema / Aceptación** | Pruebas de sistema (funcionales, rendimiento, seguridad) | **UAT**, *alpha/beta*, *operational readiness*, *usability testing* |
| **Operación / Mantenimiento** | *Regression testing*, *smoke tests*, monitoreo | *Feedback loops*, *A/B testing*, *canary releases*, *incident analysis* |

### 3. Técnicas V&V (clasificación IEEE 1012)

| Categoría | Técnicas | Aplicación típica |
|-----------|----------|-------------------|
| **Revisiones e inspecciones** | *Walkthroughs*, *technical reviews*, *inspecciones formales* (Fagan), *peer reviews* | Requisitos, diseño, código, planes de prueba |
| **Análisis estático** | *Linting*, *pattern matching*, *model checking*, *abstract interpretation*, *data flow analysis* | Código, modelos, configuración |
| **Pruebas dinámicas** | Unidad, integración, sistema, aceptación, rendimiento, carga, estrés, seguridad, usabilidad | Todas las fases post-código |
| **Análisis formal** | *Theorem proving*, *model checking*, *refinement checking* | Sistemas críticos (seguridad, tiempo real) |
| **Simulación y prototipado** | *Executable specs*, *mockups*, *digital twins* | Validación temprana requisitos/diseño |

### 4. Niveles de rigor V&V (IEEE 1012)

El estándar define **4 niveles de integridad** (basados en consecuencia de fallo) que determinan la profundidad de V&V:

| Nivel | Consecuencia de fallo | Ejemplos | Rigor V&V |
|-------|----------------------|----------|-----------|
| **1. Mínimo** | Molestia, sin impacto seguridad/negocio | Herramientas internas, scripts | Revisiones informales, pruebas básicas |
| **2. Bajo** | Impacto operativo menor, coste limitado | Apps departamentales, reporting | Inspecciones + pruebas funcionales |
| **3. Medio** | Impacto negocio significativo, posible daño | Sistemas bancarios, e-commerce, salud no crítico | Inspecciones formales, cobertura alta, pruebas sistema completas |
| **4. Alto** | Pérdida vida, daño ambiental, catástrofe financiera | Aeroespacial, médico (IEC 62304), nuclear, automotriz (ISO 26262) | Análisis formal, *model checking*, pruebas exhaustivas, evidencia auditoría |

### 5. Plan V&V (V&V Plan) — Estructura IEEE 1012

1. **Alcance y objetivos**
2. **Niveles de integridad** asignados a componentes
3. **Actividades y tareas** por fase
4. **Técnicas y herramientas** seleccionadas
5. **Criterios de entrada/salida** por actividad
6. **Roles y responsabilidades**
7. **Calendario y hitos**
8. **Métricas y reporting**
9. **Gestión de riesgos V&V**
10. **Configuración y trazabilidad**

### 6. Métricas V&V recomendadas

| Métrica | Qué mide | Objetivo típico |
|---------|----------|-----------------|
| **Defect Detection Effectiveness (DDE)** | % defectos encontrados en fase vs total | > 85% en fases tempranas |
| **Requirements Volatility** | % requisitos cambiados tras *baseline* | < 10-15% |
| **Test Coverage (reqs)** | % requisitos con ≥ 1 caso de prueba | 100% requisitos críticos |
| **Traceability Completeness** | % requisitos ↔ diseño ↔ código ↔ tests | 100% bidireccional |
| **Inspection Yield** | Defectos/hora de inspección | Benchmark organizacional |
| **Escaped Defects** | Defectos encontrados en producción | Tendencia 0, análisis causa raíz |

## Relación con otros estándares

| Estándar | Relación |
|----------|----------|
| **ISO/IEC 12207** | Procesos "Verificación", "Validación", "Verificación y Validación" mapean directo |
| **IEEE 830** | SRS es entrada principal para plan V&V; cualidades SRS (verificable, trazable) habilitan V&V |
| **IEEE 1074** | Detalla actividades V&V por proceso de ciclo de vida |
| **ISO/IEC 25010** | Modelo de calidad para definir criterios de validación (atributos no funcionales) |
| **SWEBOK KA "Software Quality", "Software Testing"** | V&V es transversal a ambas KAs |
| **CMMI v2.0** | Áreas **VER** (Verificación) y **VAL** (Validación) en nivel 3 |
| **ISO 26262 / IEC 61508 / IEC 62304** | Exigen V&V por nivel de integridad (ASIL, SIL) con evidencia trazable |

## Uso en la práctica

- **Definition of Done** incluye: verificación (code review, static analysis, unit/integration tests) + validación (acceptance criteria passed, UAT sign-off)
- **Quality Gates** en CI/CD: *static analysis gate* → *unit test gate* → *integration test gate* → *staging validation* → *production canary*
- **Shift-left V&V**: Mover verificación/validación lo más temprano posible (BDD, contract testing, architecture fitness functions)
- **Living documentation**: SRS + tests + arquitectura como fuente única de verdad (ej: *Cucumber*, *ArchUnit*, *OpenAPI* + *contract tests*)

## Enlaces

- [[Validación de requisitos]]
- [[Verificación y validación]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[CMMI v2.0 - Marco de madurez]]
- [[Niveles y tipos de pruebas]]
- [[Integración continua y calidad automatizada]]