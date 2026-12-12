---
tipo: source
ambitos:
  - requisitos
  - metodologias
  - metodologias
estado: draft
---

# Cohn - User Stories Applied (2004)

**Referencia completa**: Cohn, M. (2004). *User Stories Applied: For Agile Software Development*. Addison-Wesley Professional. (ISBN: 978-0321205681)

**Autor**: Mike Cohn (fundador de Mountain Goat Software, co-fundador Scrum Alliance, autor de *Agile Estimating and Planning*, *Succeeding with Agile*)

**Año**: 2004 (reimpresiones 2005, 2006; sigue siendo referencia canónica)

**Alcance**: Libro definitivo sobre **historias de usuario** (*user stories*) como técnica principal de expresión y gestión de requisitos en desarrollo ágil. Define el formato, ciclo de vida, técnicas de estimación, priorización y relación con *backlog*, *sprint planning* y *definition of done*.

## Contenido principal

### 1. Qué es una historia de usuario

> *"Una historia de usuario es una descripción breve y sencilla de una funcionalidad contada desde la perspectiva de la persona que desea la nueva capacidad, normalmente un usuario o cliente del sistema."*

**Formato canónico (Connextra template):**

```
Como <tipo de usuario>
Quiero <qué acción/funcionalidad>
Para <qué beneficio/valor>
```

**Ejemplo:**
```
Como comprador frecuente
Quiero guardar mi tarjeta de crédito de forma segura
Para no tener que introducirla en cada compra
```

### 2. Las 3 C de la historia de usuario (Ron Jeffries)

| C | Nombre | Descripción |
|---|--------|-------------|
| **Card** (Tarjeta) | Soporte físico/digital | La historia cabe en una tarjeta (índice). Es un *recordatorio* de una conversación, no una especificación completa. |
| **Conversation** (Conversación) | Diálogo continuo | El valor real está en la conversación entre *Product Owner*, equipo y *stakeholders*. Aclara detalles, descubre边界, negocia *scope*. |
| **Confirmation** (Confirmación) | *Acceptance Criteria* | Criterios de aceptación escritos (dados/when/then o checklist) que definen "Done" y permiten testing automático. |

### 3. INVEST — Criterios de una buena historia (Bill Wake)

| Letra | Criterio | Qué significa |
|-------|----------|---------------|
| **I** | **Independent** (Independiente) | Mínima dependencia con otras historias; permite priorizar y planificar libremente |
| **N** | **Negotiable** (Negociable) | No es un contrato fijo; los detalles se negocian en la conversación |
| **V** | **Valuable** (Valiosa) | Aporta valor al usuario/cliente (no solo valor técnico) |
| **E** | **Estimable** (Estimable) | El equipo puede estimar esfuerzo (si no, *spike* o dividir) |
| **S** | **Small** (Pequeña) | Cabe en un sprint (idealmente 1-3 días de trabajo) |
| **T** | **Testable** (Testable) | Criterios de aceptación claros, automatizables |

> **Regla**: Si una historia no cumple INVEST → **dividir** (splitting) o **refinar**.

### 4. Técnicas de división de historias (Story Splitting)

| Patrón | Cuándo aplicar | Ejemplo |
|--------|----------------|---------|
| **Por flujo de trabajo (workflow steps)** | Pasos secuenciales | "Comprar" → "Añadir al carrito", "Revisar carrito", "Pagar", "Confirmar" |
| **Por reglas de negocio** | Variaciones de lógica | "Descuento" → "Descuento volumen", "Descuento fidelidad", "Descuento cupón" |
| **Por datos de entrada/salida** | Tipos de datos distintos | "Subir archivo" → "Imagen", "PDF", "CSV", "Excel" |
| **Por plataforma/interface** | Canales distintos | "Notificación" → "Email", "Push", "SMS", "In-app" |
| **Por *happy path* vs *edge cases*** | Caso principal vs excepciones | "Login" → "Happy path", "Contraseña olvidada", "Cuenta bloqueada", "MFA" |
| **Por operaciones CRUD** | Entidad con ciclo de vida | "Gestionar usuarios" → "Crear", "Leer", "Actualizar", "Borrar" |

### 5. Ciclo de vida de una historia

```mermaid
flowchart LR
    A[Idea / Necesidad] --> B[Escritura inicial\n(PO + Stakeholders)]
    B --> C[Refinamiento / Grooming\n(Equipo + PO)\nINVEST, splitting, ACs]
    C --> D[Estimación\n(Planning Poker,\nStory Points)]
    D --> E[Priorización en Backlog\n(WSJF, MoSCoW, ROI)]
    E --> F[Sprint Planning\n(Compromiso del equipo)]
    F --> G[Desarrollo + Testing\n(Conversation continua)]
    G --> H[Revisión / Demo\n(Confirmation: ACs pass)]
    H --> I[Done\n(Incremento potencialmente entregable)]
    I -.->|Feedback| A
```

### 6. Historias vs Casos de uso vs Requisitos tradicionales

| Aspecto | Historias de usuario | Casos de uso (Cockburn) | Requisitos IEEE 830 (SRS) |
|---------|---------------------|------------------------|---------------------------|
| **Granularidad** | Pequeña (1-3 días) | Media (caso de uso completo) | Variable (función individual) |
| **Formato** | Narrativa + ACs | Actores, pre/post, flujo principal/alternativos | "El sistema shall..." |
| **Foco** | Valor usuario + conversación | Interacción actor-sistema + flujos | Especificación contractual |
| **Cambio** | Bienvenido, barato | Moderado (revisar flujos) | Costoso (change control) |
| **Testing** | ACs = tests automatizados | Escenarios = casos de prueba | Trazabilidad requisito-test |
| **Contexto** | Ágil, iterativo, *emergent* | Iterativo/RUP, mixto | Predictivo, contractual |

> **Complementarias, no excluyentes**: Muchos proyectos usan *historias* para backlog ágil + *casos de uso* para flujos complejos + *SRS ligero* para trazabilidad contractual.

### 7. Estimación y priorización (contexto Cohn)

- **Story Points**: Estimación relativa de esfuerzo (complejidad + incertidumbre + volumen), no tiempo. Secuencia Fibonacci: 1, 2, 3, 5, 8, 13, 21...
- **Planning Poker**: Técnica consenso para estimar en equipo (evita anclaje).
- **Velocity**: *Story points* completados por sprint (media móvil 3-5 sprints).
- **Priorización**: **WSJF** (Weighted Shortest Job First) = (Valor negocio + Reducción riesgo + Habilitación) / Tamaño. Alternativas: MoSCoW, Kano, ROI, *Cost of Delay*.

### 8. *Epics*, *Themes* e *Initiatives* (jerarquía)

| Nivel | Descripción | Horizonte |
|-------|-------------|-----------|
| **Initiative** | Objetivo estratégico mayor (OKR) | 6-18 meses |
| **Epic** | Historia grande que no cabe en sprint; se divide en historias | 1-3 meses |
| **Theme** | Agrupación de historias por área/funcionalidad | Variable |
| **Story** | Unidad de trabajo en sprint (INVEST) | 1-3 días |
| **Task** | Desglose técnico interno de la historia | Horas |

### 9. Errores frecuentes (anti-patrones)

| Anti-patrón | Problema | Solución |
|-------------|----------|----------|
| **"Como desarrollador quiero refactorizar..."** | No es valor de usuario | Reformular desde usuario o mover a *technical debt backlog* |
| **Historias gigantes (epics en sprint)** | No caben, bloquean flow | Dividir (INVEST) *antes* de Sprint Planning |
| **ACs vagos ("rápido", "fácil de usar")** | No testables, subjetivos | ACs *Given/When/Then* o checklist medible |
| **Sin conversación** | Suposiciones, rework | *Refinement* obligatorio + *Three Amigos* (PO, Dev, QA) |
| **Historias técnicas sin valor** | Invisibles para PO | Expresar como *enabler* con valor: "Para que el equipo pueda entregar X más rápido..." |

## Relación con otros marcos

| Marco / Estándar | Relación |
|------------------|----------|
| **Scrum** | *Product Backlog Items* = historias (o *PBIs*); *Definition of Ready* ≈ INVEST |
| **SAFe** | *Features* ≈ Epics; *Stories* = historias de equipo; WSJF nativo |
| **Kanban** | Historias = *work items*; WIP limits en columnas; *flow efficiency* |
| **IEEE 830 / SRS** | Historias + ACs + trazabilidad ≈ SRS ligero *living* |
| **BDD / Cucumber** | ACs en *Gherkin* (Given/When/Then) → tests automatizados ejecutables |
| **Impact Mapping** | Historias derivan de *Impactos* → *Actores* → *Entregables* |

## Uso en esta biblioteca

- Base para: *Historias de usuario y casos de uso*, *Priorización y trazabilidad*, *Descubrimiento, análisis y especificación de requisitos*, *Definición de Listo y Hecho*
- Vocabulario: *INVEST*, *3 C*, *Story Splitting*, *Planning Poker*, *Velocity*, *WSJF*, *Epic/Theme/Story*, *Acceptance Criteria*, *Given/When/Then*
- Métricas: *Story points*, *velocity*, *cycle time*, *lead time*, *defect escape rate*

## Enlaces

- [[Historias de usuario y casos de uso]]
- [[Priorización y trazabilidad]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Definition of Done y Quality Gates]]
- [[Estimación, planificación y priorización]]