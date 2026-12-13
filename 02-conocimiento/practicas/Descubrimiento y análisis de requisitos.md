---
tipo: practice
ambitos: [ia, requisitos]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Cockburn - Writing Effective Use Cases (2000)]]"
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
---

# Descubrimiento y análisis de requisitos

## Objetivo

Identificar, entender, estructurar, validar y priorizar las necesidades de los stakeholders antes de construir software, aplicando IA (modelos de lenguaje grande, agentes y generación asistida) a todo el ciclo temprano de requisitos: elicitation, modelado de dominio, detección de conflictos, priorización y especificación (SRS, backlog, criterios de aceptación).

El descubrimiento y análisis de requisitos asistidos por IA puede apoyar actividades intensivas en lectura, síntesis y estructuración de información no estructurada (actas, correos, tickets, transcripciones y normativa). La IA no reemplaza el juicio del ingeniero de requisitos ni la validación con usuarios reales; puede ayudar a detectar posibles omisiones, ambigüedades y contradicciones, que deben confirmarse con las fuentes y los stakeholders.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Existan actas, entrevistas, emails, tickets o documentos con necesidades de stakeholders que deban consolidarse, deduplicarse y clasificarse.
- Los requisitos sean incompletos, ambiguos o contradictorios, y sea difícil detectar conflictos y gaps a mano.
- Haya que redactar rápidamente user stories y criterios de aceptación (Gherkin) testeables.
- Haya muchos stakeholders y la priorización entre necesidades sea lenta.
- Sea necesario mantener trazabilidad entre requisitos y sus fuentes, especialmente cuando el contrato, el riesgo o las normas aplicables lo requieran. ISO/IEC/IEEE 29148:2018 es la referencia de ingeniería de requisitos; ISO/IEC 25010:2023 aporta características de calidad del producto para definir RNF, no es una norma de trazabilidad de requisitos.

No aplicar esta práctica como sustituto del juicio del analista. Antes de enviar información a un proveedor externo, evaluar finalidad, base jurídica, contrato, región, retención, controles de acceso y sensibilidad; minimizar o anonimizar datos cuando sea viable. La seudonimización no equivale a anonimización.

## Cómo aplicarla

### Principios clave

1. **El humano mantiene la autoridad (human-in-the-loop):** la IA propone; el analista de requisitos valida, edita y aprueba. Cada salida generada por la IA debe tener un propietario humano responsable y trazabilidad a su origen.
2. **Separar problema de solución:** pedir a la IA que identifique la necesidad, el dolor y el "por qué" antes de proponer funcionalidades; mantener los requisitos funcionales (qué) separados de la implementación (cómo).
3. **Trazabilidad proporcional al riesgo:** cada salida relevante de la IA (resumen, requisito, historia o criterio de aceptación) debe conservar procedencia verificable. La trazabilidad formal bidireccional entre requisito, diseño, código y prueba se exige cuando el contrato, la criticidad o la norma aplicable lo requieran.
4. **Validación con usuarios reales:** los borradores generados por la IA deben someterse a revisión con stakeholders y usuarios finales (walkthroughs, prototipos, demos), no validarse solo con la IA.
5. **Privacidad y gobernanza de datos:** no enviar información sensible a modelos públicos sin anonimización; preferir despliegues privados o modelos con garantías de no-retención en dominios sensibles.

### Pasos de aplicación (ejemplo: módulo de facturación para una PYME)

1. **Transcripción y resumen:** utilizar una herramienta de transcripción autorizada para el tratamiento de esas grabaciones, tras comprobar la información a participantes, base jurídica, consentimiento cuando proceda y política de retención. Pedir un resumen de necesidades, actores, reglas y restricciones.
2. **Extracción de requisitos:** pedir al LLM una lista de requisitos funcionales y no funcionales con referencias a fragmentos concretos de la fuente. El analista debe comprobar que cada cita respalda realmente la afirmación y que no se han inventado requisitos.
3. **Detección de conflictos:** pedir al LLM que compare los requisitos extraídos e indique duplicados, contradicciones y casos faltantes.
4. **Redacción de user stories y AC:** convertir los requisitos aceptados en user stories con criterios de aceptación en Gherkin.
5. **Revisión Three Amigos:** producto, desarrollo y QA validan juntos los borradores generados por la IA; ajustan, aceptan o rechazan.
6. **Priorización asistida:** el LLM sugiere puntuación basada en valor, riesgo y esfuerzo (WSJF/RICE); el producto valida y ajusta según criterios de negocio.
7. **Especificación final:** consolidar en SRS/backlog con trazabilidad a las actas de origen y a los criterios de aceptación.

### Mejores prácticas operativas

- Dividir en chunks pequeños: alimentar a la IA con un documento o entrevista a la vez; evitar sobresaturar el contexto.
- Pedir citas y evidencia: solicitar fragmentos o identificadores de origen y comprobarlos manualmente; una cita generada por el modelo no demuestra por sí sola que la fuente respalde el requisito.
- Usar la IA para generar, no para decidir: la priorización final la define el producto con criterios de negocio.
- Versionar los borradores de la IA: conservar la entrada y la salida de cada petición para auditoría y reproducibilidad.

### Formato de salida recomendado de la IA

```
Requisito: RF-001
Origen: Acta de entrevista con stakeholder X, 2026-01-10, minuto 12
Necesidad: Como administrador, quiero importar facturas masivamente para no hacerlo una por una.
User story: Como administrador del sistema, quiero subir un archivo CSV con varias facturas para que el sistema las procese en lote.
Criterios de aceptación (Gherkin):
  Dado un archivo CSV válido con N facturas
  Cuando lo subo al módulo de importación
  Entonces todas las facturas válidas se crean
  Y las inválidas se rechazan con mensaje de error
  Y se genera un reporte de importación
RNF asociado: objetivo ilustrativo de tiempo de importación; fijar el umbral (por ejemplo, menos de 60 s para 1000 facturas) mediante requisitos de negocio y pruebas de rendimiento en un entorno definido.
Confianza declarada por el modelo: no utilizar como probabilidad calibrada ni como criterio de aceptación; registrar incertidumbres y evidencias verificadas.
Preguntas abiertas: ...
```

## Señales de que funciona

- Existe un backlog inicial con user stories, criterios de aceptación testeables y requisitos no funcionales medibles, listo para el primer sprint.
- Se reduce el tiempo de redacción manual y el riesgo de omitir requisitos.
- Cada requisito tiene un propietario humano y trazabilidad a su origen (entrevista, acta, usuario, normativa).
- Los requisitos se revisan con stakeholders y usuarios finales antes de pasar a desarrollo.
- Se detectan conflictos, duplicados y gaps entre requisitos antes de que lleguen a producción.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC-IEEE 29148-2018]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Historias de usuario y casos de uso]] — técnicas de especificación que el análisis produce.
- [[Validación de requisitos]] — la validación cierra el ciclo de descubrimiento.
- [[Priorización y trazabilidad]] — ordenar y trazar lo descubierto.
