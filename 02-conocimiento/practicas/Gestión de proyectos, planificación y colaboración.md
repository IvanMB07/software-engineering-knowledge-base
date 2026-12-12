---
tipo: practice
ambitos: [ia, gestion]
estado: draft
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Tuckman 1965 - Developmental Sequence in Small Groups]]"
  - "[[Tuckman and Jensen 1977 - Stages of Small-Group Development Revisited]]"
  - "[[SAFe - Weighted Shortest Job First]]"
  - "[[Team Topologies - Skelton and Pais]]"
  - "[[SAFe Framework - Agile Release Trains and PI Planning]]"
  - "[[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
---

# Gestión de proyectos, planificación y colaboración

## Objetivo

Planificar, estimar, priorizar y ejecutar el trabajo de software, y hacer que el equipo colabore para entregar valor de forma predecible. Incluye estimación de esfuerzo, planificación de sprints/releases, priorización del backlog, gestión de riesgos y trazabilidad, y colaboración (team charter, seguridad psicológica, pair programming, code review, retrospectivas). La IA ayuda a estimar con datos históricos, predecir riesgos, sugerir priorización, redactar documentación y asistir la comunicación del equipo.

Las deficiencias de planificación y colaboración pueden contribuir a retrasos, desviaciones presupuestarias, priorización de bajo valor y concentración de conocimiento (*bus factor* bajo). Su impacto debe analizarse junto con dependencias, alcance, capacidad y contexto organizativo.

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
4. **Usar velocidad histórica como señal de previsión:** proyectar con los puntos completados por el mismo equipo, ajustando por disponibilidad y cambios de contexto; no comparar equipos ni tratar la velocidad como productividad.
5. **No convertir Story Points directamente a horas:** SP mide esfuerzo relativo + complejidad + riesgo.
6. **Definition of Ready:** un ítem entra al sprint solo si cumple criterios mínimos (INVEST, criterios de aceptación claros, estimado).
7. **Re-estimar y re-priorizar continuamente:** el backlog es vivo ([[SWEBOK Guide v4.0 - IEEE Computer Society]]).

### Mejores prácticas de estimación

- **Planning Poker:** estimación grupal con cartas Fibonacci; se discuten desviaciones grandes.
- **Historia de referencia:** define una historia base (ej. 3 SP) y compara el resto contra ella.
- **Spike:** *time-box* de investigación ante incertidumbre técnica alta antes de estimar.
- **Planificación de sprint:** selecciona trabajo según el Sprint Goal, la capacidad real, la disponibilidad y el historial de entrega del equipo. La velocidad se expresa por sprint y no debe multiplicarse linealmente por días disponibles sin un modelo validado.
- **Planificación de releases:** define alcance y fecha con margen; comunica alcance variable, fecha fija o viceversa.
- **PI Planning (SAFe):** alinea múltiples equipos en un *Program Increment* de 8-12 semanas ([[SAFe Framework - Agile Release Trains and PI Planning]]).

### Mejores prácticas de priorización

- **WSJF:** `Cost of Delay relativo / tamaño o duración relativa del trabajo`. En SAFe, el Cost of Delay considera valor de usuario/negocio, criticidad temporal y reducción de riesgo u oportunidad habilitada. Mayor puntuación relativa implica mayor prioridad dentro del backlog evaluado ([[SAFe - Weighted Shortest Job First]]).
- **MoSCoW:** Must / Should / Could / Won't have. Técnica de priorización para acordar alcance y releases; documentar quién decide y qué significa cada categoría..
- **Cost of Delay:** estimación del coste de retrasar una entrega durante un periodo definido. La fórmula simplificada `coste por unidad de tiempo × retraso` es una aproximación; WSJF utiliza un Cost of Delay relativo dividido por tamaño o duración relativa ([[SAFe - Weighted Shortest Job First]]).
- **Kano:** clasifica en básico, lineal y emocionante para decidir qué diferencia el producto.
- **Matriz Valor vs Esfuerzo:** quick wins (alto valor, bajo esfuerzo) primero; evita bajo valor, alto esfuerzo.

### Mejores prácticas de colaboración

1. **Equipo multifuncional y con autonomía suficiente:** reúne las habilidades necesarias para entregar valor y gestiona explícitamente las dependencias externas que no pueda absorber.
2. **Seguridad psicológica:** los miembros expresan dudas, errores y desacuerdos sin miedo ([[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]], [[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]]).
3. **Team charter / acuerdos de trabajo:** reglas explícitas (horas core, canales, definición de *done*, resolución de conflictos, toma de decisiones).
4. **Etapas de equipo (Tuckman):** forming, storming, norming, performing y adjourning; utilizar el modelo como heurística, no como secuencia universal o lineal ([[Tuckman 1965 - Developmental Sequence in Small Groups]])..
5. **Pair / mob programming:** dos o más personas en el mismo código para difundir conocimiento y mejorar calidad.
6. **Code review colectivo:** revisión de cambios por pares antes de fusionar; detección temprana de defectos.
7. **Comunicación con propósito:** reuniones breves y con objetivo (daily, refinamiento, revisión, retrospectiva); documentación de decisiones.
8. **Habilidades en T:** profundidad en una especialidad más amplitud para colaborar en otras áreas.
9. **RACI:** define Responsible (ejecuta), Accountable (responde por el resultado y toma la decisión final), Consulted (aporta criterio) e Informed (recibe información) para cada actividad o decisión relevante.
10. **Retrospectivas:** el equipo inspecciona su forma de trabajar y acuerda mejoras concretas cada iteración.
11. **Team Topologies:** tipos de equipo (stream-aligned, enabling, complicated-subsystem, platform) y límites de carga cognitiva ([[Team Topologies - Skelton and Pais]]).

### Enfoques de IA

- **Estimación asistida por IA:** modelos basados en datos históricos del equipo pueden sugerir rangos o factores de riesgo para nuevas historias; no convertir Story Points en horas ni utilizar la estimación del modelo como sustituto del equipo.
- **Predicción de entrega y riesgo:** ML predice probabilidad de cumplir fecha/alcance basándose en velocidad, *cycle time*, *lead time*, bloqueadores y cambios de alcance.
- **Priorización asistida:** IA calcula WSJF/Cost of Delay sugeridos a partir de datos de negocio, dependencias y riesgos; el Product Owner valida.
- **Desglose de historias (story splitting):** LLM sugiere cómo dividir una historia grande en historias más pequeñas e INVEST.
- **Redacción y resumen:** LLM puede preparar actas y resúmenes desde transcripciones y tickets; comprobar consentimiento y base jurídica cuando corresponda, minimizar datos personales y aplicar controles de acceso y retención.
- **Detección de bloqueadores y riesgos:** análisis de tickets, PRs y comunicaciones para señalar riesgos de plazo, dependencias no resueltas y cuellos de botella.
- **Apoyo a la planificación de capacidad:** IA puede resumir carga, dependencias y disponibilidad; las decisiones de asignación requieren transparencia, revisión humana y evaluación de sesgos. No utilizar estas señales como puntuación automática del rendimiento individual.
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
2. **Priorización (datos ilustrativos):** el PO utiliza WSJF como señal relativa para ordenar opciones. Las puntuaciones del ejemplo no representan mediciones reales ni sustituyen la validación del Cost of Delay y del tamaño de cada elemento ([[SAFe - Weighted Shortest Job First]]).
3. **Planificación (supuesto del ejemplo):** capacidad aproximada de 40 SP por sprint según el historial de ese equipo; no extrapolar la cifra a otros equipos. Sprint 1: email + PDF + parte pasarela; Sprint 2: resto pasarela + recordatorios; Sprint 3: historial + pruebas + buffer; Sprint 4: UAT y despliegue.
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
- [[ISO-IEC-IEEE 12207-2026]]
- [[CMMI v3.0 - Marco de madurez]]
- [[Cohn - User Stories Applied (2004)]]
