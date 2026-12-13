---
tipo: concept
ambitos:
  - requisitos
  - calidad
  - arquitectura
estado: draft
fuentes:
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
---


# Atributos de calidad y restricciones

Los **atributos de calidad** describen propiedades del sistema que condicionan la experiencia de sus usuarios, la operación y la evolución: rendimiento, fiabilidad, seguridad, mantenibilidad, compatibilidad o flexibilidad, entre otras. Las **restricciones** son condiciones del entorno que limitan las soluciones admisibles, como obligaciones legales, presupuesto, tecnologías impuestas o infraestructura disponible.

Los atributos de calidad y las restricciones influyen en las decisiones arquitectónicas, pero no son equivalentes. Un atributo expresa una propiedad que debe especificarse y evaluarse; una restricción establece un límite o condición que la solución debe respetar.

## Modelo de calidad vigente

La referencia actual del modelo de calidad de producto es **ISO/IEC 25010:2023**, segunda edición. Sustituye a ISO/IEC 25010:2011, que figura como retirada. La edición 2023 define nueve características:

| Característica | Pregunta orientativa |
|---|---|
| Adecuación funcional (*functional suitability*) | ¿Las funciones cubren las necesidades previstas y producen resultados correctos? |
| Eficiencia de desempeño (*performance efficiency*) | ¿Qué tiempos, capacidad y recursos requiere el sistema? |
| Compatibilidad (*compatibility*) | ¿Puede coexistir e interoperar con otros productos o sistemas? |
| Capacidad de interacción (*interaction capability*) | ¿Pueden los usuarios reconocer, aprender y utilizar las funciones en su contexto? |
| Fiabilidad (*reliability*) | ¿Mantiene el comportamiento esperado y se recupera ante fallos? |
| Seguridad (*security*) | ¿Protege información y operaciones frente a accesos y acciones no autorizados? |
| Mantenibilidad (*maintainability*) | ¿Puede analizarse, modificarse, probarse y evolucionar con un coste controlado? |
| Flexibilidad (*flexibility*) | ¿Puede adaptarse, escalarse, instalarse o sustituirse en los contextos previstos? |
| Seguridad operacional (*safety*) | ¿Identifica y controla riesgos que podrían producir daños inaceptables? |

Las características agrupan subcaracterísticas que ayudan a especificar y evaluar propiedades. El modelo no prescribe métricas ni umbrales universales: estos deben derivarse del producto, sus stakeholders y el contexto de uso.

La nota [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] registra la referencia vigente. La fuente histórica [[ISO-IEC 25010 - Calidad de sistemas y software]] corresponde a la edición 2011 y debe consultarse como antecedente, no como modelo actual.

## Atributos, requisitos y métricas

Un atributo no se convierte en requisito verificable hasta que se concreta. «El sistema debe ser rápido» no indica qué operación importa, bajo qué carga ni qué tiempo es aceptable.

Una especificación útil identifica:
- **Objeto**: operación, componente o sistema evaluado.
- **Contexto**: carga, entorno, perfil de usuario y condiciones de operación.
- **Medida**: métrica que representa la propiedad.
- **Umbral**: valor o condición de aceptación.
- **Prioridad**: importancia para los stakeholders.
- **Verificación**: prueba, análisis o evidencia que permitirá evaluarlo.

Ejemplo ilustrativo:

| Atributo | Medida | Umbral | Verificación |
|---|---|---|---|
| Rendimiento | Latencia P95 de consulta | Objetivo acordado para la carga prevista | Prueba de carga representativa |
| Fiabilidad | Tasa de operaciones fallidas | Límite acordado por periodo | Métricas operativas |
| Recuperabilidad | Tiempo de restauración | RTO aprobado por negocio | Ejercicio de recuperación |
| Mantenibilidad | Violaciones de dependencias entre módulos | Sin ciclos prohibidos | Regla automatizada de arquitectura |

Los valores concretos deben justificarse mediante necesidades y pruebas del sistema. Los números de ejemplo no son recomendaciones generales.

## Restricciones

Las restricciones pueden proceder de distintas fuentes:

| Categoría | Ejemplos | Posible impacto |
|---|---|---|
| Tecnológica | Lenguaje, plataforma, proveedor o versión obligatoria | Limita frameworks, despliegue e integración |
| Legal y regulatoria | Protección de datos, retención, sector regulado | Condiciona almacenamiento, acceso y auditoría |
| Contractual | SLA, formatos de integración o compromisos con clientes | Impone objetivos y compatibilidad |
| Económica | Presupuesto inicial y coste operativo | Condiciona redundancia, licencias y escalado |
| Temporal | Fecha límite o ventana de migración | Afecta alcance y secuencia de entrega |
| Organizativa | Competencias, ownership y estructura de equipos | Influye en límites y operación |
| Legado | Sistemas, datos y contratos existentes | Requiere compatibilidad y migración |
| Física y geográfica | Latencia, ubicación, conectividad o hardware | Condiciona topología y despliegue |

Una restricción puede ser negociable o revisable por quien tenga autoridad para ello; lo importante es documentar su origen, alcance y responsable. No debe presentarse una preferencia personal como obligación externa.

## Atributos frente a restricciones

| Dimensión | Atributo de calidad | Restricción |
|---|---|---|
| Naturaleza | Propiedad que se especifica y evalúa | Condición que limita alternativas |
| Ejemplo | La consulta debe responder dentro de un objetivo acordado | Los datos deben residir en una región determinada |
| Evaluación | Medida, escenario y umbral | Evidencia de cumplimiento |
| Gestión | Priorizar, equilibrar y mejorar | Cumplir, negociar o gestionar excepción autorizada |
| Relación con arquitectura | Impulsa decisiones y trade-offs | Delimita el espacio de diseño |

Una restricción también puede afectar a la calidad. Por ejemplo, una región de despliegue obligatoria puede influir en latencia o disponibilidad. La distinción se refiere a la naturaleza de la condición, no a que sean independientes.

## Trade-offs arquitectónicos

Las decisiones pueden favorecer un atributo y afectar a otro:

- Replicar datos puede mejorar disponibilidad y latencia de lectura, pero complica la consistencia.
- Cifrar y validar comunicaciones protege información, aunque consume recursos y añade trabajo operativo.
- Separar servicios puede facilitar escalado independiente, pero añade latencia y fallos parciales.
- Añadir abstracciones puede facilitar sustitución y pruebas, pero también aumentar complejidad.
- Mantener una única unidad desplegable puede simplificar operación, aunque limita el escalado independiente.

Estos conflictos no son inevitables ni tienen una solución universal. Deben evaluarse mediante escenarios, alternativas y consecuencias explícitas en [[Atributos de calidad y trade-offs]].

## Ejemplo: plataforma de pagos

Una plataforma de pagos puede tener como restricciones el cumplimiento de obligaciones regulatorias, el uso de una infraestructura ya contratada y un presupuesto operativo. Sus atributos prioritarios podrían incluir integridad de transacciones, confidencialidad, disponibilidad y recuperabilidad.

La arquitectura debe traducir esas necesidades en escenarios medibles: qué ocurre cuando el proveedor externo no responde, cómo se evita duplicar una operación, cuánto tiempo puede permanecer el sistema degradado y cómo se recuperan los datos. Las métricas y los umbrales deben acordarse con los responsables del producto y del riesgo; no se deducen automáticamente del estándar.

## Límites y confusiones frecuentes

- **Atributo de calidad no es sinónimo de una métrica**: mantenibilidad es una propiedad; tiempo de cambio o facilidad de prueba son posibles indicadores.
- **Restricción no es siempre un requisito no funcional**: puede ser una obligación externa, una condición organizativa o una decisión de plataforma.
- **ISO/IEC 25010 no fija SLO universales**: proporciona un modelo de características, no objetivos numéricos para cualquier producto.
- **Calidad no equivale a testing**: se diseña, especifica, evalúa y observa durante el ciclo de vida.
- **No todas las propiedades son optimizables sin límite**: los objetivos deben equilibrarse con coste, riesgo y restricciones.

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[MOC - Arquitectura]]
- [[Requisitos funcionales y no funcionales]]
- [[Problema, necesidad y oportunidad]]
- [[Stakeholders y usuarios]]
- [[Cohesión y acoplamiento]]
- [[Deuda técnica]]
- [[Atributos de calidad y trade-offs]]
- [[Qué es arquitectura y qué decisiones incluye]]
- [[Decisiones arquitectónicas y ADR]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]
- [[Pruebas de rendimiento y seguridad]] — procedimiento de verificación de requisitos no funcionales.
