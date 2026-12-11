---
tipo: procedure
ambitos: ["operaciones", "gestion"]
estado: draft
version: ""
fuentes:
  - "[[Scrum Guide - Sprint Retrospective]]"
  - "[[Agile Retrospectives - Derby y Larsen]]"
  - "[[Prime Directive - Norm Kerth]]"
  - "[[ISO/IEC/IEEE 12207 - Ciclo de vida de software]]"
  - "[[IEEE SWEBOK - Gestión de ingeniería de software]]"
---

# Revisiones y retrospectivas

## Objetivo

Inspeccionar artefactos de trabajo y el propio proceso del equipo para detectar defectos, validar conformidad y asegurar calidad, convirtiendo la experiencia en mejoras concretas (inspección y adaptación) sin asignar culpas a las personas.

## Prerequisitos

- Un equipo con artefactos de trabajo definidos (requisitos, diseño, código, configuración, releases).
- Un canal o tablero donde registrar acciones de mejora con propietario y fecha de cierre.
- Un facilitador para la retrospectiva (puede rotar entre miembros del equipo).
- Disponibilidad de datos y evidencias (logs, métricas, casos de prueba, defectos encontrados) para fundamentar hallazgos.

## Pasos

### Para revisiones de artefactos (código, requisitos, diseño, release)

1. **Selecciona el artefacto y el tipo de revisión.** Código (pull request), requisitos, diseño, arquitectura, seguridad o revisión de release antes del despliegue a producción.
2. **Prepara con antelación.** Los participantes leen el artefacto o reúnen datos antes de la reunión; la reunión sirve para discutir y decidir, no para leer por primera vez.
3. **Aplica una checklist estandarizada.** Listas de verificación por tipo de revisión (código, requisitos, seguridad, despliegue) reducen la variabilidad y el olvido.
4. **Revisa el artefacto, no a la persona.** Crítica al trabajo, nunca al individuo. Aplica el *Prime Directive* de Norm Kerth: todos hicieron lo mejor que pudieron con la información que tenían en ese momento.
5. **Fundamenta hallazgos en datos.** Evidencia (logs, métricas, pruebas, defectos) sobre opiniones.
6. **Acuerda acciones concretas.** Cada revisión termina con acciones, propietario y fecha de cierre; sin acciones no hay mejora.
7. **Time-boxea.** Las revisiones largas pierden efectividad; preferir revisiones pequeñas y frecuentes.

### Para retrospectivas de equipo

1. **Fija una cadencia.** Al final de cada sprint en Scrum, o cada 1-2 semanas en Kanban/operaciones.
2. **Aplica el marco de 5 fases (Derby & Larsen).** 1) Preparar el escenario, 2) Recopilar datos, 3) Generar ideas, 4) Decidir qué hacer, 5) Cerrar la retrospectiva.
3. **Limita las acciones.** Máximo 3 acciones de mejora por retrospectiva, con propietario asignado.
4. **Haz un post-mortem blameless tras incidentes severos.** Cronología, causa raíz, factores contribuyentes, acciones.
5. **Rota el facilitador.** Evita dependencia de una sola persona.
6. **Separa revisión del producto de retrospectiva del proceso.** La revisión valida el *qué* (artefacto); la retrospectiva valida el *cómo* (equipo y proceso).
7. **Realiza seguimiento hasta cierre.** Las acciones de mejora se rastrean (tablero, issues) y se verifican en la siguiente cadencia.

## Verificación

- Cada revisión de artefacto termina con aprobación documentada o lista de acciones pendientes antes del merge/despliegue.
- Cada retrospectiva produce como máximo 3 acciones de mejora con propietario y fecha de cierre.
- Las acciones de mejora se verifican como cerradas en la siguiente cadencia de revisión o retrospectiva.
- El equipo reporta detección temprana de defectos (coste de cambio reducido al revisar temprano).
- Existen evidencias de revisión para auditorías y normas de ciclo de vida (ISO/IEC/IEEE 12207).

## Recuperación ante errores

- **Retrospectiva sin acciones (reunión de quejas).** Reenfoca la siguiente retrospectiva en generar máximo 3 acciones con propietario y fecha; si el equipo pierde confianza, restaura la seguridad psicológica aplicando el Prime Directive.
- **Asignar culpas a individuos.** Detén la reunión, restablece el enfoque blameless (procesos y sistemas, no personas) y reanuda inspeccionando el artefacto o el proceso, no a la persona.
- **Revisar solo el producto y nunca el proceso.** Introduce retrospectivas de proceso con la cadencia definida para romper la repetición de defectos de proceso sprint tras sprint.
- **Acciones sin propietario ni fecha.** Asigna propietario y fecha de cierre a cada acción; las que no se cierran se revisan como bloqueo en la siguiente cadencia.
- **Revisiones largas y sin preparación.** Reduce el tamaño de los artefactos a revisar, exige lectura previa y aplica time-box estricto.

## Enlaces

- [[MOC - Procesos, equipo y gestión]]
- [[Gestión de cambios y releases]]
- [[Estrategias de branching y revisión]]
- [[Incidentes y aprendizaje operativo]]
- [[Métricas de flujo y resultados]]