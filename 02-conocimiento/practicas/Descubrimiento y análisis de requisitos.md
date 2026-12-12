---
tipo: practice
ambitos: [ia, requisitos]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 830 - Especificación de requisitos de software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Cockburn - Writing Effective Use Cases (2000)]]"
  - "[[PMBOK - Guía de los fundamentos para la dirección de proyectos]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
---

# Descubrimiento y análisis de requisitos

## Objetivo

Identificar, entender, estructurar, validar y priorizar las necesidades de los stakeholders antes de construir software, aplicando IA (modelos de lenguaje grande, agentes y generación asistida) a todo el ciclo temprano de requisitos: elicitation, modelado de dominio, detección de conflictos, priorización y especificación (SRS, backlog, criterios de aceptación).

El descubrimiento y análisis de requisitos asistidos por IA acelera y escala actividades intensivas en lectura, síntesis y estructuración de información no estructurada (actas, emails, tickets, transcripciones, normativa). La IA no reemplaza el juicio del ingeniero de requisitos ni la validación con usuarios reales, pero reduce el riesgo de requisitos incompletos, ambiguos o incorrectos —la causa raíz más común de proyectos fallidos (rework, sobrecostes y fallos en producción)—.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Existan actas, entrevistas, emails, tickets o documentos con necesidades de stakeholders que deban consolidarse, deduplicarse y clasificarse.
- Los requisitos sean incompletos, ambiguos o contradictorios, y sea difícil detectar conflictos y gaps a mano.
- Haya que redactar rápidamente user stories y criterios de aceptación (Gherkin) testeables.
- Haya muchos stakeholders y la priorización entre necesidades sea lenta.
- Sea necesario rastrear cada requisito hasta su origen (entrevista, acta, usuario, normativa) para cumplir estándares como IEEE 830 o ISO-IEC 25010.

No aplicar esta práctica como sustituto del juicio del analista ni para enviar datos personales, secretos comerciales o información regulada a modelos públicos sin anonimización y revisión legal.

## Cómo aplicarla

### Principios clave

1. **El humano mantiene la autoridad (human-in-the-loop):** la IA propone; el analista de requisitos valida, edita y aprueba. Cada salida generada por la IA debe tener un propietario humano responsable y trazabilidad a su origen.
2. **Separar problema de solución:** pedir a la IA que identifique la necesidad, el dolor y el "por qué" antes de proponer funcionalidades; mantener los requisitos funcionales (qué) separados de la implementación (cómo).
3. **Trazabilidad bidireccional obligatoria:** cada salida de la IA (resumen, requisito, historia, criterio de aceptación) debe enlazarse a su fuente de entrada y al stakeholder.
4. **Validación con usuarios reales:** los borradores generados por la IA deben someterse a revisión con stakeholders y usuarios finales (walkthroughs, prototipos, demos), no validarse solo con la IA.
5. **Privacidad y gobernanza de datos:** no enviar información sensible a modelos públicos sin anonimización; preferir despliegues privados o modelos con garantías de no-retención en dominios sensibles.

### Pasos de aplicación (ejemplo: módulo de facturación para una PYME)

1. **Transcripción y resumen:** subir grabaciones de entrevistas a una herramienta de transcripción con IA; pedir resumen de necesidades, actores, reglas de negocio y restricciones.
2. **Extracción de requisitos:** pedir al LLM que extraiga una lista de requisitos funcionales y no funcionales a partir del resumen, citando la parte de la transcripción de la que proviene cada uno.
3. **Detección de conflictos:** pedir al LLM que compare los requisitos extraídos e indique duplicados, contradicciones y casos faltantes.
4. **Redacción de user stories y AC:** convertir los requisitos aceptados en user stories con criterios de aceptación en Gherkin.
5. **Revisión Three Amigos:** producto, desarrollo y QA validan juntos los borradores generados por la IA; ajustan, aceptan o rechazan.
6. **Priorización asistida:** el LLM sugiere puntuación basada en valor, riesgo y esfuerzo (WSJF/RICE); el producto valida y ajusta según criterios de negocio.
7. **Especificación final:** consolidar en SRS/backlog con trazabilidad a las actas de origen y a los criterios de aceptación.

### Mejores prácticas operativas

- Dividir en chunks pequeños: alimentar a la IA con un documento o entrevista a la vez; evitar sobresaturar el contexto.
- Pedir citas y evidencia: solicitar que la IA indique de qué parte del texto extrajo cada requisito.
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
RNF asociado: Tiempo de importación < 60s para 1000 facturas
Confianza: Alta / Media / Baja (justificación)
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
- [[IEEE 830 - Especificación de requisitos de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Cohn - User Stories Applied (2004)]]
- [[Cockburn - Writing Effective Use Cases (2000)]]
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]]
- [[Descubrimiento, análisis y especificación de requisitos]]
