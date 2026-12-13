---
tipo: concept
ambitos:
  - fundamentos
  - mantenimiento
  - evolucion
  - gestion
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
  - "[[Lehman 1985 - Laws of Software Evolution]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
---


# Evolución y mantenimiento del software

La **evolución del software** es el proceso continuo de adaptación de un sistema tras su entrega inicial para corregir defectos, mejorar atributos de calidad, añadir funcionalidad, migrar plataformas o adaptarse a cambios en el entorno. El **mantenimiento** es el conjunto de actividades que sostienen la operatividad y relevancia del sistema durante su vida útil.

La idea central es que **el software no termina en el despliegue; empieza allí**. La mayor parte del coste y esfuerzo de un sistema (60-80% según estudios) ocurre *después* de la primera entrega. La evolución no es una fase final, es la vida normal del software.

## Qué entendemos por evolución y mantenimiento

### Definiciones (ISO/IEC 14764)

| Término | Definición |
|---------|------------|
| **Mantenimiento** | Modificación de un producto de software tras su entrega para corregir defectos, mejorar rendimiento u otros atributos, o adaptarse a un entorno modificado. |
| **Evolución** | Proceso continuo de cambio del sistema para satisfacer nuevas necesidades, aprovechar oportunidades tecnológicas o responder a cambios en el entorno. |
| **Evolución Lehman** | Conjunto de leyes empíricas que describen cómo los sistemas de tipo E (incrustados en organizaciones) evolucionan inevitablemente. |

### Tipos de mantenimiento (ISO/IEC 14764 / Swanson 1976)

| Tipo | Propósito | % típico del esfuerzo | Disparadores |
|-------|-----------|----------------------|--------------|
| **Correctivo** | Reparar defectos (bugs) detectados en producción | 15-25% | Incidentes, reportes de usuarios, monitoreo |
| **Adaptativo** | Ajustar el software a cambios en el entorno (OS, BD, APIs, regulación, hardware) | 15-25% | Cambios de OS, BD, APIs externas, leyes, migración cloud |
| **Perfectivo** | Mejorar rendimiento, mantenibilidad, usabilidad, añadir funcionalidad solicitada | 50-60% | Nuevos requisitos, deuda técnica, optimización, refactoring |
| **Preventivo** | Anticipar problemas futuros (refactoring, actualización de dependencias, hardening) | 5-10% | Deuda técnica, CVE, obsolescencia tecnológica, métricas de calidad |

> **Nota**: En sistemas ágiles modernos, la frontera entre perfectivo y preventivo se difumina; el *refactoring continuo* y la *actualización constante de dependencias* son parte del *Definition of Done*.

## Las leyes de la evolución del software (Lehman & Belady, 1985+)

Manny Lehman observó empíricamente sistemas de tipo **E** (embebidos en organizaciones humanas, ej: sistemas de negocio, SO, editores) y formuló 8 leyes:

| Ley | Enunciado | Implicación práctica |
|-----|-----------|----------------------|
| **1. Cambio continuo** | Un sistema E debe adaptarse continuamente o se vuelve progresivamente menos útil. | No existe "terminado"; planificar capacidad de evolución continua. |
| **2. Complejidad creciente** | La complejidad aumenta a menos que se dedique esfuerzo activo a reducirla. | Refactoring y gestión de deuda técnica son obligatorios, no opcionales. |
| **3. Autorregulación** | El proceso de evolución se autorregula con distribución de cambios cercana a Poisson. | Métricas de flujo (lead time, batch size) son predictivas de salud. |
| **4. Invarianza organizativa** | La productividad global del equipo evolutor tiende a ser constante. | Añadir gente no acelera líneaalmente (Ley de Brooks); invertir en herramientas/plataforma. |
| **5. Conservación de familiaridad** | El conocimiento del sistema debe conservarse pese a rotación. | Documentación viva, ADRs, onboarding, *bus factor* > 1. |
| **6. Crecimiento continuo** | El contenido funcional crece para satisfacer demanda de usuarios. | Planificar capacidad de crecimiento (datos, usuarios, features). |
| **7. Calidad decreciente** | La calidad percibida decrece salvo esfuerzo activo de mantenimiento preventivo. | Quality gates, refactoring, actualización de dependencias son inversión, no gasto. |
| **8. Retroalimentación** | La evolución es un sistema de retroalimentación multi-nivel (usuario → dev → arquitectura). | Ciclos cortos, métricas DORA, observabilidad, *feedback loops* cortos. |

> **Clave**: Estas leyes no son prescriptivas, son **descriptivas de la realidad**. Ignorarlas no las anula; solo hace que el sistema evolucione de forma descontrolada.

## Actividades del mantenimiento

| Actividad | Descripción | Artefactos de salida |
|-----------|-------------|----------------------|
| **Análisis de petición** | Clasificar (correctivo/adaptativo/perfectivo/preventivo), estimar impacto, priorizar | *Change Request*, *Impact Analysis*, *Risk Assessment* |
| **Análisis de impacto** | Identificar módulos afectados, dependencias, tests necesarios, riesgo de regresión | *Impact Analysis Report*, *Traceability Matrix* actualizada |
| **Diseño de la solución** | Diseñar cambio, definir tests, planificar migración de datos si aplica | *Design Doc / ADR*, *Test Plan*, *Migration Plan* |
| **Implementación** | Codificar, refactorizar, añadir tests, actualizar docs | Código, tests, *ADR* si decisión arquitectónica |
| **Verificación y validación** | Ejecutar tests (unit, integración, contrato, E2E), *code review*, *static analysis* | *Test Report*, *Code Review*, *Quality Gate* |
| **Despliegue y release** | *Build*, *staging*, *canary/blue-green*, *rollback plan*, *feature flags* | *Release Notes*, *Deployment Log*, *Rollback Plan* |
| **Post-implementación** | Monitoreo, *post-implementation review*, cierre de *change request* | *PIR*, *Lessons Learned*, métricas DORA actualizadas |

## Gestión de la evolución: prácticas clave

### 1. Arquitectura evolutiva (*Evolutionary Architecture*)

| Principio | Práctica |
|-----------|----------|
| **Fitness functions** | Métricas automatizadas que validan atributos arquitectónicos (acoplamiento, ciclos, latencia, seguridad) en CI/CD |
| **Incremental change** | Cambios pequeños, reversibles, detrás de *feature flags*; *strangler fig* para migraciones grandes |
| **Decisiones reversibles** | *Delay decisions*, *options thinking*; *ADR* con estado "propuesta/aceptada/supersedida" |
| **Evolución de BD** | *Expand-Contract* (add column → migrate data → drop old), *backwards-compatible migrations*, *zero-downtime deployments* |

### 2. Gestión de dependencias y obsolescencia

| Práctica | Herramientas típicas |
|----------|----------------------|
| **Actualización continua de dependencias** | *Dependabot*, *Renovate*, *Dependabot*, *Snyk*; PRs automáticos con tests |
| **Política de versiones** | *SemVer* estricto; *pinning* de versiones transitorias; *lockfiles* committeados |
| **Gestión de CVE** | *Snyk*, *Dependabot alerts*, *Trivy*, *Grype*; SLA por severidad (crítico < 24h, alto < 7d) |
| **End-of-Life tracking** | *endoflife.date*, *release calendars*; plan de migración 6-12 meses antes de EOL |

### 3. Métricas de salud evolutiva

| Métrica | Qué indica | Objetivo |
|---------|------------|----------|
| **Lead time for changes** | Tiempo desde idea a producción | Tendencia decreciente |
| **Deployment frequency** | Capacidad de entrega continua | ≥ 1/día (equipo), ≥ 1/semana (org) |
| **Change failure rate** | Calidad de lo que se entrega | < 15% (elite < 5%) |
| **MTTR** | Resiliencia operativa | < 1h (elite < 15 min) |
| **Code churn** | Archivos que cambian frecuentemente | Identificar *hotspots* para refactor |
| **Dependency freshness** | % dependencias actualizadas / sin CVE | > 90% / 0 críticos |
| **Architectural debt index** | Violaciones de *fitness functions* | Tendencia 0 |
| **Bus factor** | Personas críticas por módulo | ≥ 2 por módulo crítico |

### 4. Estrategias de migración y modernización

| Estrategia | Cuándo | Patrón |
|------------|--------|--------|
| **Strangler Fig** | Monolito → microservicios / legacy → nuevo | Crear fachada, migrar funcionalidad incremental, apagar viejo |
| **Expand-Contract** | Cambios de esquema BD, API breaking | Añadir nuevo → migrar datos/consumidores → eliminar viejo |
| **Parallel run** | Migración crítica (pagos, core banking) | Ejecutar viejo + nuevo en paralelo, comparar resultados, switchover |
| **Blue-Green / Canary** | Despliegue sin downtime | Dos entornos idénticos; tráfico gradual al nuevo |
| **Feature flags** | Liberación desacoplada de despliegue | *LaunchDarkly*, *Unleash*, *ConfigCat*; *kill switch* instantáneo |

## Trade-offs en la evolución

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Refactor continuo (Boy Scout)** | Deuda baja sostenida, sin *big bangs* | Tiempo en cada PR, *scope creep* en PRs |
| **Sprints de deuda dedicados** | Foco, cambios grandes coordinados | Deuda se acumula entre sprints, *big bang* risk |
| **Actualizar dependencias ya** | Seguridad, compatibilidad, features nuevas | *Breaking changes* inesperados, tiempo de testing |
| **Congelar dependencias (LTS)** | Estabilidad, predecibilidad | Deuda de seguridad, obsolescencia, migración mayor después |
| **Microservicios para aislar cambios** | Despliegue independiente, escalado granular | Complejidad operativa, latencia, consistencia eventual |
| **Monolito modular bien cuidado** | Simplicidad operativa, ACID, refactor fácil | Escalado todo-o-nada, acoplamiento de despliegue |
| **Rewrite selectivo (módulo crítico)** | Elimina deuda raíz, nuevo diseño limpio | *Second system effect*, riesgo de *big bang*, pérdida de conocimiento implícito |
| **Strangler Fig (migración incremental)** | Reversible, valor temprano, bajo riesgo | Complejidad temporal (fachada, routing dual), más tiempo total |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Mantenimiento = solo arreglar bugs** | El 50-60% es *perfectivo* (mejoras, features); el correctivo es minoritario. |
| **Mantenimiento = fase final** | La evolución es **continua**; no hay "fase de mantenimiento" separada del desarrollo. |
| **Legado = malo** | *Legado* = "código en producción que genera valor". Puede estar bien diseñado. *Legado tóxico* = sin tests, acoplado, sin docs, sin ownership. |
| **Refactoring = mantenimiento** | Refactoring es *técnica* usada en mantenimiento (perfectivo/preventivo). Mantenimiento es *actividad de ciclo de vida*. |
| **Sistemas nuevos no necesitan mantenimiento** | Desde el primer deploy, el sistema entra en evolución. *Day 2 operations* empiezan en *Day 1*. |
| **Mantenimiento = solo código** | Incluye: BD (migraciones, índices), infra (IaC, versiones), docs, conocimiento, procesos, dependencias. |

## Ejemplo: evolución de un sistema de pagos (5 años)

| Año | Evento | Estrategia | Resultado |
|-----|--------|------------|-----------|
| **Año 1** | MVP: integración directa Stripe en `BillingService` | *MVP deliberado*, deuda arquitectónica documentada (TD-001) | Time-to-market 3 meses |
| **Año 2** | Necesidad: PayPal + Adyen + transferencia bancaria | **Abstracción**: `PaymentGateway` interface + adapters; *Strangler Fig* migrando `BillingService` | 3 PSPs en 6 semanas; 0 regresiones |
| **Año 3** | PCI-DSS v4.0 requiere tokenización + 3D Secure 2.0 | **Adaptativo**: `TokenizationService` + `3DS2Orchestrator`; *feature flag* por PSP | Certificación en 2 meses; 0 downtime |
| **Año 4** | Crecimiento 10x: latencia P99 > 2s en `PaymentGateway` | **Perfectivo**: *Async processing* (Kafka + *Saga* para pagos), *caching* de tokens, *read models* CQRS | P99 < 200ms; throughput 10x |
| **Año 5** | Migración cloud on-prem → AWS (EKS, RDS, MSK) | **Adaptativo + Preventivo**: *IaC* (Terraform), *GitOps* (ArgoCD), *blue-green* migración BD | 0 downtime; coste infra -30% |

**Claves del éxito**:
- Deuda arquitectónica **visible y priorizada** (TD-001 pagado en Año 2)
- **Abstracciones estables** (`PaymentGateway`) permitieron cambiar implementación sin romper consumidores
- **Feature flags** en cada cambio mayor → *rollback* instantáneo, *canary* seguro
- **Observabilidad** (traces, métricas, logs) permitió detectar regresiones en minutos
- **Equipo estable** con *ownership* del dominio pagos → *bus factor* ≥ 3

## Idea clave

**El software vive en la evolución.** Un sistema que no evoluciona muere (se vuelve irrelevante, inseguro, inoperable). La ingeniería de software excelente no es la que construye "bien a la primera", sino la que **diseña para el cambio**: abstracciones estables, módulos reemplazables, tests automatizados, observabilidad profunda, cultura de *continuous delivery*, y gobernanza que hace visible el coste de no evolucionar. El mantenimiento no es un coste inevitable; es la **inversión que protege el valor del activo software** durante toda su vida útil.

## Enlaces
- [[Decisiones arquitectónicas y ADR]]
- [[Monolitos y sistemas distribuidos]]
- [[Microservicios]]
- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Complejidad y gestión de la complejidad]]
- [[Deuda técnica]]
- [[Refactorización]]
- [[Observabilidad logs, métricas y trazas]]
- [[Validación de requisitos]]
- [[Producto, alcance y valor]]
- [[Priorización y trazabilidad]]
- [[Migraciones de esquema]] — la evolución de los datos es una de las partes más arriesgadas del mantenimiento.
- [[Gestión de cambios y releases]] — procedimiento para introducir cambios de forma controlada.
- [[Mantenimiento, modernización y evolución del software]] — práctica operativa del mantenimiento y la modernización.
