---
tipo: methodology
ambitos:
  - gestion
  - metodologias
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Cockburn - Writing Effective Use Cases (2000)]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[Manifesto for Agile Software Development]]"
  - "[[Scrum Guide 2020]]"
  - "[[Kanban Guide May 2025]]"
aliases:
  - "Ágil, Scrum, Kanban y cuándo aplican"
  - "Metodologías ágiles vs predictivas"
---

# Ágil, Scrum, Kanban y cuándo aplican

## Objetivo

Entregar valor temprano y frecuentemente mediante marcos ágiles ligeros, aceptando el cambio de requisitos como algo normal y mejorando la visibilidad y previsibilidad del flujo de trabajo, eligiendo el marco adecuado según el contexto del equipo y el producto.

## Alcance y contexto

**Ágil (Agile)** es un conjunto de valores y principios plasmados en el *Manifiesto Ágil* (2001): individuos e interacciones sobre procesos y herramientas; software funcionando sobre documentación extensiva; colaboración con el cliente sobre negociación de contratos; respuesta al cambio sobre seguimiento de un plan.

**Scrum** es un framework ágil ligero basado en iteraciones fijas llamadas *sprints* de un mes o menos; una duración de una a cuatro semanas es una práctica habitual, no un rango obligatorio. Define tres accountabilities (*Product Owner*, *Scrum Master* y *Developers*), eventos (*Sprint Planning*, *Daily Scrum*, *Sprint Review*, *Sprint Retrospective*) y artefactos (*Product Backlog*, *Sprint Backlog*, *Incremento*).

**Kanban** es un método de gestión de trabajo basado en visualizar el flujo (*kanban board*), limitar el trabajo en curso (*WIP limits*) y mejorar continuamente el *lead time* y *cycle time*, sin iteraciones fijas ni roles obligatorios.

Es importante porque:

- Permite **entregar valor temprano y frecuentemente**, reduciendo el riesgo de construir lo incorrecto ([[Cohn - User Stories Applied (2004)]], [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
- Acepta el **cambio de requisitos** como algo normal, no como excepción costosa ([[PMBOK - Guía de los fundamentos para la dirección de proyectos]]).
- Mejora la **visibilidad y previsibilidad** del flujo de trabajo (Kanban) y el **compromiso del equipo** (Scrum).
- Es uno de varios enfoques utilizados en desarrollo de software; la elección depende del producto, el equipo, la incertidumbre y las restricciones del contexto.

Sin un marco ágil explícito, los equipos entregan valor tarde, resisten el cambio y carecen de visibilidad sobre el progreso real.

## Principios

### Principios del Manifiesto Ágil (2001)

1. Individuos e interacciones sobre procesos y herramientas.
2. Software funcionando sobre documentación extensiva.
3. Colaboración con el cliente sobre negociación de contratos.
4. Respuesta al cambio sobre seguimiento de un plan.

### Principios clave de Scrum

- **Transparencia**: artefactos visibles para todos (*Product Backlog*, *Sprint Backlog*, *Incremento*).
- **Inspección**: revisar el progreso y el producto en *Sprint Review* y *Retrospective*.
- **Adaptación**: ajustar el backlog y el proceso según lo inspeccionado.
- **Time-boxing**: los eventos Scrum tienen timeboxes definidos; el Daily Scrum dura 15 minutos.
- **Autoorganización**: el equipo decide cómo hacer el trabajo, no se le asignan tareas.

### Principios clave de Kanban

- **Visualizar el flujo**: todo el trabajo en un tablero con columnas (por ejemplo: *To Do*, *Doing*, *Review*, *Done*).
- **Limitar el WIP**: máximo de ítems por columna para evitar multitarea y cuellos de botella.
- **Gestionar el flujo**: medir *lead time* y *cycle time*; identificar y eliminar cuellos de botella.
- **Hacer explícitas las políticas de proceso**: Definition of Done por columna, reglas de entrada/salida.
- **Mejorar de forma colaborativa y evolutiva**: cambios pequeños y medibles, no grandes bangs.

## Fases o etapas

| Dimensión | Scrum | Kanban | Scrumban (híbrido) |
|-----------|-------|--------|--------------------|
| **Cadencia** | Sprints fijos (1-4 sem) | Flujo continuo, sin iteraciones | Sprints opcionales + flujo Kanban |
| **Responsabilidades** | Product Owner, Scrum Master y Developers | No prescribe roles específicos | Depende del diseño híbrido |
| **Cambios durante el sprint** | No deben poner en peligro el Sprint Goal; el alcance puede aclararse y renegociarse entre Product Owner y Developers conforme se aprende | El flujo puede admitir cambios según las políticas explícitas y los límites WIP | Según las políticas acordadas |
| **Seguimiento** | Progreso hacia el Sprint Goal; la velocidad puede apoyar previsiones del equipo, pero no es una métrica prescrita por Scrum | Lead time, cycle time, throughput, WIP y edad de los ítems | Combinación según el diseño |
| **Planning** | Sprint Planning al inicio de cada sprint | Bajo demanda (cuando hay capacidad) | Híbrido |
| **Mejor indicado para** | Productos con objetivo por iteración, equipos nuevos al ágil | Operaciones, soporte, mantenimiento, flujo continuo | Equipos que transitan de Scrum a Kanban o viceversa |

## Artefactos

- **Product Backlog**: lista ordenada de elementos de trabajo; las historias de usuario son una técnica frecuente e INVEST una heurística, no un requisito de Scrum.
- **Sprint Backlog** y objetivo del sprint: trabajo comprometido para la iteración.
- **Incremento**: software potencialmente entregable al final de cada sprint.
- **Definition of Done**: criterios compartidos de cuándo un ítem está completo.
- **Tablero Kanban** y límites de WIP: visualización del flujo y cuellos de botella.
- Métricas opcionales: *velocity*, *lead time*, *cycle time* y *throughput*. Scrum no prescribe velocity como métrica; no comparar equipos ni usarla como medida individual de productividad.
- Actas de *retrospective* con acciones de mejora concretas y medibles.

## Limitaciones

- **Scrum puede resultar desproporcionado en iniciativas muy cortas**: valorar si el marco completo aporta más que una coordinación ligera.
- **El trabajo urgente e interruptivo puede tensionar los sprints**: cuando las prioridades cambian continuamente, un flujo Kanban o una política explícita de cambios puede encajar mejor; no es una regla universal.
- **Kanban no impone cadencia de entrega**: equipos sin disciplina pueden dilatar los entregables sin fecha fija.
- **Los marcos ágiles no sustituyen las prácticas técnicas**: sin integración continua ni pruebas adecuadas, aumenta el riesgo de regresiones y el coste de coordinación al crecer el producto y el equipo.
- **Requiere stakeholders disponibles y un Product Owner empoderado**: sin decisiones oportunas, el backlog se estanca.
- **La coordinación entre varios equipos requiere acuerdos adicionales**: dependencias, integración, objetivos y políticas de flujo; pueden utilizarse patrones o marcos de escalado si el contexto los justifica.

## Ejemplo práctico

Una plataforma de comercio electrónico tiene dos equipos con contextos distintos:

- **Equipo A (nuevas funcionalidades):** construye el checkout y el catálogo, con requisitos que cambian cada dos semanas. Adopta **Scrum**: sprints de 2 semanas, *Product Owner* define el *Product Backlog*, *Sprint Planning*, *Daily Scrum* de 15 min, *Sprint Review* con stakeholders y *Sprint Retrospective*. Su velocidad histórica se estabiliza en 28 puntos por sprint y se utiliza únicamente para la previsión de ese equipo; no se compara con la de otros equipos. Entregan 3 versiones en un trimestre.
- **Equipo B (plataforma y soporte):** recibe incidentes y solicitudes de infraestructura sin fecha fija. Adopta **Kanban**: tablero *To Do / Doing / Review / Done*, *WIP limit* de 3 por columna y mide *lead time*. Reduce el *lead time* promedio de 11 a 5 días en seis semanas, sin iteraciones fijas.

Lección: Scrum conviene cuando hay un objetivo por iteración y stakeholders disponibles; Kanban conviene en operaciones, soporte y flujo continuo. Aplicar Scrum al Equipo B habría creado reuniones inútiles; aplicar Kanban al Equipo A habría dejado sin cadencia de entrega.

### Cuándo aplicar Ágil (en general)

- Requisitos volátiles o mal conocidos inicialmente.
- Tiempo de mercado crítico (necesidad de entregas incrementales).
- Stakeholders disponibles para feedback frecuente.
- Equipo con autonomía y madurez para autoorganizarse.

### Cuándo NO aplicar Ágil puro

- Cuando la regulación exige evidencias, trazabilidad o aprobaciones específicas, puede adoptarse un enfoque predictivo o híbrido, o adaptar Agile para satisfacer esos controles; no existe una incompatibilidad automática entre Agile y entornos regulados.
- Equipo distribuido con husos horarios incompatibles para ceremonias síncronas: usar Kanban asíncrono.
- En proyectos muy breves, valorar prácticas ligeras y reducir ceremonias que no aporten valor; uno o dos semanas es un ejemplo orientativo, no un umbral universal.

## Roles y responsabilidades

- **Product Owner**: gestiona y ordena el *Product Backlog* para maximizar el valor. Puede utilizar historias de usuario y criterios de aceptación; INVEST es una heurística de refinamiento, no una exigencia de Scrum.
- **Scrum Master**: facilita eventos Scrum, elimina impedimentos y vela por el cumplimiento del marco y los principios ágiles.
- **Equipo de desarrollo**: autoorganizado, estima y ejecuta el *Sprint Backlog*, entrega el *Incremento* al final de cada sprint.
- **Stakeholders**: participan en el *Sprint Review* para validar el valor entregado y aportar feedback.

## Señales de que funciona

- Entregas incrementales frecuentes con software funcionando al final de cada sprint.
- *Product Backlog* visible y ordenado, con elementos suficientemente claros para que el equipo pueda inspeccionarlos y seleccionarlos; los criterios de aceptación e INVEST son técnicas útiles, no reglas del Scrum Guide.
- *Daily Scrum* de 15 min enfocado en sincronización, no en resolución de problemas.
- *Sprint Review* con stakeholders reales que validan el valor entregado.
- *Retrospective* al final de cada sprint con mejoras concretas y medibles.
- En Kanban, *WIP limits* respetados y *cycle time* estable o disminuyendo.

## Enlaces

- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[ISO-IEC-IEEE 12207-2026]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[CMMI v3.0 - Marco de madurez]]
- [[Ciclo de desarrollo y modelos de proceso]]
