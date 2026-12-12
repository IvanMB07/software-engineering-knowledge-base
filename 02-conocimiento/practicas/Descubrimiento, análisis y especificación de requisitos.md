---
tipo: practice
ambitos:
  - requisitos
  - gestion
  - metodologias
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 830 - EspecificaciÃ³n de requisitos de software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
aliases:
  - "User Story Mapping"
  - "Behavior Driven Development (BDD)"
  - "Consumer-Driven Contracts"
---


# Descubrimiento, análisis y especificación de requisitos

El **descubrimiento** (elicitation) es el proceso de identificar, entender y validar las necesidades de los stakeholders. El **análisis** es la transformación de esas necesidades en requisitos estructurados, priorizados y libres de ambigüedad. La **especificación** es la documentación formal, verificable y trazable de esos requisitos.

La idea central es que **los requisitos no se "recogen" como frutos de un árbol, se "descubren" mediante investigación activa, se "analizan" mediante modelado riguroso y se "especifican" mediante escritura precisa**. Saltar cualquiera de estas tres fases produce requisitos incompletos, ambiguos o incorrectos —la causa raíz más común de proyectos fallidos.

## Proceso integral: fases y entregables

```mermaid
flowchart TD
    subgraph F1[1. Descubrimiento\nElicitation]
        F1A[Identificar stakeholders]
        F1B[Técnicas de elicitation]
        F1C[Entender contexto, dominio, dolor]
        F1D[Validar problema/necesidad]
    end
    
    subgraph F2[2. Análisis]
        F2A[Clasificar y categorizar]
        F2B[Modelar: casos de uso, flujos, datos, reglas]
        F2C[Detectar conflictos, gaps, ambigüedades]
        F2D[Priorizar: MoSCoW, WSJF, Kano]
        F2E[Definir criterios de aceptación]
    end
    
    subgraph F3[3. Especificación]
        F3A[Redactar SRS / Backlog estructurado]
        F3B[Escribir RF testeables + RNF medibles]
        F3C[Establecer trazabilidad bidireccional]
        F3D[Revisión formal / Inspección]
        F3E[Baseline + Control de cambios]
    end
    
    F1 --> F2 --> F3
    F3 -.->|Feedback / Cambios| F1
```

## 1. Descubrimiento (Elicitation)

### Técnicas principales (selección por contexto)

| Técnica | Qué descubre | Stakeholders ideales | Tiempo | Sesgo típico |
|---------|--------------|---------------------|--------|--------------|
| **Entrevistas semiestructuradas** | Necesidades, contexto, lenguaje, "por qué" | Patrocinadores, expertos dominio, usuarios clave | 45-60 min | Entrevistador, recuerdo |
| **Observación / Shadowing** | Workarounds, dolor real, flujo real | Usuarios operativos, soporte | 2-4h c/u | Observador (Hawthorne) |
| **Talleres colaborativos (Event Storming, Impact Mapping, User Story Mapping)** | Consenso, visión compartida, scope, dependencias | Grupo mixto (negocio + tech) | 2-4h | Dominancia vocal, groupthink |
| **Análisis de datos / logs / tickets** | Patrones reales, frecuencia, errores, workarounds | Usuarios pasivos, soporte, analytics | Continuo | Solo lo que se registra |
| **Prototipado / Wizard of Oz / MVP** | Validación necesidad, usabilidad, vocabulario | Usuarios finales | 1-2 sem | Sesgo de confirmación |
| **Análisis competitivo / benchmark** | Referencias, gaps, estándares mercado | Patrocinadores, producto | 1-2 sem | Copiar sin entender contexto |
| **Análisis documental (contratos, leyes, RFPs)** | Restricciones duras, criterios aceptación | Legal, compliance, patrocinadores | Inicio | Interpretación legalista |

### Principios de elicitation efectiva

| Principio | Práctica |
|-----------|----------|
| **Ir donde está el trabajo** | Observar en contexto real, no en sala de reuniones |
| **Preguntar "por qué" 5 veces** | Llegar a la causa raíz, no al síntoma |
| **Separar problema de solución** | "¿Qué necesita lograr?" vs "¿Qué pantalla quiere?" |
| **Validar con datos** | "¿Cuántas veces/semana? ¿Cuánto cuesta? ¿Qué % error?" |
| **Incluir stakeholders silenciosos** | Soporte, ops, seguridad, mantenimiento, futuro equipo |
| **Documentar *in situ*** | Notas, fotos, grabaciones (con permiso), sketches |

## 2. Análisis

### Actividades core del análisis

| Actividad | Entrada | Salida | Técnicas |
|-----------|---------|--------|----------|
| **Clasificación** | Necesidades brutas | RF / RNF clasificados, priorizados | MoSCoW, WSJF, Kano, $100 test |
| **Modelado de casos de uso** | Necesidades usuario | Diagramas casos de uso, User Stories, Acceptance Criteria | UML UC, User Story Mapping |
| **Modelado de dominio** | Conceptos negocio | Diagrama clases, glosario, reglas negocio | DDD (Entidades, VOs, Agregados), ERD |
| **Modelado de flujo / proceso** | Operaciones | BPMN, Diagramas de secuencia, flujos datos | Event Storming, BPMN, DFD |
| **Análisis de reglas de negocio** | Reglas, cálculos, validaciones | Tabla de decisiones, Decision Model (DMN) | Decision Tables, Decision Trees |
| **Detección de conflictos** | Requisitos brutos | Lista conflictos, gaps, duplicados | Matriz trazabilidad, revisiones cruzadas |
| **Análisis de factibilidad** | Requisitos priorizados | Estimación esfuerzo, riesgo, dependencias | Planning Poker, T-shirt sizing, Spike |

### Priorización: frameworks

| Framework | Fórmula / Lógica | Mejor para |
|-----------|------------------|------------|
| **MoSCoW** | Must / Should / Could / Won't | Comunicación simple, stakeholders no técnicos |
| **WSJF (SAFe)** | (Valor + Reducción riesgo + Habilitación) / Esfuerzo | Equipos ágiles a escala, portfolio |
| **Kano Model** | Básicas / Lineales / Delighters / Indiferentes / Inversas | Producto de usuario final, innovación |
| **$100 Test** | Stakeholders distribuyen $100 entre features | Grupos grandes, consenso rápido |
| **RICE / ICE** | (Reach × Impact × Confidence) / Effort | Product-led growth, growth teams |
| **Cost of Delay** | Coste de no tenerlo ahora | Decisiones económicas, portfolio |

### Criterios de aceptación (Definition of Ready para requisitos)

| Criterio | Pregunta de validación |
|----------|------------------------|
| **Independiente** | ¿Se puede implementar y testear aislado? |
| **Negociable** | ¿Detalles abiertos a negociación con devs? |
| **Valioso** | ¿Aporta valor a stakeholder identificado? |
| **Estimable** | ¿Equipo puede estimar esfuerzo razonablemente? |
| **Pequeño** | ¿Cabe en un sprint (o se puede dividir)? |
| **Testeable** | ¿Criterio de aceptación binario (pasa/no pasa)? |

## 3. Especificación

### Estructura de especificación (basada en IEEE 830)

| Sección | Contenido | Formato |
|---------|-----------|---------|
| **1. Introducción** | Propósito, alcance, definiciones, referencias, visión general | Texto + referencias |
| **2. Descripción general** | Perspectiva producto, funciones, usuarios, restricciones, supuestos | Texto + diagramas contexto |
| **3. Requisitos específicos** | **3.1 RF** (casos de uso, reglas, flujos) + **3.2 RNF** (SLOs tabla) | Tablas + Gherkin + Métricas |
| **4. Interfaces** | Usuario, hardware, software, comunicaciones | OpenAPI, AsyncAPI, UI mockups |
| **5. Requisitos de datos** | Entidades, volumetría, retención, integridad | ERD, Data Dictionary |
| **Apéndices** | Glosario, trazabilidad, historial cambios | Tablas apéndice |

### Escribir requisitos testeables (Gherkin para RF, SLO para RNF)

#### Requisito funcional (Gherkin)

```gherkin
# RF-CONC-002: Conciliación automática
Funcionalidad: Conciliación bancaria automática

  Escenario: Conciliación exitosa por importe y fecha exactos
    Dado un extracto bancario con movimiento de 121.00€ el 2026-01-15
    Y una factura pendiente de 121.00€ con fecha 2026-01-14
    Cuando se ejecuta el proceso de conciliación automática
    Entonces la factura queda marcada como CONCILIADA
    Y se crea el asiento contable correspondiente
    Y se emite evento OrderReconciled

  Escenario: Tolerancia de ±2 días y ±0.01€
    Dado un extracto con 121.01€ el 2026-01-16
    Y una factura de 121.00€ el 2026-01-14
    Cuando se ejecuta conciliación
    Entonces la factura se sugiere como match manual
    Y NO se concilia automáticamente
```

#### Requisito no funcional (SLO medible)

| ID | Atributo | Métrica | Umbral | Verificación |
|----|----------|---------|----------|--------------|
| RNF-CONC-001 | Rendimiento | Latencia P95 importar 10k líneas | < 30s | Load test Gatling CI |
| RNF-CONC-002 | Fiabilidad | Disponibilidad servicio conciliación | 99.9% mensual | Synthetic monitoring 24/7 |
| RNF-CONC-003 | Precisión | Tasa match automático correcto | ≥ 99.5% | Validación vs dataset real mensual |

### Trazabilidad bidireccional (matriz)

| Origen | RF ID | RNF ID | Código | Test ID | ADR |
|--------|-------|--------|--------|---------|-----|
| Stakeholder: Asesor fiscal | RF-CONC-001 | RNF-CONC-001 | `conciliation-service` | `test_reconciliation_auto.py` | ADR-012 |
| Regulación: PCI-DSS | RF-CONC-004 | RNF-CONC-003 | `payment-gateway` | `test_pci_compliance.py` | ADR-008 |
| Usuario: PYME | RF-CONC-003 | RNF-CONC-005 | `reconciliation-ui` | `cypress_reconcile.cy.js` | — |

### Control de cambios en requisitos

| Actividad | Responsable | Herramienta / Artefacto |
|-----------|-------------|-------------------------|
| **Change Request (CR)** | Stakeholder solicita | Jira/GitHub Issue + template CR |
| **Análisis de impacto** | PO + Arquitecto + Tech Lead | Matriz trazabilidad + estimación |
| **CCB (Change Control Board)** | PO + Arquitecto + Stakeholder clave | Reunión semanal / async + decisión |
| **Actualización SRS / Backlog** | PO | Jira/GitHub + Git (historial) |
| **Comunicación** | PM | Release notes, changelog, notificación stakeholders |
| **Verificación post-cambio** | QA + Dev | Regression suite + deploy canario |

## Técnicas avanzadas de especificación

### 1. Specification by Example / BDD

Colaboración tripartita (Negocio + Dev + QA) para definir **ejemplos concretos** que se convierten en **tests automatizados** y **documentación viva**.

| Fase | Actividad | Participantes |
|------|-----------|---------------|
| **Discovery Workshop** | Explorar reglas, ejemplos, edge cases | PO + Dev + QA (Three Amigos) |
| **Formulación** | Escribir escenarios Gherkin | QA + Dev |
| **Automatización** | Implementar step definitions | Dev + QA |
| **Validación** | Ejecutar en CI, validar con negocio | PO + QA |

### 2. Consumer-Driven Contracts (CDC)

Para APIs / microservicios: el **consumidor** define el contrato (Pact), el **proveedor** lo valida en su CI.

```yaml
# pact/consumer-provider.json
{
  "consumer": "frontend-web",
  "provider": "billing-api",
  "interactions": [
    {
      "description": "Crear factura válida",
      "request": { "method": "POST", "path": "/invoices", "body": { "lines": [...] } },
      "response": { "status": 201, "body": { "invoiceId": "uuid", "total": 121.00 } }
    }
  ]
}
```

### 3. Architecture Decision Records (ADR) para requisitos arquitectónicos

Cuando un requisito (RF o RNF) implica una **decisión arquitectónica irreversible**, se documenta como ADR.

```markdown
# ADR-012: Uso de Event Sourcing para conciliación bancaria

## Contexto
RF-CONC-002 requiere auditoría 100% de operaciones de conciliación.
RNF-CONC-003 exige integridad 100% y trazabilidad completa.

## Decisión
Usar Event Sourcing + CQRS para módulo de conciliación.

## Consecuencias
+ Auditoría 100% nativa (event store inmutable)
+ Replay para debugging / auditoría
+ Rebuild read models para nuevos reportes
- Complejidad eventual consistency
- Curva aprendizaje equipo
- Storage crecimiento lineal

## Estado: Aceptada (2026-01-15)
```

## Validación y revisión de requisitos

### Tipos de revisión

| Tipo | Participantes | Foco | Frecuencia |
|-------|---------------|------|------------|
| **Inspección formal (Fagan)** | Autor, moderador, inspectores (3-5) | Defectos: ambigüedad, inconsistencia, incompletitud, incorrecto | Por baseline / release |
| **Walkthrough** | Autor + stakeholders | Entendimiento común, feedback temprano | Borradores tempranos |
| **Revisión técnica (Peer Review)** | Devs + Arquitecto + QA | Factibilidad, testabilidad, arquitectura | Cada PR / historia |
| **Validación con usuario** | PO + Usuarios reales | "¿Esto resuelve tu problema?" | Cada sprint / release |

### Checklist de calidad de especificación (IEEE 830)

| Cualidad | Pregunta | Cómo verificar |
|----------|----------|---------------|
| **Correcta** | ¿Cada requisito refleja necesidad real? | Rastrear a stakeholder / fuente |
| **No ambigua** | ¿Una sola interpretación posible? | Lectura cruzada, Gherkin, revisión par |
| **Completa** | ¿Cubre todos los casos de uso/flujo? | Matriz trazabilidad + User Story Mapping |
| **Consistente** | ¿Sin contradicciones RF/RNF? | Matriz trazabilidad + revisión cruzada |
| **Verificable** | ¿Test caso binario / SLO medible? | Test case escrito / Métrica + umbral |
| **Modificable** | ¿Cambios localizados, trazables? | Matriz trazabilidad + control cambios |
| **Trazable** | ¿Origen → Requisito → Código → Test? | Matriz trazabilidad bidireccional |

## Trade-offs en el proceso de requisitos

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Especificación upfront completa (Waterfall)** | Claridad contractual, estimación, trazabilidad | Rigidez, feedback tardío, obsolescencia rápida |
| **Especificación just-in-time (Ágil/BDD)** | Feedback temprano, adaptabilidad, menos residuo | Requiere disciplina, puede perder visión global |
| **Especificación híbrida (Upfront arquitectura + JIT features)** | Visión arquitectónica + flexibilidad features | Requiere gobernanza clara de qué es "arquitectónico" |
| **Especificación formal (IEEE 830 SRS)** | Contrato claro, trazabilidad, auditoría | Pesado, lento, documento vivo difícil |
| **Especificación ligera (User Stories + AC + BDD)** | Ágil, viva, ejecutable | Requiere disciplina Three Amigos, puede perder contexto |
| **Especificación por contrato (CDC + OpenAPI)** | Desacoplamiento proveedor/consumidor, CI válido | Overhead tooling, versionado, breaking changes mgmt |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Elicitation = preguntar al usuario qué quiere** | Usuarios saben su *dolor*, no la *solución*. Elicitation = investigación activa, observación, modelado, validación. |
| **Análisis = escribir requisitos** | Análisis = *modelar, estructurar, priorizar, detectar conflictos, validar factibilidad*. Escribir es la *especificación*. |
| **Especificación = documento Word/Confluence** | Especificación = *artefacto vivo* (SRS, Backlog, BDD tests, OpenAPI, ADRs) que evoluciona con el código. |
| **Requisitos = features** | Requisitos = *necesidades + restricciones + criterios de aceptación*. Features = *soluciones* a requisitos. |
| **Trazabilidad = matriz Excel** | Trazabilidad = *bidireccional, automatizada donde posible* (Origen ↔ Requisito ↔ Código ↔ Test ↔ Deploy). |
| **Cambios de requisitos = fracaso** | Cambios = *información nueva*. Proceso de cambio controlado = *madurez*, no fracaso. |

## Ejemplo: proceso completo para módulo de facturación

### 1. Descubrimiento (2 semanas)
- **Entrevistas**: 15 PYMEs, 3 asesores fiscales, 2 PSPs (Stripe, Adyen)
- **Observación**: 5 sesiones shadowing facturación manual
- **Análisis datos**: 10k facturas reales → patrones error, volumetría
- **Taller Event Storming**: 4h con PO, 2 devs, 1 QA, 1 asesor → dominio modelado

### 2. Análisis (1 semana)
- **User Story Mapping**: 3 releases (MVP, Multi-PSP, Conciliación)
- **Modelado dominio**: Entidades (Invoice, Customer, Tax, Payment), Agregados, Eventos
- **Reglas negocio**: Tabla decisiones IVA (21/10/4%), redondeo banker's, series factura
- **Priorización**: MoSCoW + WSJF → MVP = Factura simple + Stripe + PDF + Email

### 3. Especificación (continua, por sprint)
- **Sprint 1**: RF-INV-001 (Crear factura) + RNF-INV-001 (Perf P95<500ms) + AC Gherkin
- **Sprint 2**: RF-INV-002 (Stripe) + RNF-INV-002 (Seguridad PCI) + Tests contrato Pact
- **Sprint 3**: RF-INV-003 (PDF) + RF-INV-004 (Email) + RNF-INV-001 (Usabilidad)
- **Continuo**: Matriz trazabilidad actualizada, ADR para decisiones架构, CR process

### Validación
- **Sprint Review**: Demo a PYMEs reales → feedback → backlog refinement
- **Inspección formal**: Baseline SRS v1.0 (inspección Fagan 4 inspectores)
- **Métricas**: 0 defectos críticos en inspección; 95% AC pasan en primer sprint

## Idea clave

**Descubrir, analizar y especificar requisitos no son fases secuenciales estancas, sino un ciclo continuo de aprendizaje.** La elicitation revela necesidades; el análisis las estructura y prioriza; la especificación las hace precisas y testeables. Pero la **validación temprana y frecuente** con stakeholders reales —prototypes, demos, tests de aceptación— es lo que convierte requisitos en software que resuelve el problema real. La especificación no es un contrato inmutable; es una **hipótesis documentada** que el software valida o refuta en cada entrega.

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[Problema, necesidad y oportunidad]]
- [[Stakeholders y usuarios]]
- [[Requisitos funcionales y no funcionales]]
- [[Atributos de calidad y restricciones]]
- [[Priorización y trazabilidad]]
- [[Historias de usuario y casos de uso]]
- [[Validación de requisitos]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Sistemas, componentes e interfaces]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[User Story Mapping]]
- [[Behavior Driven Development (BDD)]]
- [[Consumer-Driven Contracts]]