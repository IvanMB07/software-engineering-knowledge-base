---
tipo: practice
ambitos:
  - gestion
estado: draft
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[SAFe - Weighted Shortest Job First]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
---

# Estimación, planificación y priorización

## Objetivo

Predecir esfuerzo, coste y tiempo; decidir qué se entrega, cuándo y con qué recursos; y ordenar el trabajo pendiente según valor, riesgo, coste y dependencias, para comprometerse con fechas y alcance de forma realista y maximizar el valor entregado por unidad de tiempo.

## Cuándo aplicarla

Esta práctica resulta útil cuando hay que elaborar previsiones, coordinar dependencias o tomar decisiones sobre alcance, fechas y recursos. No todos los flujos de trabajo requieren estimaciones detalladas ni compromisos predictivos. Es especialmente relevante cuando:

- Hay que estimar el esfuerzo de historias, features o releases para planificar sprints o entregas.
- Existen múltiples ítems pendientes y hay que decidir qué entregar primero para maximizar ROI.
- Hay incertidumbre sobre requisitos o tecnología y se necesitan rangos, márgenes de contingencia o *spikes*.
- Hay que tomar decisiones de go/no-go con datos y evitar *scope creep* o sobrecarga del equipo.

Cuando estas prácticas faltan o se aplican sin datos, aumenta el riesgo de compromisos poco realistas, desviaciones de coste y trabajo de bajo valor.

## Cómo aplicarla

### Principios clave

1. **Estimar en relativa, no absoluta**: Story Points (Fibonacci) comparan complejidad, no horas-hombre ([[Cohn - User Stories Applied (2004)]]).
2. **Planificar con incertidumbre**: usar rangos, *rolling wave planning* y margen de contingencia, no estimaciones punto único ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
3. **Priorizar por valor, no por ruido**: WSJF, MoSCoW o Cost of Delay ordenan por impacto real ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]], [[Cohn - User Stories Applied (2004)]]).
4. **Re-estimar y re-priorizar continuamente**: el backlog es vivo; lo que era prioritario ayer puede no serlo mañana ([[SWEBOK Guide v4.0 - IEEE Computer Society]]).
5. **La estimación es del equipo que ejecuta**: quienes construyen estiman, no quien gestiona ([[Cohn - User Stories Applied (2004)]]).

### Mejores prácticas de estimación

- **Planning Poker**: estimación grupal con cartas relativas; discutir diferencias relevantes es una heurística de facilitación, no un umbral universal.
- **Historia de referencia**: definir una historia base (ej. 3 SP) y comparar el resto contra ella.
- **Spike**: si hay incertidumbre técnica alta, hacer un *time-box* de investigación antes de estimar.
- **Velocidad histórica**: utilizar los puntos completados por el mismo equipo como una señal de previsión, ajustada por capacidad y disponibilidad; no comparar velocidades entre equipos ni tratarlas como medida de productividad.
- **No convertir SP a horas directamente**: SP mide esfuerzo relativo + complejidad + riesgo, no tiempo de calendario.

### Mejores prácticas de planificación

- **Sprint Planning**: seleccionar trabajo según el Sprint Goal, la capacidad real, la disponibilidad y el historial de entrega del equipo. La velocidad se expresa por sprint y no debe multiplicarse linealmente por días disponibles sin un modelo validado.
- **Release Planning**: definir alcance y fecha de release con margen; comunicar alcance variable, fecha fija o viceversa.
- **PI Planning (SAFe)**: alinear múltiples equipos en un *Program Increment* de 8-12 semanas.
- **Rolling wave**: planificar con detalle el corto plazo y a alto nivel el largo plazo ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
- **Definition of Ready (opcional):** acuerdo de equipo para decidir cuándo un ítem está suficientemente preparado (por ejemplo, INVEST, criterios de aceptación y dependencias identificadas); no es un artefacto prescrito por Scrum.

### Mejores prácticas de priorización

- **WSJF**: `Cost of Delay relativo / tamaño o duración relativa del trabajo`. En SAFe, el Cost of Delay considera valor de usuario/negocio, criticidad temporal y reducción de riesgo u oportunidad habilitada. Mayor puntuación relativa implica mayor prioridad dentro del backlog evaluado ([[SAFe - Weighted Shortest Job First]]).
- **MoSCoW**: Must / Should / Could / Won't have. Técnica de priorización para acordar alcance y releases; documentar quién decide y qué significa cada categoría.
- **Kano**: clasificar atributos según su relación con la satisfacción del cliente (básicos, de desempeño y atractivos); requiere investigación con usuarios y no sustituye la priorización económica.
- **Cost of Delay**: estimación del coste de retrasar una entrega durante un periodo definido. La fórmula simplificada `coste por unidad de tiempo × retraso` es una aproximación; WSJF utiliza una puntuación relativa de Cost of Delay dividida por tamaño o duración relativa.
- **Matriz Valor vs Esfuerzo**: quick wins (alto valor, bajo esfuerzo) primero; evitar bajo valor, alto esfuerzo.

### Técnicas y marcos relevantes

| Técnica | Tipo | Fórmula / mecánica | Cuándo usar | Referencia |
|---------|------|-------------------|-------------|------------|
| Planning Poker | Estimación grupal | Cartas Fibonacci, consenso | Estimación de historias en equipo | [[Cohn - User Stories Applied (2004)]] |
| Story Points | Unidad relativa | Fibonacci (1,2,3,5,8,13,21…) | Comparar complejidad entre historias | [[Cohn - User Stories Applied (2004)]] |
| WSJF | Priorización | Cost of Delay relativo / tamaño relativo | Backlog en contextos que utilicen SAFe | [[SAFe - Weighted Shortest Job First]] |
| MoSCoW | Priorización | Must/Should/Could/Won't | Acordar alcance y releases | Técnica de priorización; adaptar categorías al contexto |
| Cost of Delay | Priorización cuantitativo | CoD / Duración | Decisiones de portafolio | [[PMBOK - Guía de los fundamentos para la dirección de proyectos]] |
| Kano | Priorización por valor percibido | Básico / Desempeño / Atractivo | Investigación de necesidades y satisfacción | Requiere investigación con usuarios |
| Velocity | Señal de previsión del equipo | Puntos completados por sprint | Previsión del mismo equipo; no comparar equipos ni personas | [[Cohn - User Stories Applied (2004)]] |
| Rolling wave | Planificación | Detalle corto plazo, alto nivel largo | Proyectos largos con incertidumbre | [[PMBOK - Guía de los fundamentos para la dirección de proyectos]] |

### Ejemplo de aplicación

**Escenario**: Equipo de 5 desarrolladores debe entregar una nueva funcionalidad de "facturación automática" en un producto SaaS. Tienen 4 sprints (8 semanas) antes de una feria donde se presentará el producto.

**Paso 1: Estimación** (Sprint Planning del sprint 1)

El equipo usa Planning Poker para estimar las 12 historias del *Product Backlog* relacionadas con facturación:

| Historia | Estimación (SP) | Notas |
|----------|-----------------|-------|
| Generar PDF de factura | 5 | Base conocida |
| Enviar factura por email | 3 | Reusa servicio de email existente |
| Integración con pasarela de pagos | 13 | Nueva API, alto riesgo → Spike primero |
| Historial de facturas por cliente | 5 | CRUD simple |
| Recordatorio de pago vencido | 8 | Requiere job programado |

Antes de estimar "Integración con pasarela de pagos" (13 SP), el equipo acuerda un *Spike* de 2 días para investigar la API. Tras el spike, re-estiman en 8 SP.

**Paso 2: Priorización** (WSJF)

El *Product Owner* calcula WSJF:

| Historia | Valor usuario/negocio | Criticidad temporal | Reducción de riesgo / oportunidad habilitada | Tamaño (SP) | WSJF |
|----------|---------------|------------------|--------------|-------------|------|
| Generar PDF | 8 | 3 | 2 | 5 | 2.6 |
| Enviar email | 7 | 2 | 1 | 3 | 3.3 |
| Pasarela pagos | 9 | 8 | 5 | 8 | 2.75 |
| Historial | 6 | 1 | 0 | 5 | 1.4 |
| Recordatorio | 5 | 4 | 3 | 8 | 1.5 |

Orden por WSJF: Enviar email (3.3) → Pasarela pagos (2.75) → Generar PDF (2.6) → Recordatorio (1.5) → Historial (1.4).

**Paso 3: Planificación** (4 sprints)

Capacidad ilustrativa del equipo: ~16 SP por sprint (velocidad histórica del propio equipo).

| Sprint | Contenido (SP) | Objetivo |
|--------|----------------|----------|
| Sprint 1 | Enviar email (3) + Generar PDF (5) + spike de pasarela (time-box de 2 días, no estimado en SP) = 8 SP; reservar capacidad restante | Base de facturación y reducción de incertidumbre |
| Sprint 2 | Pasarela de pagos (8) + Recordatorio (8) = 16 SP | Cobro y recordatorios |
| Sprint 3 | Historial (5) + pruebas de integración (8) + buffer (3) = 16 SP | Consolidación |
| Sprint 4 | UAT, estabilización y despliegue; completar el trabajo restante priorizado hasta la capacidad disponible | Release para feria |

Resultado: el scope más valioso (pagos + email + PDF) se entrega en los primeros 2 sprints, dejando margen para imprevistos en los últimos 2.

## Señales de que funciona

- Los compromisos de alcance y fecha se basan en estimaciones del equipo y velocidad histórica, no en deseos.
- Las estimaciones usan unidades relativas (Story Points) y no se convierten directamente a horas.
- El backlog está priorizado mediante criterios explícitos (WSJF/MoSCoW/Cost of Delay) y decisiones transparentes, no por una puntuación automática sin contexto.
- Si el equipo utiliza *Definition of Ready*, los ítems entran al sprint cuando cumplen los criterios acordados; no se presenta como requisito de Scrum.
- La velocidad real del equipo se usa para proyectar sprints futuros y se re-estima/re-prioriza continuamente.
- Hay margen de contingencia y *rolling wave* para la incertidumbre de largo plazo.

## Enlaces

- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Cohn - User Stories Applied (2004)]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[CMMI v2.0 - Marco de madurez]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Ciclo de desarrollo y modelos de proceso]]
- [[Ágil Scrum Kanban y cuándo aplican]] — marcos ágiles donde se aplican estimación y priorización.
- [[Gestión de proyectos, planificación y colaboración]] — versión de la gestión de proyectos con apoyo de IA.
- [[Priorización y trazabilidad]] — la priorización de requisitos y backlog es parte de esta práctica.
