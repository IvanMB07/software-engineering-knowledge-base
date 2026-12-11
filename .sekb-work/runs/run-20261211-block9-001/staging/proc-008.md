---
tipo: practice
ambitos: ["gestion", "metricas"]
estado: draft
fuentes:
  - "[[Actionable Agile Metrics - Daniel Vacanti]]"
  - "[[DORA Four Key Metrics]]"
  - "[[SPACE Framework - Google]]"
  - "[[ISO/IEC 25010 - Calidad de software (SQuaRE)]]"
  - "[[IEEE SWEBOK - Medición de ingeniería de software]]"
---

# Métricas de Flujo y Resultados

## Objetivo

Medir cómo se mueve el trabajo a través del sistema de entrega (métricas de flujo) y el impacto real del software entregado (métricas de resultado), para obtener previsibilidad, detectar cuellos de botella, mejorar continuamente con evidencia, alinear equipo y negocio, evitar métricas de vanidad y gestionar el riesgo de la entrega.

## Cuándo aplicarla

- Cuando el equipo necesite responder "¿cuándo estará listo?" con datos históricos en lugar de estimaciones subjetivas (SLE).
- Cuando quiera detectar cuellos de botella en el flujo de entrega (etapas que ralentizan la entrega).
- Cuando busque mejorar continuamente el proceso basada en evidencia (tendencias de flujo).
- Cuando necesite alinear el trabajo técnico con el valor para el usuario y el negocio (métricas de resultado).
- Cuando quiera evitar métricas de vanidad y medir lo que se puede actuar.
- Cuando necesite gestionar el riesgo de la entrega mediante métricas de fiabilidad (change failure rate, tiempo de restauración).

## Cómo aplicarla

1. **Mide el flujo del trabajo, no a las personas.** Las métricas de flujo son del sistema, no de rendimiento individual; usarlas para evaluar personas destruye confianza y distorsiona los datos.
2. **Aplica la ley de Little.** Cycle Time = WIP / Throughput. Reducir WIP o aumentar throughput reduce el tiempo de ciclo; útil para establecer límites de WIP y SLE.
3. **Acompaña cada métrica de su opuesta.** No optimices velocidad a costa de calidad (ej. lead time junto con change failure rate; throughput junto con defectos escapes).
4. **Usa métricas accionables sobre métricas de vanidad.** Una métrica sirve si define claramente qué decisión o acción se toma al cambiar su valor.
5. **Visualiza el flujo.** Tableros Kanban, CFD, histogramas de ciclo de tiempo y diagramas de dispersión hacen el trabajo y sus bloqueos visibles.
6. **Prioriza tendencias sobre valores absolutos.** Un valor aislado poco dice; la dirección y variabilidad a lo largo del tiempo sí.
7. **Combina indicadores adelantados (lead) y rezagados (lag).** Métricas de flujo son adelantadas (predicen entrega); métricas de resultado son rezagadas (confirman valor).
8. **Vincula métricas a decisiones.** Cada tablero de métricas debe responder qué se hace diferente si la métrica mejora o empeora.
9. **Equilibra eficiencia con resultados.** Alta eficiencia de flujo sin resultado de valor es entrega rápida de lo incorrecto.

### Frameworks y metodologías relevantes

| Framework / Fuente | Enfoque | Métricas clave |
|---|---|---|
| **Flow Metrics — Daniel Vacanti / Actionable Agile** | Kanban y previsibilidad | Cycle time, throughput, WIP, CFD, SLE, aging WIP. https://actionableagile.com/ |
| **DORA — State of DevOps Report** | Rendimiento de entrega de software | Frecuencia de despliegue, lead time for changes, change failure rate, time to restore service. https://dora.dev/ |
| **Kanban — David J. Anderson** | Gestión de flujo | Límites de WIP, pull, visualize el trabajo, gestiona el flujo. |
| **Ley de Little (John Little, 1961)** | Teoría de colas | Relación entre cycle time, WIP y throughput. |
| **SPACE — Google Research** | Productividad de desarrolladores | Satisfacción y bienestar, desempeño, actividad, comunicación y colaboración, eficiencia y flujo. Evita reducir productividad a una sola métrica. https://queue.acm.org/detail.cfm?id=3454124 |
| **OKRs / métricas de resultado (outcome)** | Gestión por objetivos | Objetivos cualitativos + resultados clave medibles (impacto, uso, satisfacción). |
| **HEART — Google** | Experiencia de usuario | Happiness, Engagement, Adoption, Retention, Task success (métricas de resultado sobre el usuario). |
| **ISO/IEC 25010 (SQuaRE)** | Calidad de producto | Modelo de calidad (idoneidad funcional, eficiencia de rendimiento, compatibilidad, usabilidad, fiabilidad, seguridad, mantenibilidad, portabilidad) como base de métricas de resultado de calidad. https://www.iso.org/standard/35733.html |
| **IEEE SWEBOK (Guide v3)** | Ingeniería de software | Área de medición de ingeniería de software y gestión; métricas de proceso y producto. |

### Ejemplo de aplicación

Contexto: equipo de producto con tablero Kanban (Backlog → Análisis → Desarrollo → Revisión → Hecho).

1. **Visualiza el flujo.** Cada tarjeta registra fecha de entrada y de salida en cada columna; se construye un CFD semanal.
2. **Mide métricas de flujo.** El equipo observa que el tiempo de ciclo medio es de 8 días, pero el CFD muestra acumulación en la columna "Revisión" (WIP = 7, límite ideal = 3).
3. **Establece límites de WIP.** WIP máximo de 3 en Revisión; si se llega al límite, el equipo ayuda a revisar antes de empezar desarrollo nuevo.
4. **Define un SLE (service level expectation).** "El 85 % de las tarjetas se completan en 10 días hábiles", basado en el percentil 85 del historial de cycle time.
5. **Mide DORA mensualmente.** Despliegues a producción por semana, lead time promedio commit→producción, % de despliegues con incidencia (change failure rate) y tiempo medio de restauración.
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

- [[MOC - Procesos, equipo y gestión]]
- [[Revisiones y retrospectivas]]
- [[Observabilidad: logs, métricas y trazas]]
- [[Cobertura y límites de las métricas]]
- [[MOC - Métricas y medición]]