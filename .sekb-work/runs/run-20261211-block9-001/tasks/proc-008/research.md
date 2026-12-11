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

## Qué es y por qué es importante

**Métricas de flujo** miden cómo se mueve el trabajo a través del sistema de entrega (desde que se inicia hasta que se entrega al usuario): tiempo de ciclo, tiempo de entrega (lead time), throughput (rendimiento), trabajo en proceso (WIP) y eficiencia de flujo. Se visualizan con diagramas de flujo acumulado (CFD), histogramas y diagramas de dispersión de tiempo de ciclo.

**Métricas de resultados (outcome)** miden el impacto real del software entregado: valor percibido por el usuario, calidad, uso de funcionalidades, satisfacción, fiabilidad y efectos en el negocio. Se diferencian de las métricas de *output* (cuánto se entregó: historias, puntos, features).

Métricas de flujo de referencia (DORA): frecuencia de despliegue, lead time for changes, change failure rate, time to restore service.

Son importantes porque:

- **Previsibilidad**: permiten responder "¿cuándo estará listo?" con datos históricos en lugar de estimaciones subjetivas (SLE, service level expectation).
- **Detección de cuellos de botella**: el CFD y el WIP revelan dónde se acumula el trabajo (etapas que ralentizan la entrega).
- **Mejora continua basada en evidencia**: tendencias de flujo guían experimentos de proceso (limites de WIP, automatización, reducción de handoffs).
- **Alinear equipo y negocio**: las métricas de resultado conectan el trabajo técnico con el valor para el usuario y el negocio, evitando optimizar por actividad sin impacto.
- **Evitar métricas de vanidad**: medir lo que se puede actuar (métricas accionables) en lugar de conteos vacíos (número de commits, horas trabajadas) que no predicen valor ni calidad.
- **Gestión de riesgo**: métricas de fiabilidad (change failure rate, tiempo de recuperación) cuantifican la estabilidad de la entrega.

## Principios clave y mejores prácticas

- **Mide el flujo del trabajo, no a las personas**: las métricas de flujo son del sistema, no de rendimiento individual; usarlas para evaluar personas destruye confianza y distorsiona los datos.
- **Aplica la ley de Little**: Cycle Time = WIP / Throughput. Reducir WIP o aumentar throughput reduce el tiempo de ciclo; útil para establecer límites de WIP y SLE.
- **Acompaña cada métrica de su opuesta**: no optimices velocidad a costa de calidad (ej. lead time junto con change failure rate; throughput junto con defectos escapes).
- **Métricas accionables sobre métricas de vanidad**: una métrica sirve si define claramente qué decisión o acción se toma al cambiar su valor.
- **Visualiza el flujo**: tableros Kanban, CFD, histogramas de ciclo de tiempo y diagramas de dispersión hacen el trabajo y sus bloqueos visibles.
- **Prioriza tendencias sobre valores absolutos**: un valor aislado poco dice; la dirección y variabilidad a lo largo del tiempo sí.
- **Combina indicadores adelantados (lead) y rezagados (lag)**: métricas de flujo son adelantadas (predicen entrega); métricas de resultado son rezagadas (confirman valor).
- **Vincula métricas a decisiones**: cada tablero de métricas debe responder qué se hace diferente si la métrica mejora o empeora.
- **Equilibra eficiencia con resultados**: alta eficiencia de flujo sin resultado de valor es entrega rápida de lo incorrecto.

## Metodologías y frameworks relevantes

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

## Ejemplo de aplicación

Contexto: equipo de producto con tablero Kanban (Backlog → Análisis → Desarrollo → Revisión → Hecho).

1. **Visualiza el flujo**: cada tarjeta registra fecha de entrada y de salida en cada columna; se construye un CFD semanal.
2. **Mide métricas de flujo**: el equipo observa que el tiempo de ciclo medio es de 8 días, pero el CFD muestra acumulación en la columna "Revisión" (WIP = 7, límite ideal = 3).
3. **Establece límites de WIP**: WIP máximo de 3 en Revisión; si se llega al límite, el equipo ayuda a revisar antes de empezar desarrollo nuevo.
4. **Define un SLE (service level expectation)**: "El 85 % de las tarjetas se completan en 10 días hábiles", basado en el percentil 85 del historial de cycle time.
5. **Mide DORA mensualmente**: despliegues a producción por semana, lead time promedio commit→producción, % de despliegues con incidencia (change failure rate) y tiempo medio de restauración.
6. **Mide métricas de resultado**: uso de la nueva funcionalidad (adoption), puntuación de satisfacción de usuarios (CSAT/NPS) y defectos reportados en producción por release.
7. **Revisión en retrospectiva**: si el cycle time sube o el change failure rate supera el umbral acordado, el equipo acuerda acciones (automatizar pruebas, reducir tamaño de las tarjetas, mejorar revisión de código).

## Riesgos y antinatrones

- Usar métricas de flujo para evaluar desempeño individual: genera miedo, manipulación de datos y ocultación de bloqueos.
- Optimizar solo velocidad/throughput: se entrega más rápido, pero con más defectos o funcionalidades sin valor.
- Métricas sin objetivo ni acción vinculado: tableros que nadie lee y que no generan decisiones.
- Confundir output con outcome: celebrar features entregadas sin verificar que el usuario las use o que resuelvan el problema.
- Ignorar la variabilidad: basar compromisos en el promedio sin considerar percentiles y dispersión del cycle time.

## Referencias y fuentes trazables

- Vacanti, D. *Actionable Agile Metrics for Predictability* (2015), ActionableAgile. https://actionableagile.com/
- [DORA — Four Key Metrics / State of DevOps Report](https://dora.dev/).
- Little, J. D. C. (1961). "A Proof for the Queuing Formula: L = λW", Operations Research (Ley de Little).
- Anderson, D. J. *Kanban: Successful Evolutionary Change for Your Technology Business* (2010).
- [SPACE Framework — The SPACE of Developer Productivity, ACM Queue / CACM (Google Research, 2021)](https://queue.acm.org/detail.cfm?id=3454124).
- HEART Framework — Google (métricas de experiencia de usuario: Happiness, Engagement, Adoption, Retention, Task success).
- ISO/IEC 25010:2023 (SQuaRE) — *Systems and software engineering — Systems and software Quality Requirements and Evaluation*, modelo de calidad de producto. https://www.iso.org/standard/35733.html
- IEEE Computer Society — *SWEBOK Guide*, v3 (medición de ingeniería de software, gestión de procesos y calidad).

## Enlaces

- [[MOC - Procesos, equipo y gestión]]
- [[Revisiones y retrospectivas]]
- [[Observabilidad: logs, métricas y trazas]]
- [[Cobertura y límites de las métricas]]
- [[MOC - Métricas y medición]]
