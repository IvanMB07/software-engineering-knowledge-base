---
tipo: practice
ambitos:
  - requisitos
  - metodologias
  - analisis
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Cockburn - Writing Effective Use Cases (2000)]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
---


# Historias de usuario y casos de uso

Las **historias de usuario** (*user stories*) y los **casos de uso** (*use cases*) son dos técnicas ampliamente utilizadas para expresar requisitos funcionales desde la perspectiva del usuario. Las **historias** son ligeras, conversacionales y optimizadas para priorización y entrega incremental en contextos ágiles. Los **casos de uso** son estructurados, completos en flujos y alternativas, y optimizados para trazabilidad, validación formal y flujos complejos.

La idea central es que **no son excluyentes**: se complementan. Historias para *backlog management* y planificación ágil; casos de uso para *flujos complejos*, *reglas de negocio* y *trazabilidad contractual*. La elección depende de granularidad, criticidad, regulación y cultura del equipo.

## Objetivo

- Capturar **qué necesita el usuario** (no *cómo* se implementa)
- Permitir **priorización por valor** (historias) y **análisis completo de flujos** (casos de uso)
- Servir como **base para testing** (ACs en historias, escenarios en casos de uso)
- Habilitar trazabilidad hacia diseño, código y pruebas con una profundidad proporcional al riesgo, la criticidad y las obligaciones aplicables

## Cuándo aplicarla

| Situación | Técnica principal | Complemento |
|-----------|-------------------|-------------|
| **Backlog ágil (Scrum/Kanban/SAFe)** | Historias de usuario (INVEST) | Casos de uso para *epics* complejos |
| **Flujos complejos** (checkout, onboarding, renovación) | Caso de uso *Sea Level* (Cockburn) | Historias por escenario/alternativa |
| **Proyectos regulados / contractuales** | Casos de uso + SRS (ISO/IEC/IEEE 29148) | Historias para *sprint backlog* interno |
| **Descubrimiento temprano** | *User Story Mapping*, *Impact Mapping* | *Actor-Goal List* (Cockburn) |
| **Validación con usuarios** | Prototipos + Historias (conversación) | Casos de uso como *test scripts* base |
| **Migración legacy** | Casos de uso (ingeniería reversa) | Historias para reescritura incremental |

## Cómo aplicarla

### 1. Historias de usuario — Formato, INVEST, 3 C, Splitting

#### Formato canónico (Connextra)
```
Como <rol/actor>
Quiero <acción/funcionalidad>
Para <beneficio/valor>
```

#### Criterios INVEST (Bill Wake) — Checklist por historia
| Criterio | Pregunta de validación | Acción si falla |
|----------|------------------------|-----------------|
| **Independent** | ¿Puede desarrollarse y entregarse sola? | Dividir o agrupar |
| **Negotiable** | ¿Los detalles son flexibles (conversación)? | Simplificar tarjeta, mover detalle a ACs |
| **Valuable** | ¿Aporta valor al usuario/cliente? | Reformular desde usuario o mover a *tech debt* |
| **Estimable** | ¿Equipo puede estimar esfuerzo? | *Spike* técnico o dividir |
| **Small** | ¿Cabe en 1 sprint (idealmente 1-3 días)? | Dividir (ver patrones abajo) |
| **Testable** | ¿ACs son claros, medibles, automatizables? | Reescribir ACs en *Given/When/Then* |

#### Las 3 C (Ron Jeffries)
| C | Qué es | Práctica |
|---|--------|----------|
| **Card** | Tarjeta física/digital (recordatorio) | Título + ID + estimación en tablero |
| **Conversation** | Diálogo PO-Equipo-Stakeholders | *Refinement*, *Three Amigos*, *Example Mapping* |
| **Confirmation** | Criterios de Aceptación (ACs) | *Given/When/Then* o checklist ejecutable |

#### Patrones de división (Story Splitting) — Cohn + práctica

| Patrón | Cuándo | Ejemplo: "Comprar producto" |
|--------|--------|----------------------------|
| **Workflow steps** | Pasos secuenciales | Añadir carrito → Revisar → Pagar → Confirmar |
| **Business rules** | Variaciones lógicas | Descuento volumen / fidelidad / cupón / empleado |
| **Data variations** | Tipos entrada/salida | Pago: Tarjeta / Transferencia / PayPal / Bizum |
| **CRUD operations** | Ciclo vida entidad | Crear pedido / Ver pedido / Modificar / Cancelar |
| **Happy path vs Edge cases** | Principal vs excepciones | Happy path / Tarjeta rechazada / Stock agotado / Timeout |
| **Platform/Channel** | Canales distintos | Web / Mobile App / API / POS tienda |

> **Regla**: Dividir *antes* de Sprint Planning. Historia > 8 SP → candidata a división.

### 2. Casos de uso — Estructura Cockburn, Sea Level, Extensiones

#### Nivel recomendado: **Sea Level** (nivel de usuario)
- Objetivo observable de valor para el actor
- Cabe en una iteración (3-12 pasos flujo principal)
- 1 caso de uso = 1 objetivo de usuario = varios escenarios

#### Plantilla estándar (Cockburn)

```
Caso de uso: <Verbo + Objeto + Contexto>  (ej: "Calcular prima renovación")
Ámbito: <Sistema / Subsistema>
Nivel: Sea Level
Actor principal: <Rol que inicia>
Stakeholders: <Lista con intereses>
Precondiciones: <Estado sistema antes>
Gatillo: <Evento que inicia>
Garantía éxito: <Estado tras flujo principal>
Garantía mínima: <Estado si falla>

--- Flujo principal (Happy Path) ---
1. Actor hace X
2. Sistema responde Y
3. Actor hace Z
... (3-12 pasos)

--- Extensiones ---
2a. Si Y falla (excepción) → Sistema muestra error → Actor corrige → Volver 2
3a. Si Z inválido (alternativa) → Sistema rechaza → Actor notificado → Fin
...

--- Reglas de negocio / Datos ---
- Regla: Prima mínima 50€
- Dato: Vencimiento ≤ 30 días
```

#### Tipos de extensiones (clave para completitud)
| Tipo | Notación | Ejemplo |
|------|----------|---------|
| **Alternativa** | `3a.` (en paso 3) | "Pagar con tarjeta" vs "Pagar con transferencia" |
| **Excepción** | `3*` (global) o `3b.` | "Tarjeta rechazada", "Timeout pasarela", "BD caída" |
| **Regla de negocio** | Sección aparte | "Prima ≥ 50€", "Edad ≤ 75 años" |

#### Actor-Goal List (descubrimiento previo)
| Actor | Objetivo (Meta) | Caso de uso Sea Level resultante |
|-------|-----------------|----------------------------------|
| Cliente | Renovar póliza | Renovar póliza |
| Actuario | Calcular prima | Calcular prima renovación |
| Sistema pagos | Cobrar prima | Procesar pago renovación |
| Asesoría | Recibir datos | Exportar datos fiscales |

### 3. Relación Historias ↔ Casos de uso (Mapeo práctico)

| Caso de uso (Sea Level) | Escenarios → Historias de usuario |
|-------------------------|-----------------------------------|
| **Renovar póliza** (flujo principal) | HU-001: Como cliente, quiero renovar mi póliza con un clic, para no perder cobertura |
| **Extensión 2a: Pago fallido** | HU-002: Como cliente, quiero reintentar pago con otra tarjeta, para completar renovación |
| **Extensión 3a: Vencimiento cercano** | HU-003: Como cliente, quiero recibir aviso 30 días antes, para decidir renovación |
| **Regla: Prima mínima** | HU-004: Como actuario, quiero validar prima ≥ 50€, para cumplir normativa |

> **Trazabilidad**: Caso de uso UC-12 → Historias HU-001..004 → ACs → Tests → Código

### 4. Criterios de Aceptación (ACs) — Puente hacia testing

#### Formato *Given/When/Then* (Gherkin / BDD)
```
Dado que el cliente tiene una póliza VIGENTE venciendo en 15 días
Cuando el cliente pulsa "Renovar" y paga con tarjeta válida
Entonces la póliza se renueva con nueva vigencia
Y se genera recibo PDF
Y se envía email de confirmación
```

#### Checklist ACs (alternativa ligera)
- [ ] Póliza renovada en BD con nueva fecha fin
- [ ] Recibo PDF generado y accesible en portal
- [ ] Email confirmación enviado (< 2 min)
- [ ] Prima calculada según motor actual (test contrato)
- [ ] Evento `PolicyRenewed` publicado en Kafka

### 5. Flujo de trabajo integrado (Discovery → Refinement → Sprint)

```mermaid
flowchart TD
    A["Problema / Necesidad<br/>(Oportunidad)"] --> B["Actor-Goal List<br/>(Cockburn) / Impact Mapping"]
    B --> C{¿Flujo complejo\n/múltiples alternativas?}
    C -->|Sí| D[Caso de uso Sea Level\nFlujo principal + Extensiones]
    C -->|No| E[Historia de usuario\nFormato INVEST]
    D --> F[Dividir en Historias\npor escenario/regla]
    E --> G[Refinamiento / Three Amigos\nACs en Given/When/Then]
    F --> G
    G --> H[Estimación Planning Poker\nStory Points]
    H --> I[Priorización WSJF/MoSCoW\nBacklog ordenado]
    I --> J[Sprint Planning\nCompromiso equipo]
    J --> K[Desarrollo + Testing\nBDD: ACs → Tests automatizados]
    K --> L[Definition of Done\nTrazabilidad: HU ↔ AC ↔ Test ↔ Código]
    L --> M[Sprint Review\nValidación Stakeholder]
    M --> N{¿Feedback /\nCambio?}
    N -->|Sí| B
    N -->|No| O[Incremento Done]
```

### 6. Herramientas y plantillas

| Necesidad | Herramientas | Plantillas |
|-----------|--------------|------------|
| **Backlog + Historias** | Jira, Azure Boards, GitHub Projects, GitLab, Clubhouse | *User Story* + *ACs* (Gherkin/checklist) + *Story Points* |
| **User Story Mapping** | Miro, Mural, FigJam, StoriesOnBoard, CardBoard | *Backbone* (Actividades) → *Steps* (Historias) → *Releases* |
| **Casos de uso** | Enterprise Architect, Visual Paradigm, StarUML, PlantUML, Word/Confluence | Plantilla Cockburn (Sea Level) |
| **BDD / Living Docs** | Cucumber (JS/Java/Ruby), SpecFlow (.NET), Behat (PHP), JBehave | *Feature files* (`.feature`) + *Step definitions* |
| **Trazabilidad** | Jira *Issue Links*, Azure DevOps *Traceability*, ReqView, Polarion | Matriz Req ↔ HU ↔ Test ↔ Código |

## Señales de que funciona

| Señal | Indicador |
|-------|-----------|
| **Conversaciones ricas** | *Three Amigos* antes de cada sprint; < 20% historias vuelven a *refinement* |
| **ACs testables** | 100% ACs en *Given/When/Then* o checklist medible; 0 ACs subjetivos ("rápido", "intuitivo") |
| **Trazabilidad viva** | HU ↔ Caso de uso ↔ AC ↔ Test automatizado ↔ Commit visible en tablero |
| **División efectiva** | Historias > 8 SP raras; *Story splitting* rutinario en *refinement* |
| **Validación real** | *Sprint Review* con usuarios reales; feedback incorporado al backlog en < 1 sprint |

## Enlaces

- [[MOC - Requisitos]]
- [[Problema, necesidad y oportunidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Priorización y trazabilidad]]
- [[Validación de requisitos]]
- [[Producto, alcance y valor]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO/IEC/IEEE 29148 - Especificación de requisitos de software]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Definition of Done y Quality Gates]]
- [[acuerdo de preparación del backlog (si el equipo lo utiliza)]]
- [[BDD y Specification by Example]]