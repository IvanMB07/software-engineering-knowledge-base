---
tipo: procedure
ambitos:
  - devops
  - gestion
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[Kerth - Project Retrospectives]]"
  - "[[Derby Larsen Horowitz - Agile Retrospectives Second Edition]]"
---


# Revisiones y retrospectivas

## Objetivo

Inspeccionar artefactos de trabajo y el propio proceso del equipo para detectar defectos, evaluar la conformidad y contribuir a la calidad, convirtiendo la experiencia en mejoras concretas (inspección y adaptación) sin asignar culpas a las personas.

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
4. **Revisa el artefacto, no a la persona.** Formula observaciones sobre el trabajo, el contexto y las decisiones, no ataques personales. La *Prime Directive* de Norm Kerth invita a asumir que las personas actuaron con la información y el contexto disponibles y con intención de hacer lo mejor posible; es una pauta de facilitación, no una exención de responsabilidad.
5. **Fundamenta hallazgos en datos.** Evidencia (logs, métricas, pruebas, defectos) sobre opiniones.
6. **Registra la decisión y las acciones necesarias.** Una revisión deja constancia de aprobación, rechazo o cambios pendientes; cuando haya acciones, asigna propietario y fecha de cierre.
7. **Time-boxea.** Las revisiones largas pierden efectividad; preferir revisiones pequeñas y frecuentes.

### Para retrospectivas de equipo

1. **Fija una cadencia.** En Scrum, al final del sprint; en Kanban u operaciones, establece una frecuencia que permita inspeccionar el flujo sin imponer iteraciones artificiales (por ejemplo, cada una o dos semanas como punto de partida).
2. **Utiliza como guía el flujo de cinco pasos de Derby y Larsen.** 1) Preparar el escenario (*set the stage*), 2) Recopilar datos (*gather data*), 3) Generar insights (*generate insights*), 4) Decidir qué hacer (*decide what to do*), 5) Cerrar la retrospectiva (*close the retrospective*). Es una estructura de facilitación adaptable, no una secuencia normativa.
3. **Limita las acciones.** Como heurística, limitar el número de acciones simultáneas (por ejemplo, una a tres) y asignar un propietario a cada una.
4. **Haz un post-mortem blameless tras incidentes severos.** Cronología, causa raíz, factores contribuyentes, acciones.
5. **Rota el facilitador.** Evita dependencia de una sola persona.
6. **Separa revisión del producto de retrospectiva del proceso.** La revisión valida el *qué* (artefacto); la retrospectiva valida el *cómo* (equipo y proceso).
7. **Realiza seguimiento hasta cierre.** Las acciones de mejora se rastrean (tablero, issues) y se verifican en la siguiente cadencia.

## Verificación

- Cada revisión de artefacto termina con aprobación documentada o lista de acciones pendientes antes del merge/despliegue.
- Cada retrospectiva produce un conjunto pequeño y priorizado de acciones; limitarlo a tres puede utilizarse como heurística, no como máximo normativo.
- Las acciones de mejora se verifican como cerradas en la siguiente cadencia de revisión o retrospectiva.
- El equipo observa tendencias de defectos detectados antes de integrar, defectos escapados y retrabajo; no atribuir causalidad a una práctica sin comparar datos y contexto.
- Existen evidencias de revisión para auditorías y normas de ciclo de vida (ISO/IEC/IEEE 12207).

## Recuperación ante errores

- **Retrospectiva sin acciones (reunión de quejas).** Reenfoca la siguiente retrospectiva en acordar un conjunto pequeño y priorizado de acciones con propietario y fecha; una a tres puede servir como heurística, no como máximo obligatorio. Si el equipo pierde confianza, trabaja sobre las condiciones de seguridad psicológica y aplica la Prime Directive como pauta de facilitación.
- **Asignar culpas a individuos.** Detén la reunión, restablece el enfoque blameless (procesos y sistemas, no personas) y reanuda inspeccionando el artefacto o el proceso, no a la persona.
- **Revisar solo el producto y nunca el proceso.** Introduce retrospectivas de proceso con la cadencia definida para romper la repetición de defectos de proceso sprint tras sprint.
- **Acciones sin propietario ni fecha.** Asigna propietario y fecha de cierre a cada acción; las que no se cierran se revisan como bloqueo en la siguiente cadencia.
- **Revisiones largas y sin preparación.** Reduce el tamaño de los artefactos a revisar, exige lectura previa y aplica time-box estricto.

## Artefactos

- Actas de revisión de código/pull requests con comentarios y decisiones de aprobación o rechazo.
- Checklists de revisión por tipo de artefacto (código, requisitos, diseño, seguridad, despliegue).
- Actas de retrospectiva de equipo con las acciones de mejora acordadas, propietario y fecha de cierre.
- Tablero o registro de acciones de mejora con estado (pendiente, en curso, cerrada) y seguimiento de cierre.
- Cronología y análisis de causa raíz de post-mortems tras incidentes severos.

## Limitaciones

- **El Prime Directive no elimina la responsabilidad individual por negligencia grave o conducta intencional; aplica a errores de juicio en contexto, no a incumplimientos deliberados.**
- **Las retrospectivas no sustituyen a las revisiones de artefactos:** inspeccionan el proceso, no validan la corrección de un artefacto específico.
- **Un límite de tres acciones puede quedarse corto tras incidentes complejos; prioriza las de mayor impacto y registra el resto para revisiones posteriores.**
- **Requiere datos fiables:** sin métricas, logs o registros de defectos, las decisiones se basan en opiniones y el riesgo de acciones erróneas aumenta.

## Ejemplo práctico

Contexto: equipo de desarrollo de una plataforma de reservas con sprints de dos semanas.

**Retrospectiva de fin de sprint (cinco pasos, Derby y Larsen):**

1. **Preparar el escenario:** el facilitador recuerda el Prime Directive y establece el objetivo: mejorar la fluidez del sprint sin asignar culpas.
2. **Recopilar datos:** el equipo revisa el tablero y observa que 4 de 8 historias quedaron en "Revisión" al final del sprint y 2 defectos escaparon a producción.
3. **Generar ideas:** se identifican causas — el revisor senior es cuello de botella y no hay pruebas automáticas en la rama de feature.
4. **Decidir qué hacer (máximo 3 acciones):**
   - Acción 1: establecer límite de WIP de 2 en la columna "Revisión" y rotar el revisor cada semana (propietario: lead técnico, cierre: próximo sprint).
   - Acción 2: añadir un paso de pruebas unitarias obligatorias en el pull request antes de pedir revisión (propietario: QA, cierre: próxima semana).
   - Acción 3: programar un post-mortem blameless de los 2 defectos en producción (propietario: dueño del incidente, cierre: 3 días).
5. **Cerrar la retrospectiva:** se acuerda verificar las 3 acciones en la retrospectiva del siguiente sprint.

**Resultado hipotético:** en el siguiente sprint, el equipo espera reducir la acumulación en revisión y los defectos escapados. La mejora debe comprobarse con datos; no se presupone que los defectos lleguen a cero. Las acciones se marcan como cerradas cuando existe evidencia.

## Enlaces

- [[MOC - Gestión y Procesos]]
- [[Gestión de cambios y releases]]
- [[Estrategias de branching y revisión]]
- [[Incidentes y aprendizaje operativo]]
- [[Métricas de flujo y resultados]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC-IEEE 12207-2026]]
- [[CMMI v3.0 - Marco de madurez]]
