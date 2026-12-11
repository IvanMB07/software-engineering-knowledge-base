---
tipo: procedure
ambitos: ["operaciones", "gestion"]
estado: draft
fuentes:
  - "[[Scrum Guide - Sprint Retrospective]]"
  - "[[Agile Retrospectives - Derby y Larsen]]"
  - "[[Prime Directive - Norm Kerth]]"
  - "[[ISO/IEC/IEEE 12207 - Ciclo de vida de software]]"
  - "[[IEEE SWEBOK - Gestión de ingeniería de software]]"
---

# Revisiones y Retrospectivas

## Qué es y por qué es importante

**Revisiones** son inspecciones estructuradas de artefactos de trabajo (requisitos, diseño, código, configuración, releases) para detectar defectos, validar conformidad y asegurar calidad antes de avanzar al siguiente paso. Incluyen walkthroughs, inspecciones formales (estilo Fagan) y revisiones por pares (pull request review).

**Retrospectivas** son reuniones cadenciadas en las que el equipo inspecciona su propio proceso, colaboración y formas de trabajar para identificar mejoras. Son el cierre del bucle de inspección y adaptación (inspect & adapt).

Son importantes porque:

- **Detección temprana de defectos**: el coste de corregir un error crece cuanto más tarde se descubre (coste de cambio). Revisar artefactos temprano es más barato que corregir en producción.
- **Mejora continua del proceso**: las retrospectivas convierten la experiencia del equipo en acciones concretas, evitando repetir errores (kaizen).
- **Calidad y conformidad**: proporcionan evidencias de revisión necesarias para auditorías y normas de ciclo de vida (p. ej. procesos de revisión de ISO/IEC/IEEE 12207).
- **Cultura y alineación**: crean un espacio seguro para compartir problemas, alinear expectativas y distribuir aprendizaje entre el equipo.
- **Reducción de incertidumbre**: una revisión de release o de diseño valida supuestos antes de comprometerse con su implementación o despliegue.

## Principios clave y mejores prácticas

### Principios generales

- **Inspecciona el artefacto o el proceso, no a la persona**: crítica al trabajo, nunca al individuo. Aplica el *Prime Directive* de Norm Kerth: todos hicieron lo mejor que pudieron con la información que tenían en ese momento.
- **Cultura sin culpa (blameless)**: el objetivo es aprender y mejorar sistemas/processos, no asignar culpas.
- **Preparación previa**: los participantes leen el artefacto o reúnen datos antes de la reunión; la reunión sirve para discutir y decidir, no para leer por primera vez.
- **Checklists estandarizadas**: listas de verificación por tipo de revisión (código, requisitos, seguridad, despliegue) reducen la variabilidad y el olvido.
- **Datos sobre opiniones**: fundamenta hallazgos en evidencias (logs, métricas, casos de prueba, defectos encontrados).
- **Resultado accionable**: cada revisión/retrospectiva termina con acciones concretas, propietario y fecha de cierre; sin acciones no hay mejora.
- **Seguimiento hasta cierre**: las acciones de mejora se rastrean (tablero, issues) y se verifican en la siguiente cadencia.
- **Separar revisión del producto de retrospectiva del proceso**: la revisión valida el *qué* (artefacto); la retrospectiva valida el *cómo* (equipo y proceso).

### Mejores prácticas por tipo

**Revisiones de código / artefactos**
- Revisión por pares antes del merge (pull request review) con checklist de estilo, seguridad, pruebas y documentación.
- Inspecciones formales para artefactos críticos (arquitectura, seguridad, requisitos regulatorios).
- Revisión de release antes del despliegue a producción (checklist de despliegue, rollback, monitoreo).
- Tiempo boxing: revisiones largas pierden efectividad; preferir revisiones pequeñas y frecuentes.

**Retrospectivas de equipo**
- Cadencia fija (al final de cada sprint en Scrum, o cada 1-2 semanas en Kanban/operaciones).
- Marco de 5 fases (Derby & Larsen): 1) Preparar el escenario, 2) Recopilar datos, 3) Generar ideas, 4) Decidir qué hacer, 5) Cerrar la retrospectiva.
- Máximo 3 acciones de mejora por retrospectiva, con propietario asignado.
- Plantilla blameless post-mortem tras incidentes severos (cronología, causa raíz, factores contribuyentes, acciones).
- Rotación del facilitador para evitar dependencia de una sola persona.

## Metodologías y frameworks relevantes

| Framework / Fuente | Enfoque | Aporte clave |
|---|---|---|
| **Scrum Guide — Sprint Retrospective** | Ágil / Scrum | Retrospectiva obligatoria al final de cada sprint; inspección del proceso, relaciones, herramientas y definición de "hecho". https://scrumguides.org/scrum-guide.html |
| **Agile Retrospectives — Derby & Larsen** | Ágil | Libro de referencia con el marco de 5 fases y dinámicas para cada fase. |
| **Prime Directive — Norm Kerth** | Cultura | Principio blameless que sustenta retrospectivas seguras y productivas. |
| **Inspección formal (Fagan)** | Calidad de software | Método estructurado de inspección de diseño y código para reducir defectos temprano. |
| **Post-mortem blameless — Google SRE** | Operaciones / SRE | Aprendizaje tras incidentes sin culpar a individuos; enfoque en factores contribuyentes del sistema. https://sre.google/sre-book/postmortem-culture/ |
| **ISO/IEC/IEEE 12207:2017** | Ciclo de vida | Procesos de revisión y evaluación a lo largo del ciclo de vida del software. |
| **IEEE SWEBOK (Guide v3)** | Ingeniería de software | Áreas de conocimiento de gestión de procesos y calidad que soportan revisiones y evaluaciones. |
| **Kaizen / mejora continua** | Operaciones | Pequeños cambios incrementales sostenidos en el tiempo, impulsados por el equipo. |
| **FunRetrospective** | Práctica | Catálogo de dinámicas y plantillas de retrospectiva. https://www.funretrospective.com/ |

## Ejemplo de aplicación

Contexto: equipo de desarrollo de software SaaS, sprints de 2 semanas.

1. **Revisión de código (durante el sprint)**: cada funcionalidad se abre como pull request; dos revisores aprueban con checklist de pruebas unitarias, lint, seguridad y documentación antes del merge a `main`.
2. **Sprint Retrospective (final de cada sprint, 45 min)**: facilitador aplica las 5 fases; el equipo identifica que las revisiones de código tardan 3 días en promedio.
3. **Acción de mejora**: establecer revisión de código diaria a las 11:00 y WIP máximo de 2 PR en revisión por persona. Propietario: líder técnico; cierre: próximo sprint.
4. **Post-mortem tras incidente SEV-2**: reunión blameless de 60 min; se documenta cronología, causa raíz (falta de validación de configuración en CI) y 3 acciones con dueño y fecha.
5. **Seguimiento**: en la siguiente retrospectiva se verifica el cierre de las acciones y se mide el tiempo de revisión de PR (objetivo: < 1 día).

## Riesgos y antinatrones

- Retrospectiva sin acciones: se convierte en "reunión de quejas" y el equipo pierde confianza.
- Asignar culpas a individuos: destruye la seguridad psicológica y oculta los problemas reales.
- Revisar solo el producto y nunca el proceso: los mismos defectos de proceso se repiten sprint tras sprint.
- Acciones sin propietario ni fecha: no se cierran y acumulan deuda de mejora.
- Revisiones largas y sin preparación: baja participación y decisiones superficiales.

## Referencias y fuentes trazables

- [Scrum Guide — Sprint Retrospective](https://scrumguides.org/scrum-guide.html) — Scrum.org / Scrum Alliance.
- Derby, E. & Larsen, D. *Agile Retrospectives: Making Good Teams Great* (2006), Pragmatic Bookshelf.
- Kerth, N. *Project Retrospectives: A Handbook for Team Reviews* (2001) — Prime Directive.
- [Google SRE Book — Postmortem Culture](https://sre.google/sre-book/postmortem-culture/).
- Fagan, M. E. "Design and Code Inspections to Reduce Errors in Program Development", IBM Systems Journal (1976).
- ISO/IEC/IEEE 12207:2017 — *Systems and software engineering — Software life cycle processes*.
- IEEE Computer Society — *SWEBOK Guide*, v3 (áreas de Gestión de procesos de ingeniería de software y Calidad de software).
- [FunRetrospective — dinámicas y plantillas](https://www.funretrospective.com/).

## Enlaces

- [[MOC - Procesos, equipo y gestión]]
- [[Gestión de cambios y releases]]
- [[Estrategias de branching y revisión]]
- [[Incidentes y aprendizaje operativo]]
- [[Métricas de flujo y resultados]]
