---
tipo: methodology
ambitos:
  - gestion
  - metodologias
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
---

# Ciclo de desarrollo y modelos de proceso

## Objetivo

Definir, organizar y ejecutar las actividades de desarrollo de software desde la idea hasta el retiro, estableciendo quién hace qué, cuándo y con qué criterios de entrada y salida, de modo que el rigor del proceso se adapte al contexto, la criticidad y la regulación del proyecto.

## Alcance y contexto

Un **ciclo de desarrollo de software** es la secuencia de actividades que lleva una idea desde el concepto hasta su retirada, incluyendo requisitos, diseño, construcción, verificación, despliegue, operación y mantenimiento. Un **modelo de proceso** es la forma de organizar, secuenciar y repetir esas actividades en un proyecto u organización.

Es importante porque:

- Define **quién hace qué, cuándo y con qué criterios de entrada/salida**, reduciendo improvisación y trabajo duplicado.
- Puede definir **puntos de control (gates)** donde se revisan calidad, alcance y riesgos antes de avanzar; no todos los enfoques ágiles requieren gates formales.
- Permite **adaptar el rigor al contexto**: un sistema médico crítico no se construye igual que un MVP de consumidor.
- Proporciona un **lenguaje común** entre equipo, stakeholders, auditores y proveedores, clave para trazabilidad y cumplimiento (ISO/IEC 12207, IEEE 1074, CMMI).

Sin un modelo de proceso suficientemente explícito, el equipo puede perder visibilidad sobre responsabilidades, criterios y dependencias; el grado de formalización debe adaptarse al contexto ([[SWEBOK Guide v4.0 - IEEE Computer Society]], [[ISO-IEC 12207 - Ciclo de vida del software]]).

El alcance abarca la elección del modelo de ciclo de vida, su documentación en el *Software Development Plan (SDP)* o *Team Working Agreement*, la definición de criterios de entrada y salida por fase, y la mejora continua del proceso.

## Principios

1. **Acordar cómo se trabajará**: seleccionar y documentar el modelo de ciclo de vida y los acuerdos de equipo necesarios antes de iniciar las actividades; el artefacto y su profundidad dependen del proyecto ([[IEEE 1074 - Procesos de ciclo de vida del software]]).
2. **Adaptar al riesgo y contexto** (*tailoring*): la profundidad de cada proceso es proporcional al riesgo del proyecto ([[ISO-IEC 12207 - Ciclo de vida del software]]).
3. **Criterios de entrada y salida explícitos**: cada fase tiene *entry criteria* y *exit criteria* (Definition of Ready / Definition of Done) que ayudan a evaluar si existen condiciones suficientes para avanzar ([[IEEE 1074 - Procesos de ciclo de vida del software]]).
4. **Retroalimentación y mejora continua**: inspeccionar el proceso y adaptarlo (retrospectivas, gate reviews, *process improvement* en CMMI).
5. **Trazabilidad bidireccional**: requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación ([[ISO-IEC 12207 - Ciclo de vida del software]]).

## Fases o etapas

| Modelo | Tipo | Secuencia | Cuándo aplicar | Referencia |
|--------|------|-----------|----------------|------------|
| **Cascada (Waterfall)** | Predictivo | Fases principalmente secuenciales, con revisiones y posibles retornos | Requisitos relativamente estables y cambios controlados | [[IEEE 1074 - Procesos de ciclo de vida del software]], [[ISO-IEC 12207 - Ciclo de vida del software]] |
| **V-Modelo** | Predictivo | Línea en V: verificación y validación paralelas a desarrollo | Sistemas críticos, seguridad, alta calidad requerida | [[IEEE 1074 - Procesos de ciclo de vida del software]] |
| **Espiral** | Iterativo + riesgo | Ciclos repetidos con análisis de riesgo en cada uno | Proyectos grandes, alto riesgo, prototipado | [[SWEBOK Guide v4.0 - IEEE Computer Society]] |
| **Iterativo/Incremental** | Iterativo | Ciclos que entregan funcionalidad parcial creciente | Requisitos parcialmente conocidos | [[SWEBOK Guide v4.0 - IEEE Computer Society]] |
| **Ágil (Scrum/Kanban)** | Adaptativo | Iteraciones cortas o flujo continuo | Requisitos volátiles, tiempo de mercado crítico | [[PMBOK - Guía de los fundamentos para la dirección de proyectos]], [[Cohn - User Stories Applied (2004)]] |
| **Híbrido** | Mixto | Predictivo a nivel release + ágil a nivel sprint | Empresas con regulación y necesidad de agilidad | [[PMBOK - Guía de los fundamentos para la dirección de proyectos]] |

## Artefactos

Por fase o modelo:

| Fase | Artefactos típicos |
|------|--------------------|
| Planeación | *Software Development Plan (SDP)* o *Team Working Agreement*, *Statement of Work*, registro de partes interesadas |
| Requisitos | Especificación de requisitos, historias de usuario con criterios de aceptación, matriz de trazabilidad |
| Diseño | Documentos de diseño, *ADR* (*Architecture Decision Records*), contratos de interfaz/API |
| Construcción | Código fuente, scripts de build, registros de *code review* |
| Verificación | Planes y casos de prueba, informes de defectos, matriz de trazabilidad actualizada |
| Despliegue y operación | Notas de release, runbooks de despliegue y rollback, actas de aceptación |
| Mejora continua | Actas de *gate review*, retrospectivas, métricas del proceso (lead time, defectos, cumplimiento de hitos) |

## Limitaciones

- **El proceso no sustituye al juicio**: un modelo rígido mal aplicado genera burocracia y lento tiempo de mercado; el *tailoring* permite adaptar el proceso al riesgo y al contexto ([[ISO-IEC 12207 - Ciclo de vida del software]]).
- **No elimina el riesgo**: los gates y criterios de entrada/salida reducen el riesgo, pero no lo anulan (requisitos erróneos validados temprano siguen siendo errores).
- **Overhead en proyectos pequeños**: ceremonias y documentación pueden no amortizarse en iniciativas de 1-2 semanas; usar el modelo más ligero que aporte valor.
- **Requiere disciplina y herramientas**: sin un SDP vivo, métricas y trazabilidad bidireccional, el modelo queda en letra muerta.

## Ejemplo práctico

Una startup de tecnología financiera necesita lanzar una app de pagos móvil en 11 semanas, con requisitos volátiles y un equipo de 6 personas. Elige el modelo **Ágil (Scrum)** del cuadro anterior porque el tiempo de mercado es crítico y los requisitos cambian semanalmente.

- **Planeación**: redacta un *Team Working Agreement* de dos páginas (sprints de 2 semanas; *Definition of Ready*: historia INVEST con criterios de aceptación; *Definition of Done*: código revisado, pruebas aprobadas y desplegado a *staging*).
- **Ejecución**: 5 sprints; el *Product Backlog* se prioriza cada viernes; en el *Sprint Review* del mes 1 los stakeholders detectan una falla de seguridad en el flujo de pago y se corrige antes de construir el resto sobre ella.
- **Resultado ilustrativo**: el escenario plantea un MVP en 11 semanas y cuatro releases incrementales; las cifras de defectos y plazo son supuestos del ejemplo, no resultados empíricos ni objetivos universales.

*Contraste*: si el producto fuera software de un dispositivo médico regulado, el mismo equipo elegiría el **V-Modelo** con verificación y validación paralelas y documentación de cumplimiento upfront, aceptando mayor rigidez a cambio de trazabilidad regulatoria.

## Roles y responsabilidades

- **Product Owner / stakeholders**: definen y priorizan requisitos; validan en los puntos de control.
- **Equipo de desarrollo**: ejecuta las fases del ciclo (diseño, construcción, pruebas) y aplica Definition of Done.
- **Scrum Master / líder de proceso**: facilita ceremonias, elimina impedimentos y vela por el cumplimiento del modelo elegido.
- **Arquitecto / técnico líder**: define o facilita la arquitectura base y contribuye a la trazabilidad entre requisitos, diseño y código.
- **QA / pruebas**: verifica calidad en cada gate y valida cumplimiento de criterios de salida.
- **Auditor / cumplimiento**: revisa trazabilidad y alineación con regulaciones aplicables.

## Señales de que funciona

- Los criterios de entrada y salida se cumplen en cada fase sin excepciones sistemáticas.
- Existe un *SDP* o *Team Working Agreement* vivo, revisado en cada hito.
- Los defectos se detectan temprano (shift-left) y no se arrastran entre fases.
- El equipo conoce el modelo vigente y puede explicar quién hace qué y cuándo.
- Hay métricas del proceso (lead time, defectos, cumplimiento de hitos) que sustentan mejoras.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Ciclo de vida y proceso de desarrollo]] — concepto base que esta metodología organiza en procesos.
- [[Ágil Scrum Kanban y cuándo aplican]] — alternativa iterativa frente a los modelos secuenciales.
- [[Gestión de riesgos]] — la elección del modelo depende del riesgo y la incertidumbre del proyecto.
- [[Validación de requisitos]] — puntos de control de requisitos dentro del proceso.
