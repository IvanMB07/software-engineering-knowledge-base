---
tipo: practice
ambitos: [ia, calidad]
estado: draft
fuentes:
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[ISO-IEC-IEEE 29119]]"
  - "[[ISTQB Foundation Level]]"
  - "[[GitHub CodeQL Advanced Security Documentation]]"
  - "[[SonarQube SonarCloud Documentation]]"
  - "[[Playwright Documentation]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
---

# Testing, verificación y aseguramiento de calidad con IA

## Objetivo

Aplicar IA (LLM y análisis de código basado en ML) a testing, verificación y aseguramiento de calidad (QA): generación de casos de prueba y datos de prueba, oráculos, análisis estático asistido, priorización de pruebas, detección de pruebas inestables (flaky tests), reparación automática de pruebas y predicción de defectos.

La verificación responde "¿construimos el producto bien?" (conformidad con especificación: revisiones, análisis estático, pruebas unitarias/integración) y la validación responde "¿construimos el producto correcto?" (adecuación a la necesidad: aceptación, UAT, pruebas operacionales), según IEEE 1012, que las ubica a lo largo del ciclo de vida con niveles de rigor según la consecuencia del fallo y exige trazabilidad requisitos ↔ diseño ↔ código ↔ pruebas.

Testing y QA requieren esfuerzo de diseño, ejecución y mantenimiento. La IA puede apoyar la generación y mantenimiento de pruebas, sugerir casos adicionales y ayudar a mantener trazabilidad; el valor real depende de la calidad de las entradas, los oráculos y la revisión. Riesgo clave: la IA puede alucinar casos o aserciones incorrectas y producir falsos positivos/negativos, por lo que requiere revisión humana (human-in-the-loop) y pruebas deterministas (versiones fijadas, semillas, ejecución aislada). La IA complementa, no reemplaza, el juicio de QA.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Se quiera generar pruebas unitarias, de integración o E2E desde código, requisitos o historias de usuario, reduciendo el esfuerzo manual de escritura y mantenimiento.
- Haya que ampliar la cobertura de pruebas rápidamente, especialmente en ramas y bordes no cubiertos.
- Sea necesario detectar pruebas inestables (flaky tests) y priorizar pruebas por código cambiado y riesgo.
- Se requiera generar oráculos (resultado esperado) donde no existan, usando pruebas basadas en propiedades.
- Haya que mantener trazabilidad bidireccional entre requisitos críticos y casos de prueba (IEEE 1012: el 100 % puede fijarse como criterio de aceptación del proyecto, pero no es un umbral universal del estándar).
- Se quiera desplazar la calidad hacia la izquierda (shift-left), integrando análisis estático y pruebas temprano en el ciclo, antes del release.

No aplicar esta práctica sin revisión humana, ni confiar ciegamente en la IA para seguridad o calidad crítica (sistemas médicos, automotrices, nucleares) sin análisis formal y revisión experta según el nivel de integridad (IEEE 1012).

## Cómo aplicarla

### Principios clave

1. **Human-in-the-loop:** un humano revisa y aprueba todo caso, oráculo y sugerencia de corrección generado por IA antes de pasar a CI.
2. **Shift-left:** generar pruebas desde requisitos/historias de usuario (ISO/IEC/IEEE 29148, BDD/Gherkin) y contratos (OpenAPI) en las fases más tempranas.
3. **Pirámide de pruebas:** muchas pruebas unitarias (rápidas, aisladas), suficientes de integración (contratos, bases de datos), una suite E2E más reducida y enfocada en flujos representativos o de alto riesgo; el tamaño depende de arquitectura, coste y riesgo.
4. **Determinismo:** las pruebas generadas por IA deben ser ejecutables de forma determinista; fijar versiones, semillas y entornos, y versionarlas junto al código.
5. **Trazabilidad:** los requisitos críticos tienen casos de prueba vinculados y cada prueba relevante indica qué requisito, riesgo o comportamiento cubre; el nivel de cobertura exigido se define para el proyecto.
6. **Calidad como puerta en CI/CD:** análisis estático → pruebas unitarias → integración → validación en staging → canary en producción.
7. **Mantenimiento continuo:** detectar pruebas inestables, priorizar pruebas por código cambiado y riesgo, y añadir prueba de regresión por cada defecto encontrado en producción.
8. **No confiar ciegamente en la IA para seguridad/calidad crítica:** en sistemas de integridad alta, aplicar análisis formal y revisión experta según el nivel de integridad (IEEE 1012).

### Enfoques y herramientas de IA relevantes

| Enfoque | Qué hace | Ejemplos de herramientas / enfoque |
|---------|----------|-----------------------------------|
| Generación de pruebas de unidad | Escribe pruebas unitarias desde el código o la especificación | GitHub Copilot, Cursor, Amazon Q Developer, Diffblue Cover (Java), Qodo, JetBrains AI |
| Pruebas desde requisitos/BDD | Genera escenarios Gherkin (Given/When/Then) a partir de historias de usuario | LLM (Copilot Chat, Cursor) + Cucumber/Behave/SpecFlow |
| Análisis estático asistido | Detecta defectos, code smells y vulnerabilidades; explica hallazgos y sugiere fixes | SonarQube/SonarQube Cloud, GitHub CodeQL/Advanced Security, Semgrep, ESLint + reglas IA |
| Generación de oráculos | Define el resultado esperado (propiedades, pruebas metabólicas, datos esperados) | LLM + pruebas basadas en propiedades (Hypothesis, fast-check) |
| Pruebas E2E y visuales | Genera scripts E2E, localizadores y detecta regresiones visuales | Playwright (codegen), Cypress, Applitools (visual AI), Testim/Mabl |
| Fuzzing dirigido por cobertura | Genera harnesses e inputs para encontrar fallos por ejecución | OSS-Fuzz, AFL++, LibFuzzer + LLM para generar harnesses |
| Análisis de mutación | Evalúa la calidad del suite inyectando fallos | Stryker (JS/TS), PITest (Java), Pitest + IA para generar mutantes relevantes |
| Priorización y mantenimiento | Detecta pruebas inestables y prioriza por cambios de código | Flaky test detection en CI, test impact analysis |

### Pasos de aplicación (ejemplo: API de cálculo de precios)

1. El desarrollador escribe la función `aplicar_descuento(precio, porcentaje)` y pide al asistente de IA pruebas unitarias en Python/pytest.
2. La IA genera: caso normal, bordes (0 %, 100 %) e inválidos (negativo, > 100 %, tipos no numéricos).
3. **Revisión humana:** se corrige un aserto que la IA inventó para el 100 % y se eliminan datos de prueba irrelevantes.
4. Las pruebas se ejecutan en cada PR con `coverage.py`; la IA sugiere pruebas para las ramas no cubiertas.
5. El equipo añade un escenario Gherkin (BDD) para el flujo de compra con cupón y lo ejecuta como prueba de integración/contract.

**Resultado:** cobertura de ramas elevada con poco esfuerzo manual; una regresión de descuento se captura en el PR antes de llegar a producción.

### Mejores prácticas operativas

- Ejecutar pruebas generadas por IA en entornos aislados y deterministas (versiones fijadas, semillas).
- Mantener trazabilidad entre cada requisito crítico y su(s) caso(s) de prueba.
- Integrar análisis estático y pruebas en cada PR cuando el flujo y la criticidad lo justifiquen; configurar como checks obligatorios los controles que la política del repositorio exija.
- Detectar y corregir pruebas inestables de forma continua.
- Añadir una prueba de regresión por cada defecto encontrado en producción.

## Señales de que funciona

- Existe un suite de pruebas con alta cobertura de ramas, ejecutado de forma determinista en cada PR.
- Los requisitos críticos tienen cobertura de pruebas trazable según el criterio de aceptación definido para el proyecto.
- Se detectan pruebas inestables y se priorizan por código cambiado y riesgo.
- Las regresiones de defectos se capturan en el PR antes de llegar a producción.
- La calidad actúa como puerta en CI/CD (análisis estático → unitarias → integración → staging → canary).

## Enlaces

- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC-IEEE 29148-2018]]
- [[CMMI v3.0 - Marco de madurez]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Pruebas unitarias, integración y extremo a extremo]] — versión sin IA de los niveles de prueba.
- [[Niveles y tipos de pruebas]] — marco conceptual de niveles y tipos de prueba.
- [[Verificación y validación]] — concepto general de verificación y validación.
- [[Herramientas de testing, observabilidad y seguridad]] — herramientas que la IA asiste en esta práctica.
