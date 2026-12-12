---
tipo: practice
ambitos: [gestion]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[Tuckman 1965 - Developmental Sequence in Small Groups]]"
  - "[[Tuckman and Jensen 1977 - Stages of Small-Group Development Revisited]]"
  - "[[Team Topologies - Skelton and Pais]]"
  - "[[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]]"
  - "[[Lencioni 2002 - The Five Dysfunctions of a Team]]"
  - "[[LeSS Framework]]"
  - "[[SAFe Framework - Agile Release Trains and PI Planning]]"
  - "[[Scrum Guide 2020]]"
  - "[[Kanban Guide May 2025]]"
aliases:
  - "Trabajo en equipo"
---


# Trabajo en equipo y colaboración

## Objetivo

Permitir que un grupo de personas con roles y habilidades complementarias se coordine, comparta conocimiento y tome decisiones conjuntas para entregar software que aporte valor. El objetivo es que la entrega de valor dependa menos de esfuerzos individuales aislados y más de la coordinación, el aprendizaje compartido y la responsabilidad colectiva, reduciendo silos de conocimiento y riesgos de concentración.

## Cuándo aplicarla

- Cuando el software lo construya un equipo de más de una persona con roles complementarios (desarrolladores, testers, Product Owner, Scrum Master, operaciones, UX, etc.).
- Cuando se quiera reducir el riesgo de que un proyecto se detenga si una persona clave se va (*bus factor* bajo).
- Cuando se necesite acelerar la incorporación de nuevos miembros y el mantenimiento a largo plazo.
- Cuando se busque mejorar la calidad mediante revisión colectiva (code review, pair programming).
- Siempre que se quiera fortalecer la seguridad psicológica del equipo para que sus miembros expresen dudas, errores y desacuerdos sin miedo a represalias.

## Cómo aplicarla

1. **Constituye un equipo con autonomía y capacidades adecuadas.** El equipo decide cómo organizar su trabajo, reúne las habilidades necesarias en la medida viable y gestiona explícitamente las dependencias externas.
2. **Fomenta la seguridad psicológica.** Los miembros pueden expresar dudas, errores y desacuerdos sin miedo a represalias; este concepto se ha estudiado en equipos de trabajo y se relaciona con conductas de aprendizaje ([[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]]).
3. **Define un team charter / working agreements.** Reglas explícitas de trabajo: horas core, canales de comunicación, definición de *done*, resolución de conflictos y cómo se toman las decisiones.
4. **Utiliza el modelo de Tuckman como heurística de observación ([[Tuckman 1965 - Developmental Sequence in Small Groups]]; [[Tuckman and Jensen 1977 - Stages of Small-Group Development Revisited]])** (forming, storming, norming, performing, adjourning). Las etapas no son una secuencia universal ni necesariamente lineal; un equipo puede volver a fases anteriores cuando cambian sus miembros o el contexto.
5. **Usa pair / mob programming.** Dos o más personas trabajan juntas en el mismo código para difundir conocimiento y pueden mejorar la calidad mediante revisión continua.
6. **Realiza code review colectivo.** Revisión de cambios por pares antes de fusionar; conocimiento compartido y detección temprana de defectos.
7. **Mantén comunicación con propósito.** Reuniones breves y con objetivo (daily, refinamiento, revisión, retrospectiva); documentación de decisiones para evitar repetir debates.
8. **Desarrolla habilidades en T.** Profundidad en una especialidad más amplitud para colaborar en otras áreas.
9. **Aplica RACI cuando aporte claridad.** Define quién es Responsible (ejecuta), Accountable (responde por el resultado y toma la decisión final), Consulted (aporta criterio) e Informed (recibe información) para cada actividad o decisión relevante.
10. **Haz retrospectivas.** El equipo inspecciona su forma de trabajar y acuerda mejoras concretas cada iteración.

### Frameworks y metodologías relevantes

- **Scrum:** equipo multifuncional con las accountabilities Product Owner, Scrum Master y Developers; el marco define responsabilidades y eventos, no obliga a una única estructura organizativa externa.
- **Kanban:** tablero visual con límites de WIP; colaboración explícita sobre el flujo de trabajo.
- **Extreme Programming:** pair programming, programación en mob, propiedad colectiva del código, integración continua.
- **SAFe:** utiliza Agile Release Trains y PI Planning para coordinar varios equipos alrededor de un flujo de valor ([[SAFe Framework - Agile Release Trains and PI Planning]]).
- **LeSS:** adapta Scrum a varios equipos que trabajan sobre un producto y un Product Backlog común; sus mecanismos de coordinación no son PI Planning ni Agile Release Trains ([[LeSS Framework]]).
- **Team Topologies (Skelton y Pais, 2019; segunda edición 2025):** cuatro tipos de equipo (stream-aligned, enabling, complicated-subsystem y platform) y patrones de interacción; utilizar el modelo considerando flujo de valor y carga cognitiva ([[Team Topologies - Skelton and Pais]]).
- **Lencioni, *The Five Dysfunctions of a Team* (2002):** ausencia de confianza, miedo al conflicto, falta de compromiso, evitación de la rendición de cuentas y desatención a los resultados. Es un modelo práctico de divulgación, no una taxonomía científica universal ([[Lencioni 2002 - The Five Dysfunctions of a Team]]).

### Ejemplo de aplicación

Un equipo de 6 desarrolladores + Product Owner + Scrum Master trabaja en sprints de 2 semanas.

- **Working agreement (política ilustrativa del equipo):** daily a las 9:30 (15 min); los cambios críticos requieren dos aprobaciones y el resto sigue la política de revisión del repositorio; pairing semanal en áreas críticas; retrospectiva cada viernes con 1-2 mejoras acordadas.
- **Riesgo detectado:** un solo desarrollador sabe cómo funciona el módulo de pagos (bus factor 1).
- **Acción:** dos sesiones de pairing + documentación del módulo; después, tres personas pueden mantenerlo.
- **Resultado hipotético del ejemplo:** más personas pueden mantener el módulo y se espera reducir el riesgo de dependencia de una sola persona; cualquier mejora en defectos o tiempo de incorporación debe medirse antes y después.

## Señales de que funciona

- Los miembros expresan dudas, errores y desacuerdos sin miedo a represalias (seguridad psicológica).
- Más de una persona puede mantener cada módulo crítico; el umbral objetivo de bus factor se define según criticidad y tamaño del equipo.
- La política de revisión se aplica de forma consistente y exige revisores adicionales cuando la criticidad o el riesgo lo justifican.
- Las decisiones quedan documentadas y no se repiten debates previos.
- La incorporación de un nuevo miembro se acelera (p. ej. de 4 semanas a 2).
- Aumenta la detección de defectos antes de integrar cambios; medir la tendencia y los defectos escapados.
- El equipo acuerda y cierra mejoras concretas en cada retrospectiva.

## Enlaces

- [[MOC - Gestión y Procesos]]
- [[Revisiones y retrospectivas]]
- [[Ágil, Scrum, Kanban y cuándo aplican]]
- [[Tuckman 1965 - Developmental Sequence in Small Groups]]
- [[Lencioni 2002 - The Five Dysfunctions of a Team]]
- [[Edmondson 1999 - Psychological Safety and Learning Behavior in Work Teams]]
- [[Team Topologies - Skelton and Pais]]
- [[LeSS Framework]]
- [[SAFe Framework - Agile Release Trains and PI Planning]]