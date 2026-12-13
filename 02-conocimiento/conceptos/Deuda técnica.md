---
tipo: concept
ambitos:
  - fundamentos
  - calidad
  - gestion
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Cunningham - The WyCash Portfolio Management System (1992)]]"
  - "[[Avgeriou et al. - Managing Technical Debt (2016)]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
---


# Deuda técnica

La **deuda técnica** es una metáfora que describe el **coste implícito de rework futuro** causado por elegir una solución rápida, limitada o subóptima hoy en lugar de una mejor que llevaría más tiempo. Al igual que la deuda financiera, genera **intereses** (esfuerzo adicional en mantenimiento, cambios más lentos, mayor riesgo de defectos) hasta que se **paga** (refactoring, rediseño, reemplazo).

La idea central es que la deuda técnica **no es necesariamente mala** — puede ser una decisión estratégica deliberada para entregar valor rápido (time-to-market) — pero **debe ser visible, cuantificada y gestionada**. Deuda no gestionada se convierte en **deuda tóxica** que paraliza la evolución del sistema.

## Contexto

El término fue acuñado por **Ward Cunningham (1992)** para explicar a stakeholders no técnicos por qué invertir en refactoring era necesario: *"Shipping first time code is like going into debt. A little debt speeds development so long as it is paid back promptly with a rewrite... The danger occurs when the debt is not repaid."*

En la práctica moderna, la deuda técnica abarca:
- **Deuda de código** (duplicación, complejidad, malas prácticas, falta de tests)
- **Deuda de arquitectura** (violaciones de límites, acoplamiento excesivo, ausencia de patrones)
- **Deuda de diseño** (decisiones no documentadas, ADR ausentes, trade-offs no explicitados)
- **Deuda de infraestructura** (herramientas obsoletas, CI/CD frágil, entornos inconsistentes)
- **Deuda de documentación** (READMEs desactualizados, API docs ausentes, runbooks inexistentes)
- **Deuda de pruebas** (cobertura baja, tests frágiles, ausencia de tests de contrato/integración)
- **Deuda de conocimiento** (bus factor, onboarding difícil, experticia concentrada)

## Explicación

### Clasificación según intención (Cuadrante de la deuda técnica)

| | **Deliberada** (consciente) | **Inadvertida** (inconsciente) |
|---|-----------------------------|--------------------------------|
| **Prudente** | "Entregamos ahora, refactorizamos en el sprint siguiente" (deuda estratégica) | "Descubrimos un patrón mejor tras implementar" (aprendizaje) |
| **Imprudente** | "No tenemos tiempo para hacerlo bien" (cortoplacismo) | "No conocemos las prácticas/patrones adecuados" (falta de competencia) |

> **Objetivo**: Maximizar deuda **deliberada y prudente**; minimizar deuda **imprudente** (sea deliberada o inadvertida).

### Tipos de deuda técnica (Taxonomía de Avgeriou et al., 2016)

| Tipo | Descripción | Ejemplo |
|------|-------------|---------|
| **Código** | Violaciones de estándares, code smells, complejidad ciclomática alta | Método de 200 líneas, duplicación copy-paste, nombres crípticos |
| **Diseño** | Violaciones de principios (SRP, DIP), acoplamiento alto, cohesión baja | Clase `UserManager` que hace auth, perfil, facturación, notificaciones |
| **Arquitectura** | Decisiones que limitan escalabilidad, mantenibilidad, evolución | Monolito sin límites de contexto, BD compartida entre servicios |
| **Pruebas** | Cobertura insuficiente, tests lentos/frágiles, falta de niveles | 0% tests de integración, solo tests unitarios mock-heavy |
| **Documentación** | Ausente, desactualizada, inconsistente | API sin especificación OpenAPI, ADR no escritos |
| **Infraestructura** | Herramientas legacy, build manual, entornos drifted | Jenkins job frágil, sin IaC, dependencias sin actualizar 3 años |
| **Requisitos** | Funcionalidades no alineadas, specs ambiguas, scope creep | Feature implementada que nadie usa, requisitos contradictorios |
| **Proceso** | Falta de CI/CD, code review laxo, Definition of Done débil | Merge directo a main sin PR, sin quality gates |
| **Conocimiento** | Bus factor = 1, onboarding > 2 semanas, experticia no documentada | Solo "Carlos" entiende el motor de precios |

### Causas frecuentes

| Categoría | Causas raíz |
|-----------|-------------|
| **Presión de plazo** | Fechas fijas sin ajuste de scope, "MVP" mal definido |
| **Falta de competencia** | Equipo junior sin mentoring, desconocimiento de patrones/principios |
| **Ausencia de gobernanza** | Sin quality gates, sin Definition of Done, sin revisión de arquitectura |
| **Cambios de requisitos** | Pivots frecuentes sin refactoring acompañante, scope creep sin negociación |
| **Deuda heredada** | Código legacy sin tests, tecnologías EOL, arquitectura no documentada |
| **Optimización prematura / subóptima** | Complejidad innecesaria (over-engineering) o simplificación excesiva |
| **Falta de ownership** | "No es mi código", responsabilidad difusa, rotación alta sin handoff |

### Consecuencias (Los "intereses")

| Dimensión | Impacto |
|-----------|---------|
| **Velocidad de desarrollo** | Cada feature nuevo tarda más (navegar código frágil, romper cosas al cambiar) |
| **Calidad / Defectos** | Mayor densidad de bugs, regresiones frecuentes, "arreglar una cosa rompe otra" |
| **Escalabilidad / Rendimiento** | Cuellos de botella no detectados, arquitectura que no escala horizontalmente |
| **Seguridad** | Dependencias vulnerables, secretos en código, falta de hardening |
| **Onboarding / Bus factor** | Semanas para ser productivo, riesgo crítico si se va gente clave |
| **Coste de cambio** | Curva exponencial: cambios triviales → días/semanas |
| **Moraleja del equipo** | Frustración, "código basura", burnout, rotación |

### Gestión de la deuda técnica

#### 1. Visibilizar (Hacerla explícita)
- **Registro de deuda** (Technical Debt Register / Backlog): ítems con descripción, origen, impacto estimado, esfuerzo de pago, prioridad
- **Etiquetado en issues/PRs**: `tech-debt`, `debt:architecture`, `debt:tests`, etc.
- **Métricas de proxy**: complejidad ciclomática, duplicación, cobertura, antigüedad de dependencias, *code churn*, *lead time for changes*

#### 2. Cuantificar (Estimar coste e interés)
| Enfoque | Qué mide | Herramientas típicas |
|---------|----------|---------------------|
| **Basado en código** | Code smells, deuda estimada en días (SonarQube "Technical Debt Ratio") | SonarQube, CodeClimate, CAST, NDepend |
| **Basado en arquitectura** | Violaciones de reglas (ArchUnit, NetArchTest), acoplamiento entre módulos | ArchUnit, SonarQube, Structure101 |
| **Basado en flujo** | *Cycle time*, *lead time*, *change failure rate*, *MTTR* (DORA metrics) | Jira/GitHub/Azure DevOps + dashboards |
| **Basado en valor** | Coste de retraso (Cost of Delay) de no pagar la deuda vs. esfuerzo de pago | Weighted Shortest Job First (WSJF) |

#### 3. Priorizar (Qué pagar primero)
- **Alto impacto + bajo esfuerzo** → *Quick wins* (actualizar librería vulnerable, añadir test crítico)
- **Alto impacto + alto esfuerzo** → *Proyectos de refactoring* (extraer servicio, introducir capa de abstracción)
- **Bajo impacto** → Diferir o aceptar (documentación secundaria, code smell cosmético)
- **Criterio WSJF**: `(Valor negocio + Reducción riesgo + Habilitación) / Esfuerzo estimado`

#### 4. Pagar (Estrategias de remediación)
| Estrategia | Cuándo | Ejemplo |
|------------|--------|---------|
| **Refactoring continuo** (Boy Scout Rule) | Cada PR, cada sprint | Renombrar variable, extraer método, añadir test |
| **Sprint de deuda dedicado** | Deuda acumulada media/alta | 1 sprint cada 4-6 dedicado a deuda |
| **Strangler Fig / Expand-Contract** | Deuda arquitectónica mayor | Migrar monolito → microservicios incrementalmente |
| **Rewrite selectivo** | Módulo pequeño, crítica, sin tests | Reescribir motor de precios con TDD |
| **Aceptar y monitorizar** | Deuda de bajo impacto, coste de pago > valor | Documentar como conocido, revisar trimestralmente |

#### 5. Prevenir (Cultura y guardrails)
- **Definition of Done** incluye: tests, docs, linting, security scan, ADR para decisiones arquitectónicas
- **Quality Gates** en CI: cobertura mínima, complejidad máxima, 0 vulnerabilidades críticas, 0 code smells bloqueantes
- **Architecture Decision Records (ADR)** obligatorios para decisiones irreversibles
- **Pair programming / Mob programming** en áreas críticas
- **Tech radar** organizativo: adoptar / probar / evaluar / retener tecnologías
- **Dedicar % fijo de capacidad** (15–25%) a deuda y mejora continua

### Métricas e indicadores

| Métrica | Qué indica | Objetivo saludable |
|---------|------------|---------------------|
| **Technical Debt Ratio (TDR)** | `(Esfuerzo remediación / Esfuerzo desarrollo) × 100%` | < 5% (SonarQube) |
| **Code coverage** | % código cubierto por tests automatizados | > 80% (crítico > 90%) |
| **Cyclomatic complexity** | Complejidad por método/clase | < 10 método, < 50 clase |
| **Duplicated lines** | % líneas duplicadas | < 3% |
| **Dependency freshness** | % dependencias en versión actual / con CVE | 0 CVE críticos, > 90% actualizadas |
| **Cycle time / Lead time** | Tiempo desde commit a producción | Tendencia decreciente |
| **Change failure rate** | % deployments que causan incidente | < 15% (elite < 5%) |
| **MTTR** | Tiempo medio para recuperar incidente | < 1 hora (elite < 15 min) |
| **Architecture violations** | # violaciones de reglas (ciclos, capas, dependencias) | 0 críticas, tendencia 0 |

## Ejemplo

**Contexto**: Equipo de 6 desarrolladores, producto SaaS B2B, 3 años de vida, 2 releases/mes. Acumulan deuda en el módulo de **Facturación**.

**Registro de deuda (extracto)**:

| ID | Tipo | Descripción | Origen | Impacto | Esfuerzo (días) | Prioridad |
|----|------|-------------|--------|---------|-----------------|-----------|
| TD-001 | Arquitectura | `BillingService` acoplado a `Stripe SDK` directamente (sin interfaz) | Deliberada-prudente (MVP 2021) | Cambiar PSP = 3 semanas; testing imposible sin Stripe real | 8 | Alta |
| TD-002 | Código | `InvoiceCalculator`: 1 método de 350 líneas, complejidad 45 | Inadvertida-imprudente (crecimiento orgánico) | Bugs recurrentes en redondeos/impuestos; miedo a tocar | 12 | Alta |
| TD-003 | Pruebas | 0% tests de integración para facturación; solo unitarios con mocks frágiles | Deliberada-imprudente ("sin tiempo") | Regressiones en producción cada release | 10 | Media |
| TD-004 | Infra | Jenkins job de deploy manual; sin rollback automático | Heredada | Deploy = 45 min, rollback = 2 horas, miedo a viernes | 5 | Media |
| TD-005 | Documentación | Sin ADR para decisión de "monolito modular vs microservicios" | Inadvertida | Nuevos devs proponen microservicios sin contexto | 1 | Baja |

**Plan de pago (sprint actual + próximos 2)**:

1. **Sprint 1 (Quick wins)**: TD-005 (escribir ADR, 1 día) + TD-004 (migrar a GitHub Actions con rollback, 5 días) → **6 días**
2. **Sprint 2 (Alto impacto)**: TD-001 (introducir `PaymentGateway` interface + `StripeAdapter`, tests de contrato, 8 días) → **8 días**
3. **Sprint 3-4 (Refactoring mayor)**: TD-002 (extraer `TaxCalculator`, `RoundingStrategy`, `DiscountEngine` con TDD, 12 días) + TD-003 (tests de integración con Testcontainers + Stripe mock server, 10 días) → **22 días** (paralelizable en 2 devs)

**Resultado esperado**: Módulo testeado, desacoplado de PSP, deploy automatizado, conocimiento explícito. Velocidad de features de facturación +40%, 0 regresiones en 3 releases.

## Límites y confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Deuda técnica = código malo** | La deuda *puede* ser código malo, pero también decisiones arquitectónicas conscientes, falta de tests, docs, infra, conocimiento. No todo código malo es deuda (puede ser legacy sin deuda activa). |
| **Toda deuda es mala** | Deuda **deliberada y prudente** es una herramienta de gestión de riesgo y time-to-market. El problema es la deuda **imprudente** o **no gestionada**. |
| **Deuda técnica = solo código** | Taxonomía incluye 9+ tipos (arquitectura, pruebas, docs, infra, requisitos, proceso, conocimiento). Ignorar los no-código deja ciegas las mayores fuentes de fricción. |
| **Refactoring = pagar deuda** | Refactoring *es* una forma de pagar deuda de código/diseño. Pero pagar deuda arquitectónica puede requerir *re-architecture* (Strangler Fig, rewrite), no solo refactoring local. |
| **SonarQube "Technical Debt" = deuda técnica real** | La métrica de SonarQube estima coste de remediación de *code smells* basándose en reglas heurísticas. No captura deuda de arquitectura, pruebas, docs, infra, conocimiento. Es un **proxy parcial**. |
| **Pagar toda la deuda de golpe** | Inviable y arriesgado (big bang rewrite). La gestión efectiva es **incremental, priorizada y continua** (Boy Scout Rule + sprints dedicados + proyectos estratégicos). |
| **Deuda técnica = responsabilidad solo de devs** | La deuda nace de decisiones de *negocio* (plazos, scope), *producto* (requisitos cambiantes), *gestión* (capacidad, priorización). Su gestión es **responsabilidad compartida**. |

## Visualización

```mermaid
flowchart TD
    subgraph Origen[Origen de la deuda]
        D1[Presión de plazo]
        D2[Falta competencia]
        D3[Ausencia gobernanza]
        D4[Cambios requisitos]
        D5[Deuda heredada]
    end

    subgraph Tipos[Tipos de deuda]
        T1[Código]
        T2[Diseño]
        T3[Arquitectura]
        T4[Pruebas]
        T5[Documentación]
        T6[Infraestructura]
        T7[Requisitos]
        T8[Proceso]
        T9[Conocimiento]
    end

    subgraph Intereses[Intereses / Consecuencias]
        I1[Velocidad ↓]
        I2[Defectos ↑]
        I3[Escalabilidad ↓]
        I4[Seguridad ↓]
        I5[Onboarding ↑]
        I6[Coste cambio ↑]
        I7[Moraleja ↓]
    end

    subgraph Gestion[Gestión continua]
        G1[Visibilizar\nRegistro + Métricas]
        G2[Cuantificar\nTDR + DORA + WSJF]
        G3[Priorizar\nImpacto / Esfuerzo]
        G4[Pagar\nRefactoring / Strangler / Rewrite]
        G5[Prevenir\nDoD + Gates + ADR + %capacidad]
    end

    Origen --> Tipos
    Tipos --> Intereses
    Intereses --> Gestion
    Gestion -->|Reduce| Tipos
    Gestion -->|Previene| Origen

    style G1 fill:#e8f5e9,stroke:#2e7d32
    style G2 fill:#e8f5e9,stroke:#2e7d32
    style G3 fill:#e8f5e9,stroke:#2e7d32
    style G4 fill:#e8f5e9,stroke:#2e7d32
    style G5 fill:#e8f5e9,stroke:#2e7d32
```

**Ciclo virtuoso**: Visibilizar → Cuantificar → Priorizar → Pagar → Prevenir → (vuelve a Visibilizar con menos deuda).

## Enlaces
- [[Decisiones arquitectónicas y ADR]]
- [[Monolitos y sistemas distribuidos]]
- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Calidad del software]]
- [[Refactorización]]
- [[Evolución y mantenimiento del software]]
- [[Atributos de calidad y restricciones]]
- [[Priorización y trazabilidad]]
- [[Gestión de riesgos]]
- [[Revisión de código]] — es el punto donde la deuda puede detectarse al introducirse.
- [[Mantenimiento, modernización y evolución del software]] — la deuda acumulada se paga con prácticas de modernización.
- [[Cobertura y límites de las métricas]] — las métricas ayudan a localizar deuda, pero no sustituyen el juicio técnico.
