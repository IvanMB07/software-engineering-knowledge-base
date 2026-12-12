---
tipo: concept
ambitos:
  - arquitectura
  - calidad
  - requisitos
estado: draft
fuentes:
  - [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
  - [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
---


# Atributos de calidad y trade-offs

Los **atributos de calidad** describen propiedades relevantes de un sistema más allá de las funciones que ofrece: cuánto tarda en responder, cómo se comporta ante fallos, qué datos protege, cuánto cuesta modificarlo o cómo interactúan sus usuarios. Son importantes para la arquitectura porque condicionan las estructuras, tecnologías y mecanismos necesarios para satisfacer las expectativas de los stakeholders.

Un **trade-off** aparece cuando una decisión mejora una propiedad, pero perjudica o encarece otra. La arquitectura no consiste en maximizar todos los atributos a la vez, sino en entender cuáles importan en un contexto, expresarlos de forma verificable y justificar los compromisos aceptados.

## De los requisitos a los drivers arquitectónicos

Los requisitos funcionales expresan capacidades o comportamientos esperados. Los requisitos de calidad describen condiciones bajo las que esas capacidades deben funcionar. Las restricciones delimitan el espacio de soluciones: legislación aplicable, presupuesto, tecnologías impuestas, infraestructura disponible o competencias del equipo.

No todo requisito de calidad produce una decisión arquitectónica. Su relevancia depende de su impacto sistémico. Una latencia estricta, la necesidad de operar sin conexión o la separación de datos entre clientes pueden condicionar componentes, comunicación, almacenamiento y despliegue. Una preferencia visual local quizá se resuelva en el diseño de interfaz.

El modelo de calidad de producto de [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] define nueve características: adecuación funcional, eficiencia de desempeño, compatibilidad, capacidad de interacción, fiabilidad, seguridad, mantenibilidad, flexibilidad y seguridad operacional (*safety*). El modelo sirve para organizar la conversación y la evaluación; no establece umbrales universales para cualquier sistema.

## Convertir una cualidad en algo evaluable

Expresiones como «debe ser rápido», «seguro» o «escalable» son insuficientes para orientar una decisión. Conviene concretarlas mediante escenarios de calidad. Un escenario identifica:

1. **Origen del estímulo**: usuario, sistema externo, operador o fallo.
2. **Estímulo**: petición, cambio, carga, ataque o interrupción.
3. **Contexto**: condiciones normales, pico de carga, degradación o mantenimiento.
4. **Respuesta esperada**: comportamiento observable del sistema.
5. **Medida de respuesta**: umbral o criterio que permite evaluar el resultado.

Ejemplo ilustrativo:

| Elemento | Escenario |
|---|---|
| Origen | Usuario autenticado |
| Estímulo | Consulta el historial de pedidos |
| Contexto | Carga ordinaria y base de datos disponible |
| Respuesta | El sistema devuelve los pedidos paginados |
| Medida | El percentil 95 de latencia no supera el objetivo acordado |

El umbral debe proceder de necesidades del producto y de evidencia sobre el contexto. El ejemplo no constituye un SLO recomendado para todos los sistemas.

## Trade-offs habituales

| Tensión | Ejemplo | Pregunta que debe resolverse |
|---|---|---|
| Rendimiento ↔ consistencia | Réplicas de lectura o caché pueden servir datos temporalmente antiguos | ¿Qué operaciones requieren leer el último cambio? |
| Disponibilidad ↔ consistencia | Una partición de red puede obligar a rechazar operaciones o aceptar divergencia temporal | ¿Qué invariantes de negocio no pueden relajarse? |
| Seguridad ↔ usabilidad | Autenticación reforzada añade pasos | ¿Qué nivel de riesgo y fricción es aceptable por operación? |
| Mantenibilidad ↔ rendimiento | Abstracciones pueden introducir llamadas adicionales | ¿Existe una medición que justifique optimizar? |
| Flexibilidad ↔ simplicidad | Generalizar interfaces puede añadir configuración | ¿Hay una variación real que deba soportarse? |
| Fiabilidad ↔ coste | Redundancia y recuperación requieren recursos y operación | ¿Qué impacto de interrupción justifica esa inversión? |
| Aislamiento ↔ latencia | Separar procesos añade saltos de red | ¿El beneficio del aislamiento supera el coste? |

No son leyes físicas ni conflictos inevitables. Una decisión bien diseñada puede mejorar varios atributos a la vez; el trade-off debe demostrarse en el contexto concreto y no asumirse por eslóganes.

## Ejemplo: elegir una estrategia de persistencia

Una aplicación de reservas debe permitir consultar disponibilidad y confirmar una reserva. La consulta puede tolerar una caché breve si la interfaz indica que la disponibilidad debe confirmarse al reservar. La confirmación, en cambio, necesita proteger la invariancia de no asignar dos veces la misma plaza.

La arquitectura puede separar el camino de lectura del de confirmación, pero la decisión debe conservar una operación transaccional o mecanismo de coordinación adecuado en el punto donde se confirma la reserva. Aumentar la velocidad de lectura no justifica debilitar una regla de negocio crítica.

## Cómo usar los atributos al diseñar

1. Identifica stakeholders y sus concerns mediante [[que-es-arquitectura-y-que-decisiones-incluye|Qué es arquitectura y qué decisiones incluye]].
2. Recupera requisitos y restricciones desde [[Requisitos funcionales y no funcionales]] y [[Atributos de calidad y restricciones]].
3. Prioriza escenarios por impacto, probabilidad y coste de incumplimiento.
4. Compara alternativas y explicita sus consecuencias.
5. Define medidas y mecanismos de verificación con las prácticas de calidad pertinentes.
6. Registra decisiones significativas en [[decisiones-arquitectonicas-y-adr|Decisiones arquitectónicas y ADR]].
7. Revisa resultados con métricas y feedback real; los supuestos iniciales pueden cambiar.

## Límites y confusiones frecuentes

- **Atributo no equivale a métrica**: fiabilidad es una propiedad; disponibilidad, tasa de errores o tiempo de recuperación son medidas posibles.
- **Métrica no equivale a objetivo**: medir latencia no establece por sí solo qué latencia es aceptable.
- **Restricción no equivale a preferencia**: una obligación legal puede ser un límite; una tecnología favorita suele ser una preferencia.
- **Calidad no es una puntuación única**: dos sistemas pueden satisfacer necesidades distintas y presentar perfiles diferentes.
- **Optimización local puede perjudicar al sistema**: reducir una latencia aislada puede aumentar complejidad, coste o riesgo en otra parte.

## Enlaces

- [[MOC - Arquitectura]]
- [[que-es-arquitectura-y-que-decisiones-incluye|Qué es arquitectura y qué decisiones incluye]]
- [[Atributos de calidad y restricciones]]
- [[Requisitos funcionales y no funcionales]]
- [[limites-modulos-dependencias|Límites, módulos y dependencias]]
- [[resiliencia-y-tolerancia-a-fallos|Resiliencia y tolerancia a fallos]]
- [[decisiones-arquitectonicas-y-adr|Decisiones arquitectónicas y ADR]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
