---
tipo: practice
ambitos: ["gestion"]
estado: draft
fuentes:
  - "[[PMBOK - GuÃ­a de los fundamentos para la direcciÃ³n de proyectos]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
aliases:
  - "Gestión de riesgos en proyectos de software"
---


# Gestión de riesgos

## Objetivo

Gestionar de forma sistemática los eventos inciertos que pueden afectar los objetivos del proyecto de software (alcance, plazo, coste, calidad, seguridad y valor entregado): identificarlos, analizarlos, evaluarlos, tratarlos, monitorizarlos y comunicarlos a lo largo de todo el ciclo de vida, para tomar decisiones informadas y evitar que un riesgo no gestionado se convierta en un problema inesperado (rework, retrasos, sobrecostes, calidad comprometida o fallos de seguridad).

## Cuándo aplicarla

- En todo proyecto de desarrollo de software, por su naturaleza intrínsecamente incierta (requisitos volátiles, tecnología nueva, dependencias de terceros, personas clave y cambio regulatorio).
- Cuando se necesite priorizar mitigaciones y contingencias con criterio: saber qué puede salir mal, con qué probabilidad y qué impacto.
- En entornos regulados y críticos (médico, automovilístico, financiero, defensa), donde es requisito.
- A lo largo de todo el ciclo de vida (planificación, ejecución y cierre), no solo al inicio.
- Cuando se quiera mejorar la previsibilidad y la confianza de los stakeholders en el plan de entrega.

## Cómo aplicarla

1. **Identifica riesgos de forma temprana y continua.** Usa risk storming, assumption mapping, pre-mortem, listas de verificación, entrevistas con expertos y revisión de dependencias y tecnologías nuevas.
2. **Analiza los riesgos.** Aplica una matriz de riesgos (probabilidad × impacto); cuando proceda, usa valor monetario esperado (EMV) o simulación Monte Carlo para el análisis cuantitativo.
3. **Mantén un registro de riesgos (risk register).** Artefacto único con descripción, probabilidad, impacto, propietario, respuesta, estado y fecha de revisión.
4. **Asigna un propietario y umbrales a cada riesgo.** Cada riesgo tiene un responsable y triggers (indicadores) que disparan la respuesta cuando se activan.
5. **Define estrategias de respuesta.** Para amenazas: evitar, mitigar, transferir (seguros, subcontratación) o aceptar; para oportunidades: explotar, compartir, mejorar o aceptar. Escala/agudiza al nivel superior cuando supera la autoridad del equipo.
6. **Prepara planes de contingencia y fallback.** Qué hacer si el riesgo se materializa, aprobado con antelación.
7. **Aplica un enfoque basado en riesgo.** La profundidad de cada proceso es proporcional al riesgo del proyecto; evita burocracia innecesaria en proyectos de bajo riesgo (ISO/IEC 12207).
8. **Monitoriza y revisa constantemente.** Revisa riesgos en planificación, daily, revisión de sprint y retrospectiva; cierra los que ya no aplican y abre los nuevos.
9. **Ordena el backlog por exposición al riesgo.** Usa risk-adjusted backlog y clasifica riesgos como Resolved, Owned, Accepted, Mitigated (ROAM); prioriza por Cost of Delay.

### Frameworks y metodologías relevantes

- **PMBOK 7ª edición (PMI, 2021):** principio 9 Riesgo; Dominio 8 Incertidumbre (risk storming, spike stories, assumption mapping, cost of delay); prácticas ROAM, pre-mortem, risk burn-down, risk-adjusted backlog. Fuente: `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`.
- **PMBOK 6ª edición (PMI, 2017):** 7 procesos de gestión de riesgos del proyecto (planificar, identificar, realizar análisis cualitativo, realizar análisis cuantitativo, planificar respuestas, implementar respuestas, monitorear riesgos).
- **ISO/IEC 12207:2017:** proceso organizacional Gestión de riesgos; enfoque basado en riesgo; trazabilidad de riesgos a lo largo del ciclo de vida. Fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **ISO 31000:2018 (ISO):** Gestión del riesgo — Principios y directrices aplicables a cualquier organización; marco, proceso de gestión del riesgo e integración en la gobernanza.
- **CMMI v2.0:** área de práctica RSKM (Risk Management), niveles de capacidad 2-3. Fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE):** KA Software Engineering Management — gestión de riesgos del proyecto (identificación, análisis, control, monitoreo). Fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **Cynefin (Snowden, 2002):** clasifica el contexto (obvio, complicado, complejo, caótico, desorden) para decidir cómo gestionar la incertidumbre y el riesgo.
- **Pre-mortem (Klein, 2007):** ejercicio de "imagina que el proyecto fracasó, ¿qué lo causó?" para identificar riesgos antes de empezar.
- **ISO/IEC 27005 / NIST SP 800-30:** gestión de riesgos de seguridad de la información.

### Ejemplo de aplicación

Un equipo desarrolla una API de pagos con un proveedor externo nuevo. Riesgos identificados y registrados en el risk register:

1. **Proveedor no cumple el SLA.** Probabilidad media, impacto alto → **Mitigar:** cláusula SLA contractual, proveedor alternativo identificado, circuit breaker en la integración.
2. **No cumplimiento de PCI-DSS.** Probabilidad baja, impacto crítico → **Mitigar/evitar:** evaluación de cumplimiento con experto externo y *spike* de 2 semanas antes de construir la integración.
3. **Un solo desarrollador conoce el módulo de pagos (bus factor 1).** Probabilidad media, impacto alto → **Mitigar:** pair programming semanal y documentación del módulo para que al menos 3 personas lo mantengan.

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

- [[MOC - Procesos, equipo y gestión]]
- [[Estimación, planificación y priorización]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
