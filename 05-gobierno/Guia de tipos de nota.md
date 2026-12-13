---
tipo: concept
ambitos: [fundamentos, arquitectura]
estado: draft
---

# Guía de tipos de nota

## Elegir un tipo principal

Clasifica por la responsabilidad central de la nota, no por todas las perspectivas que mencione.

| Tipo | Úsalo para | No confundir con |
|---|---|---|
| concept | Explicar qué es algo y cómo entenderlo. | principle: una regla que guía decisiones. |
| principle | Expresar una regla general y su razón. | practice: actividad concreta de aplicación. |
| pattern | Documentar una solución recurrente a un problema. | architecture: estructura global o significativa del sistema. |
| practice | Explicar una actividad recomendada de trabajo. | procedure: pasos operativos repetibles. |
| methodology | Describir un sistema coordinado de procesos, roles y etapas. | practice aislada. |
| architecture | Explicar organización de componentes y decisiones estructurales. | pattern de alcance local. |
| technology | Explicar una tecnología, plataforma o lenguaje. | tool: instrumento usado por una persona o equipo. |
| tool | Documentar uso, capacidades y límites de una herramienta concreta. | technology subyacente. |
| standard | Explicar norma, protocolo o especificación formal. Incluye protocolos. | tecnología que implementa el estándar. |
| procedure | Indicar cómo completar una operación mediante pasos verificables. | configuration: valores y archivos concretos. |
| configuration | Registrar configuración técnica aplicada a un entorno o versión. | guía general de uso o procedure. |
| case-study | Analizar un caso real o explícitamente hipotético con contexto y resultados. | explicación conceptual genérica. |
| decision | Registrar una decisión concreta, su contexto, alternativas y consecuencias. | comparación sin decisión tomada. |
| map | Orientar navegación entre notas. | nota de conocimiento. |
| source | Registrar una fuente externa reutilizable. | contenido derivado de esa fuente. |

## Distinciones importantes

- procedure = cómo ejecutar; configuration = configuración concreta.
- principle = regla general; practice = actividad para aplicarla.
- methodology = conjunto coordinado; practice = actividad individual.
- architecture = estructura de alto nivel; pattern = solución recurrente acotada.
- standard incluye protocol; no se crea un tipo protocol separado.
- source reemplaza reference; no se crea un tipo reference separado.
- Una nota menciona conceptos de otros tipos sin cambiar su tipo principal. Divide solo si cada parte tiene valor autónomo.
