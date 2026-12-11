# Research — proc-005: Gestión de riesgos

**Run:** run-20261211-block9-001 | **Concepto:** proc-005 | **Título:** Gestión de riesgos
**Tipo:** practice | **Ámbitos:** gestion, riesgos | **Estado:** researching
**Destino del borrador:** `02-conocimiento/practicas/Gestión de riesgos.md`
**Fuentes consultadas (trazables):** `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`, `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`, `03-fuentes/CMMI v2.0 - Marco de madurez.md`, `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`

---

## 1. Qué es el concepto y por qué es importante

**Definición.** La gestión de riesgos en ingeniería de software es el proceso sistemático de identificar, analizar, evaluar, tratar, monitorear y comunicar los eventos inciertos que pueden afectar los objetivos del proyecto: alcance, plazo, coste, calidad, seguridad y valor entregado.

**Por qué es importante.**
- El desarrollo de software es intrínsecamente incierto: requisitos volátiles, tecnología nueva, dependencias de terceros, personas clave y cambio regulatorio.
- Un riesgo no gestionado se convierte en problema inesperado: rework, retrasos, sobrecostes, calidad comprometida o fallos de seguridad.
- Permite decisiones informadas: saber qué puede salir mal, con qué probabilidad y qué impacto, para priorizar mitigaciones y contingencias.
- Es requisito en entornos regulados y críticos (médico, automovilístico, financiero, defensa).
- Mejora la previsibilidad y la confianza de los stakeholders en el plan de entrega.

---

## 2. Principios clave y mejores prácticas

| Principio / práctica | Qué implica |
|---|---|
| **Gestión continua, no solo al inicio** | Los riesgos se identifican, revisan y actualizan a lo largo de todo el ciclo de vida (planificación, ejecución, cierre). |
| **Identificación temprana y continua** | Risk storming, assumption mapping, pre-mortem, listas de verificación, entrevistas con expertos, revisión de dependencias y tecnologías nuevas. |
| **Análisis cualitativo y cuantitativo** | Matriz de riesgos (probabilidad × impacto); cuando procede, valor monetario esperado (EMV) o simulación Monte Carlo. |
| **Registro de riesgos (risk register)** | Artefacto único con descripción, probabilidad, impacto, propietario, respuesta, estado y fecha de revisión. |
| **Propietario de riesgo y umbrales** | Cada riesgo tiene un responsable y triggers (indicadores) que disparan la respuesta cuando se activan. |
| **Estrategias de respuesta (amenazas)** | Evitar, mitigar, transferir (seguros, subcontratación), aceptar; escalar/agudizar cuando supera la autoridad del equipo. |
| **Estrategias de respuesta (oportunidades)** | Explotar, compartir, mejorar, aceptar. |
| **Planes de contingencia y fallback** | Qué hacer si el riesgo se materializa; plan alternativo aprobado con antelación. |
| **Enfoque basado en riesgo (ISO 12207)** | La profundidad de aplicación de cada proceso es proporcional al riesgo del proyecto; no burocracia innecesaria en proyectos de bajo riesgo. |
| **Monitoreo y revisión constantes** | Revisar riesgos en planificación, daily, revisión de sprint y retrospectiva; cerrar riesgos que ya no aplican y abrir los nuevos. |
| **Risk-adjusted backlog y ROAM** | Ordenar el backlog considerando exposición al riesgo; clasificar riesgos como Resolved, Owned, Accepted, Mitigated. |
| **Cost of Delay** | Priorizar riesgos cuya demora tenga mayor coste de oportunidad (Reinertsen). |
| **Análisis de riesgos de seguridad** | Threat modeling, HARA (ISO 26262), requisitos de seguridad (IEC 62304) en sistemas críticos o regulados. |

---

## 3. Metodologías o frameworks relevantes

- **PMBOK 7ª edición (PMI, 2021):** Principio 9 Riesgo; Dominio 8 Incertidumbre (risk storming, spike stories, assumption mapping, cost of delay); prácticas ROAM, pre-mortem, risk burn-down, risk-adjusted backlog. Fuente: `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`.
- **PMBOK 6ª edición (PMI, 2017):** 7 procesos de gestión de riesgos del proyecto (planificar, identificar, realizar análisis cualitativo, realizar análisis cuantitativo, planificar respuestas, implementar respuestas, monitorear riesgos).
- **ISO/IEC 12207:2017:** proceso organizacional Gestión de riesgos; enfoque basado en riesgo; trazabilidad de riesgos a lo largo del ciclo de vida. Fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **ISO 31000:2018 (ISO):** Gestión del riesgo — Principios y directrices aplicables a cualquier organización (marco, proceso de gestión del riesgo, integración en la gobernanza).
- **CMMI v2.0:** área de práctica RSKM (Risk Management), niveles de capacidad 2-3. Fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE):** KA Software Engineering Management — gestión de riesgos del proyecto (identificación, análisis, control, monitoreo). Fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **Cynefin (Snowden, 2002):** clasifica el contexto (obvio, complicado, complejo, caótico, desorden) para decidir cómo gestionar la incertidumbre y el riesgo.
- **Pre-mortem (Klein, 2007):** ejercicio de "imagina que el proyecto fracasó, ¿qué lo causó?" para identificar riesgos antes de empezar.
- **ISO/IEC 27005 / NIST SP 800-30:** gestión de riesgos de seguridad de la información.

---

## 4. Ejemplo de aplicación

Un equipo desarrolla una API de pagos con un proveedor externo nuevo.
Riesgos identificados y registrados en el risk register:
1. **Proveedor no cumple el SLA.** Probabilidad media, impacto alto → **Mitigar:** cláusula SLA contractual, proveedor alternativo identificado, circuit breaker en la integración.
2. **No cumplimiento de PCI-DSS.** Probabilidad baja, impacto crítico → **Mitigar/evitar:** evaluación de cumplimiento con experto externo y *spike* de 2 semanas antes de construir la integración.
3. **Un solo desarrollador conoce el módulo de pagos (bus factor 1).** Probabilidad media, impacto alto → **Mitigar:** pair programming semanal y documentación del módulo para que al menos 3 personas lo mantengan.

El registro se revisa en cada planificación de sprint. Tras el *spike* de cumplimiento, el riesgo 2 se cierra (Resolved). El riesgo 1 se mantiene abierto con seguimiento mensual del SLA del proveedor.

---

## 5. Referencias y fuentes trazables

- **PMBOK 7ª edición (PMI, 2021):** principio Riesgo, dominio Incertidumbre, prácticas de gestión de riesgos ágiles. Fuente: `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`.
- **PMBOK 6ª edición (PMI, 2017):** procesos de gestión de riesgos del proyecto.
- **ISO/IEC 12207:2017:** proceso Gestión de riesgos (grupo de procesos organizacionales). Fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **ISO 31000:2018 (ISO):** Gestión del riesgo — Directrices.
- **CMMI v2.0:** área de práctica RSKM (Risk Management). Fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE Computer Society):** KA Software Engineering Management — gestión de riesgos del proyecto. Fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **Klein, G. (2007):** *Performing a Project Premortem*, Harvard Business Review.
- **Reinertsen, D. (2009):** *The Principles of Product Development Flow* (Cost of Delay).
- **Snowden, D. (2002):** Cynefin framework.
- **ISO/IEC 27005 / NIST SP 800-30:** gestión de riesgos de seguridad de la información.
