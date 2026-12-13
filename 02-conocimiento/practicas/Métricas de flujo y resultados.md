---
tipo: practice
ambitos: [gestion]
estado: draft
fuentes:
  - "[[Actionable Agile Metrics - Daniel Vacanti]]"
  - "[[DORA Four Key Metrics]]"
  - "[[SPACE Framework - Google]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---


# Métricas de Flujo y Resultados

## Objetivo

Medir cómo se mueve el trabajo a través del sistema de entrega (métricas de flujo) y el impacto real del software entregado (métricas de resultado), para obtener previsibilidad, detectar cuellos de botella, mejorar continuamente con evidencia, alinear equipo y negocio, evitar métricas de vanidad y gestionar el riesgo de la entrega.

## Definiciones operativas

- **Lead time de cliente:** tiempo desde que se solicita el trabajo hasta que se entrega.
- **Cycle time:** tiempo desde que el equipo inicia el trabajo hasta que lo completa. El punto de inicio y fin debe definirse de forma consistente.
- **Throughput:** número de elementos completados por unidad de tiempo.
- **WIP:** elementos cuyo trabajo se ha iniciado y aún no se ha completado.
- **SLE:** expectativa probabilística basada en la distribución histórica del tiempo de ciclo o de entrega.
- **DORA change lead time:** métrica distinta del lead time de Kanban; mide desde el commit hasta que el cambio se despliega correctamente en producción, según la definición de DORA.

## Cuándo aplicarla

- Cuando el equipo necesite responder "¿cuándo estará listo?" con datos históricos en lugar de estimaciones subjetivas (SLE).
- Cuando quiera detectar cuellos de botella en el flujo de entrega (etapas que ralentizan la entrega).
- Cuando busque mejorar continuamente el proceso basada en evidencia (tendencias de flujo).
- Cuando necesite alinear el trabajo técnico con el valor para el usuario y el negocio (métricas de resultado).
- Cuando quiera evitar métricas de vanidad y medir lo que se puede actuar.
- Cuando necesite gestionar el riesgo de la entrega mediante métricas de fiabilidad (change failure rate, tiempo de restauración).

## Cómo aplicarla

1. **Mide el flujo del trabajo, no a las personas.** Las métricas de flujo son del sistema, no de rendimiento individual; usarlas para evaluar personas destruye confianza y distorsiona los datos.
2. **Aplica la ley de Little con límites coherentes.** En un sistema estable: WIP medio = throughput medio × tiempo medio de flujo. Por tanto, tiempo medio de flujo = WIP medio / throughput medio, siempre que ambos midan el mismo tramo del proceso y el mismo tipo de ítem. Reducir WIP no garantiza por sí solo reducir el tiempo si también cambia el throughput o el sistema no está estable.
3. **Acompaña cada métrica de su opuesta.** No optimices velocidad a costa de calidad (ej. lead time junto con change failure rate; throughput junto con defectos escapes).
4. **Usa métricas accionables sobre métricas de vanidad.** Una métrica sirve si define claramente qué decisión o acción se toma al cambiar su valor.
5. **Visualiza el flujo.** Tableros Kanban, CFD, histogramas de ciclo de tiempo y diagramas de dispersión hacen el trabajo y sus bloqueos visibles.
6. **Prioriza tendencias sobre valores absolutos.** Un valor aislado poco dice; la dirección y variabilidad a lo largo del tiempo sí.
7. **Combina señales de proceso y resultados.** Las métricas de flujo pueden mostrar antes dónde se acumula el trabajo; las métricas de resultado ayudan a comprobar el efecto en usuarios o negocio. Su carácter adelantado o rezagado depende de la relación causal y de la ventana de medición.
8. **Vincula métricas a decisiones.** Cada tablero de métricas debe responder qué se hace diferente si la métrica mejora o empeora.
9. **Equilibra eficiencia con resultados.** Alta eficiencia de flujo sin resultado de valor es entrega rápida de lo incorrecto.

### Frameworks y metodologías relevantes

| Framework / Fuente | Enfoque | Métricas clave |
|---|---|---|
| **Flow Metrics — Daniel Vacanti / Actionable Agile** | Kanban y previsibilidad | Cycle time, throughput, WIP, CFD, SLE, aging WIP. https://actionableagile.com/ |
| **DORA — Software delivery performance** | Rendimiento de entrega de software | Change lead time, deployment frequency, failed deployment recovery time, change fail rate y deployment rework rate. https://dora.dev/guides/dora-metrics/ |
| **Kanban — David J. Anderson** | Gestión de flujo | Límites de WIP, pull, visualize el trabajo, gestiona el flujo. |
| **Ley de Little (John Little, 1961)** | Teoría de colas | Relación entre cycle time, WIP y throughput. |
| **SPACE — Google Research** | Productividad de desarrolladores | Satisfacción y bienestar, desempeño, actividad, comunicación y colaboración, eficiencia y flujo. Evita reducir productividad a una sola métrica. https://queue.acm.org/detail.cfm?id=3454124 |
| **OKRs / métricas de resultado (outcome)** | Gestión por objetivos | Objetivos cualitativos + resultados clave medibles (impacto, uso, satisfacción). |
| **HEART — Google** | Experiencia de usuario | Happiness, Engagement, Adoption, Retention, Task success (métricas de resultado sobre el usuario). |
| **ISO/IEC 25010:2023 (SQuaRE)** | Calidad de producto | Modelo de nueve características (adecuación funcional, eficiencia de desempeño, compatibilidad, capacidad de interacción, fiabilidad, seguridad, mantenibilidad, flexibilidad y safety (seguridad operacional)); sirve para definir objetivos y medidas contextualizadas, no es un catálogo universal de métricas. [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] |
| **IEEE SWEBOK Guide v4.0** | Ingeniería de software | Áreas de medición y gestión de ingeniería de software; consultar la edición citada y el contexto de la métrica. [[SWEBOK Guide v4.0 - IEEE Computer Society]] |

### Ejemplo de aplicación

Contexto: equipo de producto con tablero Kanban (Backlog → Análisis → Desarrollo → Revisión → Hecho).

1. **Visualiza el flujo.** Cada tarjeta registra fecha de entrada y de salida en cada columna; se construye un CFD semanal.
2. **Mide métricas de flujo.** El equipo observa que el tiempo de ciclo medio es de 8 días, pero el CFD muestra acumulación en la columna "Revisión" (WIP = 7, límite ideal = 3).
3. **Establece límites de WIP.** WIP máximo de 3 en Revisión; si se llega al límite, el equipo ayuda a revisar antes de empezar desarrollo nuevo.
4. **Define un SLE (service level expectation).** "El 85 % de las tarjetas se completan en 10 días hábiles", basado en el percentil 85 del historial de cycle time.
5. **Mide las cinco métricas DORA con definiciones consistentes.** Change lead time, deployment frequency, failed deployment recovery time, change fail rate y deployment rework rate. La frecuencia de revisión (por ejemplo, mensual) debe adaptarse al volumen de cambios y al tamaño de la muestra.
6. **Mide métricas de resultado.** Uso de la nueva funcionalidad (adoption), puntuación de satisfacción de usuarios (CSAT/NPS) y defectos reportados en producción por release.
7. **Revisión en retrospectiva.** Si el cycle time sube o el change failure rate supera el umbral acordado, el equipo acuerda acciones (automatizar pruebas, reducir tamaño de las tarjetas, mejorar revisión de código).

## Señales de que funciona

- El equipo responde "¿cuándo estará listo?" con SLE basadas en percentiles, no con estimaciones subjetivas.
- El CFD y el WIP revelan cuellos de botella y el equipo actúa sobre ellos (límites de WIP, reducción de handoffs).
- Las métricas de flujo se usan para mejorar el proceso, no para evaluar a personas.
- Cada métrica tiene una decisión o acción vinculada cuando su valor cambia.
- Se priorizan tendencias y variabilidad a lo largo del tiempo sobre valores absolutos aislados.
- Se combinan métricas de flujo (adelantadas) con métricas de resultado (rezagadas).
- El cambio failure rate y el tiempo de restauración cuantifican la estabilidad de la entrega.
- Las métricas de resultado (uso, satisfacción, defectos en producción) validan que el valor entregado impacta al usuario y al negocio.

## Enlaces

- [[MOC - Gestión y Procesos]]
- [[Revisiones y retrospectivas]]
- [[Observabilidad logs, métricas y trazas]]
- [[Cobertura y límites de las métricas]]
- [[Ágil Scrum Kanban y cuándo aplican]] — marcos que usan métricas de flujo para gestionar el trabajo.
- [[DORA Four Key Metrics]] — fuente de referencia para métricas de resultado en entrega de software.
