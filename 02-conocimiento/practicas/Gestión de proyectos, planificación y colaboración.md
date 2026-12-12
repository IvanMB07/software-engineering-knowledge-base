---
tipo: practice
ambitos: [ia, gestion]
estado: draft
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
---

# Gestión de proyectos, planificación y colaboración

## Objetivo

Planificar, estimar, priorizar y ejecutar el trabajo de software, y hacer que el equipo colabore para entregar valor de forma predecible. Incluye estimación de esfuerzo, planificación de sprints/releases, priorización del backlog, gestión de riesgos y trazabilidad, y colaboración (team charter, seguridad psicológica, pair programming, code review, retrospectivas). La IA ayuda a estimar con datos históricos, predecir riesgos, sugerir priorización, redactar documentación y asistir la comunicación del equipo.

Una mala planificación y colaboración son causas raíz de entregas tardías, sobrepresupuesto, alcance de bajo valor y bajo *bus factor*.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Las entregas sean tardías o sobrepresupuesto por compromisos basados en deseos en vez de datos reales.
- El backlog priorice funcionalidades de bajo valor por falta de criterio de priorización claro.
- Haya incertidumbre alta sin rangos, márgenes de contingencia ni *spikes* que den visibilidad realista.
- El equipo tenga bajo *bus factor*, escasa seguridad psicológica o conocimiento concentrado en pocas personas.
- Sea necesario estimar con mayor precisión y predecir riesgos de plazo, alcance o dependencias.
- La carga administrativa del equipo (actas, resúmenes, documentación de decisiones) reste tiempo a la entrega de valor.

No aplicar la estimación asistida por IA como sustituto del equipo que ejecuta, ni convertir Story Points directamente a horas.

## Cómo aplicarla

### Principios de estimación y planificación

1. **Estimar en unidades relativas, no absolutas:** Story Points (Fibonacci) comparan complejidad, esfuerzo y riesgo, no horas-hombre ([[Cohn - User Stories Applied (2004)]]).
2. **Planificar con incertidumbre:** rangos, *rolling wave planning* (detalle en corto plazo, alto nivel en largo) y margen de contingencia, no estimaciones punto único ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
3. **Quien ejecuta estima:** el equipo que construye da la estimación, no quien gestiona ([[Cohn - User Stories Applied (2004)]]).
4. **Usar velocidad real:** proyecta con Story Points completados por sprint histórico, no capacidad teórica.
5. **No convertir Story Points directamente a horas:** SP mide esfuerzo relativo + complejidad + riesgo.
6. **Definition of Ready:** un ítem entra al sprint solo si cumple criterios mínimos (INVEST, criterios de aceptación claros, estimado).
7. **Re-estimar y re-priorizar continuamente:** el backlog es vivo ([[SWEBOK Guide v4.0 - IEEE Computer Society]]).

### Mejores prácticas de estimación

- **Planning Poker:** estimación grupal con cartas Fibonacci; se discuten desviaciones grandes.
- **Historia de referencia:** define una historia base (ej. 3 SP) y compara el resto contra ella.
- **Spike:** *time-box* de investigación ante incertidumbre técnica alta antes de estimar.
- **Planificación de sprint:** selecciona ítems del *Product Backlog* según capacidad (velocidad × días disponibles) y prioridad.
- **Planificación de releases:** define alcance y fecha con margen; comunica alcance variable, fecha fija o viceversa.
- **PI Planning (SAFe):** alinea múltiples equipos en un *Program Increment* de 8-12 semanas ([[SAFe - Scaled Agile Framework]]).

### Mejores prácticas de priorización

- **WSJF:** `(Valor de negocio + Reducción de riesgo + Habilitación) / Tamaño`. Mayor WSJF = mayor prioridad ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
- **MoSCoW:** Must / Should / Could / Won't have. Útil para alcance contractual y releases ([[Cohn - User Stories Applied (2004)]]).
- **Cost of Delay:** `CoD = coste de no tener la feature por unidad de tiempo × tiempo de retraso`; prioridad = CoD / duración ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
- **Kano:** clasifica en básico, lineal y emocionante para decidir qué diferencia el producto.
- **Matriz Valor vs Esfuerzo:** quick wins (alto valor, bajo esfuerzo) primero; evita bajo valor, alto esfuerzo.

### Mejores prácticas de colaboración

1. **Equipo autoorganizado y multifuncional:** cuenta con todas las habilidades necesarias para entregar el incremento sin depender de fuera.
2. **Seguridad psicológica:** los miembros expresan dudas, errores y desacuerdos sin miedo ([[Google - Proyecto Aristóteles / seguridad psicológica]], [[Edmondson - Teaming (1999/2012)]]).
3. **Team charter / acuerdos de trabajo:** reglas explícitas (horas core, canales, definición de *done*, resolución de conflictos, toma de decisiones).
4. **Etapas de equipo (Tuckman):** forming, storming, norming, performing, adjourning; adapta el liderazgo a cada etapa ([[Tuckman - etapas de desarrollo de equipos (1965)]]).
5. **Pair / mob programming:** dos o más personas en el mismo código para difundir conocimiento y mejorar calidad.
6. **Code review colectivo:** revisión de cambios por pares antes de fusionar; detección temprana de defectos.
7. **Comunicación con propósito:** reuniones breves y con objetivo (daily, refinamiento, revisión, retrospectiva); documentación de decisiones.
8. **Habilidades en T:** profundidad en una especialidad más amplitud para colaborar en otras áreas.
9. **RACI:** define Responsable, Responsable de aprobar, Consultado e Informado por cada decisión clave.
10. **Retrospectivas:** el equipo inspecciona su forma de trabajar y acuerda mejoras concretas cada iteración.
11. **Team Topologies:** tipos de equipo (stream-aligned, enabling, complicated-subsystem, platform) y límites de carga cognitiva ([[Skelton & Pais - Team Topologies (2019)]]).

### Enfoques de IA

- **Estimación asistida por IA:** modelos entrenados con datos históricos de Story Points, tiempo real y complejidad sugieren estimaciones para nuevas historias (usar como referencia, no como sustituto del equipo).
- **Predicción de entrega y riesgo:** ML predice probabilidad de cumplir fecha/alcance basándose en velocidad, *cycle time*, *lead time*, bloqueadores y cambios de alcance.
- **Priorización asistida:** IA calcula WSJF/Cost of Delay sugeridos a partir de datos de negocio, dependencias y riesgos; el Product Owner valida.
- **Desglose de historias (story splitting):** LLM sugiere cómo dividir una historia grande en historias más pequeñas e INVEST.
- **Redacción y resumen:** LLM redacta actas, resúmenes de reuniones, actualizaciones de estado y documentación de decisiones a partir de transcripciones y tickets.
- **Detección de bloqueadores y riesgos:** análisis de tickets, PRs y comunicaciones para señalar riesgos de plazo, dependencias no resueltas y cuellos de botella.
- **Asignación y equilibrio de carga:** IA sugiere asignación de trabajo considerando habilidades, carga actual y *bus factor*.
- **Chat de equipo / resúmenes:** asistente LLM que responde preguntas sobre el estado del proyecto, backlog y decisiones recientes (conectado a Jira/Linear/Azure Boards).

### Herramientas

- **Gestión de trabajo/ágil:** Jira, Azure Boards, Linear, GitHub Projects, GitLab Issues, Trello, ClickUp, Asana, Monday.com.
- **Documentación y conocimiento:** Confluence, Notion, Obsidian, Git wiki, SharePoint.
- **Control de versiones y colaboración de código:** GitHub, GitLab, Bitbucket, Azure Repos (PR, code review, pair programming).
- **Comunicación:** Slack, Microsoft Teams, Zoom, Google Meet.
- **Planificación de cartera/portafolio:** Planview, Jira Align, Azure DevOps, Smartsheet, Microsoft Project.
- **IA incorporada/copilotos:** GitHub Copilot, Azure DevOps Copilot, Jira AI (Atlassian Intelligence), Linear AI, Notion AI, Microsoft 365 Copilot, Zapier AI.

### Ejemplo de aplicación

**Escenario:** equipo de 5 desarrolladores + Product Owner + Scrum Master entrega "facturación automática" en un producto SaaS, con 4 sprints (8 semanas) antes de una feria.

1. **Estimación:** el equipo usa Planning Poker para 12 historias del backlog. Historia de alto riesgo ("integración con pasarela de pagos", 13 SP) se somete a un *spike* de 2 días; tras el spike se re-estima en 8 SP ([[Cohn - User Stories Applied (2004)]]).
2. **Priorización:** el PO calcula WSJF: Enviar email (3.3) → Pasarela pagos (2.75) → Generar PDF (2.6) → Recordatorio (1.5) → Historial (1.4). El scope más valioso se programa primero ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
3. **Planificación:** capacidad ~40 SP/sprint (velocidad histórica). Sprint 1: email + PDF + parte pasarela; Sprint 2: resto pasarela + recordatorios; Sprint 3: historial + pruebas + buffer; Sprint 4: UAT y despliegue.
4. **Colaboración:** acuerdos de trabajo (daily 15 min, PR con al menos 2 aprobaciones, pairing semanal en áreas críticas, retrospectiva semanal). Se detecta *bus factor* 1 en pagos; se hacen dos sesiones de pairing y se documenta el módulo; el *bus factor* pasa a 3.
5. **IA asistida:** el LLM sugiere estimaciones iniciales a partir de historias similares pasadas, redacta el acta del sprint planning y el resumen de la retrospectiva, y señala como riesgo la dependencia externa de la pasarela de pagos. El equipo valida y ajusta todo lo sugerido por IA.

## Señales de que funciona

- Compromisos basados en velocidad real y estimaciones del equipo, no en deseos.
- Priorización por valor/riesgo/coste (WSJF, MoSCoW, Cost of Delay) que evita funcionalidades de bajo valor.
- Rangos, márgenes de contingencia y *spikes* que dan visibilidad realista de la incertidumbre.
- Seguridad psicológica, revisiones colectivas y conocimiento compartido que reducen defectos y elevan el *bus factor*.
- Estimación asistida por IA usada como referencia validada por el equipo, no como sustituto.

## Enlaces

- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[Cohn - User Stories Applied (2004)]]
