---
tipo: practice
ambitos: ["gestion"]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[ISO 31000-2018 - Gestión del riesgo]]"
  - "[[NIST SP 800-30]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[SAFe Framework - Agile Release Trains and PI Planning]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
aliases:
  - "Gestión de riesgos en proyectos de software"
---


# Gestión de riesgos

## Objetivo

Gestionar de forma sistemática los eventos inciertos que pueden afectar los objetivos del proyecto de software (alcance, plazo, coste, calidad, seguridad y valor entregado): identificarlos, analizarlos, evaluarlos, tratarlos, monitorizarlos y comunicarlos a lo largo de todo el ciclo de vida, para tomar decisiones informadas y evitar que un riesgo no gestionado se convierta en un problema inesperado (rework, retrasos, sobrecostes, calidad comprometida o fallos de seguridad).

## Cuándo aplicarla

- En cualquier proyecto conviene considerar la incertidumbre y los riesgos (requisitos, tecnología, dependencias, personas y cambios externos); la formalidad del registro y del seguimiento debe ser proporcional al tamaño, la criticidad y el contexto.
- Cuando se necesite priorizar mitigaciones y contingencias con criterio: saber qué puede salir mal, con qué probabilidad y qué impacto.
- En entornos regulados o críticos (médico, automovilístico, financiero, defensa), cuando las normas sectoriales y el alcance del sistema establezcan requisitos específicos de gestión y evidencia del riesgo.
- A lo largo de todo el ciclo de vida (planificación, ejecución y cierre), no solo al inicio.
- Cuando se quiera mejorar la previsibilidad y la confianza de los stakeholders en el plan de entrega.

## Cómo aplicarla

1. **Identifica riesgos de forma temprana y continua.** Usa risk storming, assumption mapping, pre-mortem, listas de verificación, entrevistas con expertos y revisión de dependencias y tecnologías nuevas.
2. **Analiza los riesgos.** Una matriz de probabilidad e impacto suele ser una herramienta cualitativa u ordinal, no una medición precisa. Cuando existan datos y la decisión lo justifique, utiliza valor monetario esperado (EMV), análisis de sensibilidad o simulación Monte Carlo.
3. **Mantén un registro de riesgos (risk register).** Artefacto único con descripción, probabilidad, impacto, propietario, respuesta, estado y fecha de revisión.
4. **Asigna un propietario y umbrales a cada riesgo.** Cada riesgo tiene un responsable y triggers (indicadores) que disparan la respuesta cuando se activan.
5. **Define estrategias de respuesta.** Para amenazas: evitar, mitigar, transferir (seguros, subcontratación) o aceptar; para oportunidades: explotar, compartir, mejorar o aceptar. Escala/agudiza al nivel superior cuando supera la autoridad del equipo.
6. **Prepara planes de contingencia y fallback.** Qué hacer si el riesgo se materializa, aprobado con antelación.
7. **Aplica un enfoque basado en riesgo.** La profundidad de cada proceso es proporcional al riesgo del proyecto; evita burocracia innecesaria en proyectos de bajo riesgo (ISO/IEC/IEEE 12207:2026).
8. **Monitoriza y revisa constantemente.** Revisa riesgos en planificación, daily, revisión de sprint y retrospectiva; cierra los que ya no aplican y abre los nuevos.
9. **Ordena el trabajo considerando la exposición al riesgo.** Puedes utilizar un backlog ajustado por riesgo y, en contextos SAFe, la categorización ROAM (Resolved, Owned, Accepted, Mitigated) como mecanismo de seguimiento. ROAM no sustituye el análisis, la respuesta ni la aceptación formal del riesgo.

### Frameworks y metodologías relevantes

- **PMBOK Guide, 8.ª edición (PMI, 2025):** edición publicada más reciente según el catálogo oficial consultado; incluye siete dominios de desempeño, entre ellos riesgo, y enfatiza la adaptación al contexto. La séptima edición (2021) es una referencia histórica útil para su principio de riesgo y el dominio de incertidumbre, pero no debe presentarse como la edición actual. Fuente: `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`.
- **PMBOK 6.ª edición (PMI, 2017, histórica):** describe siete procesos de gestión de riesgos del proyecto. Mantener esta referencia solo cuando se explique ese modelo de procesos histórico, no como estructura vigente de la guía.
- **ISO/IEC/IEEE 12207:2026:** procesos del ciclo de vida que incluyen actividades de gestión del riesgo; adaptar el alcance y las evidencias a la edición citada. Fuente: `03-fuentes/ISO-IEC-IEEE 12207-2026.md`.
- **ISO 31000:2018 (ISO):** principios, marco y directrices para integrar la gestión del riesgo en la gobernanza y las actividades de la organización. Es una guía no certificable por sí misma; consultar el estado de revisión antes de citarla como edición vigente. Fuente: `03-fuentes/ISO 31000-2018 - Gestión del riesgo.md`.
- **CMMI v3.0:** utilizar el área de práctica de gestión de riesgos y oportunidades según el dominio y la vista aplicables; no trasladar automáticamente las etiquetas y niveles de capacidad de CMMI v2.0. Fuente: `03-fuentes/CMMI v3.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE):** KA Software Engineering Management — gestión de riesgos del proyecto (identificación, análisis, control, monitoreo). Fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **Cynefin (Snowden, 2002):** clasifica el contexto (obvio, complicado, complejo, caótico, desorden) para decidir cómo gestionar la incertidumbre y el riesgo.
- **Pre-mortem (Klein, 2007):** ejercicio de "imagina que el proyecto fracasó, ¿qué lo causó?" para identificar riesgos antes de empezar.
- **NIST SP 800-30:** guía de evaluación de riesgos para sistemas de información y organizaciones; adaptar su uso al contexto y a la edición citada. Fuente: `03-fuentes/NIST SP 800-30.md`.

### Ejemplo de aplicación

Un equipo desarrolla una API de pagos con un proveedor externo nuevo. Riesgos identificados y registrados en el risk register:

1. **Proveedor no cumple el SLA.** Probabilidad media, impacto alto → **Mitigar:** cláusula SLA contractual, proveedor alternativo identificado, circuit breaker en la integración.
2. **No cumplimiento de PCI-DSS.** Probabilidad baja, impacto crítico → **Mitigar/evitar:** evaluación de cumplimiento con experto externo y *spike* de 2 semanas antes de construir la integración.
3. **Un solo desarrollador conoce el módulo de pagos (bus factor 1).** Probabilidad media, impacto alto → **Mitigar:** pair programming y documentación del módulo; comprobar mediante una tarea de mantenimiento que otras personas pueden asumirlo. El objetivo de que tres personas lo mantengan es una meta ilustrativa, no un resultado automático.

El registro se revisa en cada planificación de sprint. Tras el *spike* de cumplimiento, el riesgo 2 se cierra (Resolved). El riesgo 1 se mantiene abierto con seguimiento mensual del SLA del proveedor.

## Señales de que funciona

- Los riesgos se identifican y revisan a lo largo de todo el ciclo de vida, no solo al inicio.
- Existe un risk register actualizado con propietario, probabilidad, impacto, respuesta y fecha de revisión para cada riesgo.
- Cada riesgo tiene un responsable y triggers que disparan la respuesta cuando se activan.
- Las decisiones de mitigación y contingencia están documentadas y aprobadas con antelación.
- El backlog se ordena considerando la exposición al riesgo (risk-adjusted backlog, ROAM).
- Los riesgos se cierran cuando dejan de aplicar y se abren los nuevos en cada revisión (planificación, daily, revisión de sprint, retrospectiva).
- La profundidad de gestión es proporcional al riesgo del proyecto; no hay burocracia innecesaria en proyectos de bajo riesgo.

## Enlaces

- [[MOC - Gestión y Procesos]]
- [[Estimación, planificación y priorización]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[ISO-IEC-IEEE 12207-2026]]
- [[CMMI v3.0 - Marco de madurez]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
