# Research — proc-004: Trabajo en equipo y colaboración

**Run:** run-20261211-block9-001 | **Concepto:** proc-004 | **Título:** Trabajo en equipo y colaboración
**Tipo:** practice | **Ámbitos:** gestion, equipo | **Estado:** researching
**Destino del borrador:** `02-conocimiento/practicas/Trabajo en equipo y colaboración.md`
**Fuentes consultadas (trazables):** `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`, `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`, `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`, `03-fuentes/CMMI v2.0 - Marco de madurez.md`

---

## 1. Qué es el concepto y por qué es importante

**Definición.** El trabajo en equipo y la colaboración en ingeniería de software es la capacidad de un grupo de personas con roles y habilidades complementarias (desarrolladores, testers, Product Owner, Scrum Master, operaciones, UX, etc.) para coordinarse, compartir conocimiento y tomar decisiones conjuntas con el fin de entregar software que aporte valor.

**Por qué es importante.**
- El software lo construyen personas: productividad, calidad y *time-to-market* dependen más de la interacción del equipo que del desempeño individual.
- La seguridad psicológica (sentirse seguro para hablar, admitir errores y pedir ayuda) es el factor nº 1 de efectividad de equipos según el Proyecto Aristóteles de Google.
- Evita silos de conocimiento y reduce el *bus factor* (riesgo de que un proyecto se detenga si una persona clave se va).
- Acelera la incorporación de nuevos miembros y el mantenimiento a largo plazo.
- Mejora la calidad: la revisión colectiva (code review, pair programming) detecta defectos antes de producción.

---

## 2. Principios clave y mejores prácticas

| Principio / práctica | Qué implica |
|---|---|
| **Equipo autoorganizado y multifuncional** | El equipo decide cómo organizar su trabajo; tiene todas las habilidades necesarias para entregar el incremento sin depender de fuera. |
| **Seguridad psicológica** | Los miembros pueden expresar dudas, errores y desacuerdos sin miedo a represalias (Edmondson; Proyecto Aristóteles). |
| **Team charter / Working agreements** | Reglas explícitas de trabajo: horas core, canales de comunicación, definición de *done*, resolución de conflictos, cómo se toman decisiones. |
| **Etapas de equipo (Tuckman)** | Forming, storming, norming, performing, adjourning; el liderazgo debe adaptarse a cada etapa. |
| **Pair / mob programming** | Dos o más personas trabajan juntas en el mismo código; difunde conocimiento y mejora calidad. |
| **Code review colectivo** | Revisión de cambios por pares antes de fusionar; conocimiento compartido y detección temprana de defectos. |
| **Comunicación con propósito** | Reuniones breves y con objetivo (daily, refinamiento, revisión, retrospectiva); documentación de decisiones para evitar repetir debates. |
| **Habilidades en T** | Profundidad en una especialidad + amplitud para colaborar en otras áreas. |
| **RACI** | Qué roles son Responsable, Responsable de aprobar, Consultado e Informado por decisión clave. |
| **Retrospectivas** | El equipo inspecciona su forma de trabajar y acuerda mejoras concretas cada iteración. |

---

## 3. Metodologías o frameworks relevantes

- **Scrum (PMBOK 7ª, dominio Equipo):** equipo de desarrollo autoorganizado; Scrum Master como *servant leader*; roles Product Owner, Developers, Scrum Master.
- **Kanban:** tablero visual con límites de WIP; colaboración explícita sobre el flujo de trabajo.
- **Extreme Programming:** pair programming, programación en mob, propiedad colectiva del código, integración continua.
- **SAFe / LeSS:** escalado ágil con trenes de equipos y sincronización entre equipos (PI Planning, Scrum of Scrums).
- **Team Topologies (Skelton & Pais, 2019):** tipos de equipo (stream-aligned, enabling, complicated-subsystem, platform) y límites de carga cognitiva.
- **Lencioni, *Las cinco disfunciones de un equipo* (2002):** ausencia de confianza, miedo al conflicto, falta de compromiso, evitación de rendición de cuentas, desatención a los resultados.
- **Modelo GRPI (Rubin):** Goals, Roles, Processes, Interpersonal relationships como diagnóstico de equipo.

---

## 4. Ejemplo de aplicación

Un equipo de 6 desarrolladores + Product Owner + Scrum Master trabaja en sprints de 2 semanas.
- **Working agreement:** daily a las 9:30 (15 min); todo código se fusiona tras aprobación de al menos 2 personas en el pull request; pairing semanal en áreas críticas; retrospectiva cada viernes con 1-2 mejoras acordadas.
- **Riesgo detectado:** un solo desarrollador sabe cómo funciona el módulo de pagos (bus factor 1).
- **Acción:** dos sesiones de pairing + documentación del módulo; después, tres personas pueden mantenerlo.
- **Resultado:** bus factor pasa de 1 a 3; defectos que escapan a producción disminuyen; tiempo de incorporación de un nuevo miembro baja de 4 semanas a 2.

---

## 5. Referencias y fuentes trazables

- **PMBOK 7ª edición (PMI, 2021):** Principio 2 Equipo; Dominio 2 Equipo (team charter, working agreements, Tuckman, skills matrix, pair/mob programming). Fuente: `03-fuentes/PMBOK - Guía de los fundamentos para la dirección de proyectos.md`.
- **SWEBOK Guide v4.0 (IEEE Computer Society):** KA Software Engineering Management — factor humano y dirección de equipos de software. Fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **ISO/IEC 12207:2017:** proceso organizacional Gestión de recursos humanos; procesos de apoyo Documentación (compartir conocimiento). Fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **CMMI v2.0:** áreas de práctica OT (Entrenamiento), KM (Gestión de conocimiento), OPD (Definición de proceso). Fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **Edmondson, A. (1999/2018):** seguridad psicológica en equipos de trabajo.
- **Google, Proyecto Aristóteles (2015-2016):** seguridad psicológica como factor clave de efectividad de equipos.
- **Tuckman, B. (1965):** etapas de desarrollo de equipos (forming, storming, norming, performing).
- **Lencioni, P. (2002):** *Las cinco disfunciones de un equipo*.
- **Skelton, M. & Pais, M. (2019):** *Team Topologies*.
