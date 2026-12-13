---
tipo: practice
ambitos: [ia, evolucion]
estado: draft
fuentes:
  - "[[ISO-IEC-IEEE 14764-2022]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Cunningham - The WyCash Portfolio Management System (1992)]]"
  - "[[Avgeriou et al. - Managing Technical Debt (2016)]]"
  - "[[Lehman 1985 - Laws of Software Evolution]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[NIST SP 800-53]]"
  - "[[OWASP Dependency-Check]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
  - "[[Qlty Software Documentation]]"
  - "[[SWE-agent - mini-SWE-agent]]"
aliases:
  - "Arquitectura evolutiva y fitness functions"
  - "Estrategias de migración: Strangler Fig, Expand-Contract"
  - "Gestión de dependencias y obsolescencia"
  - "Martin Fowler - Strangler Fig Pattern"
---

# Mantenimiento, modernización y evolución del software

## Objetivo

Modificar un producto software tras su entrega para corregir defectos, adaptarlo a entornos cambiantes, mejorar su rendimiento o adaptarlo a nuevos requisitos (mantenimiento, ISO/IEC 14764; SWEBOK), evolucionar deliberadamente sistemas legacy hacia arquitecturas, plataformas y tecnologías más sostenibles (modernización), y gestionar el cambio continuo del software a lo largo de su vida (evolución, Leyes de Lehman). La IA acelera la comprensión de código legacy, la generación de tests de seguridad, la refactorización, la migración de lenguajes/frameworks y la detección de deuda técnica.

El mantenimiento suele representar una parte importante del coste del ciclo de vida, aunque su proporción varía según el sistema y el contexto. La entropía técnica puede degradar el diseño si no se gestiona; los sistemas heredados sin evolución pueden volverse costosos, frágiles y difíciles de proteger.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- El sistema en producción necesite corrección de defectos, adaptación a entornos cambiantes o mejoras de rendimiento y mantenibilidad.
- Exista código legacy poco documentado, con escasa cobertura de tests y alta complejidad.
- Haya dependencias obsoletas, versiones con CVE conocidas o vulnerabilidades no parcheadas.
- Se necesite modernizar sistemas legacy hacia arquitecturas y tecnologías más sostenibles.
- La deuda técnica acumulada encarezca el cambio y aumente el riesgo de seguridad y cumplimiento.
- Se quiera reducir el coste de entender y evolucionar código existente mediante IA.

No refactorizar sin pruebas de caracterización u otra estrategia de validación adecuada al riesgo. Las migraciones de lenguaje o framework sugeridas por IA requieren revisión técnica, evaluación de compatibilidad y un plan de transición y recuperación.

## Cómo aplicarla

### Principios de mantenimiento

1. **Preservar el comportamiento externo en refactorización:** la refactorización reorganiza el código sin cambiar lo que hace; no es optimización de rendimiento ni añadir funcionalidad.
2. **Refactoriza continuamente, en pasos pequeños:** higiene diaria, no "big bang" al final; cada cambio pequeño debe contar con tests que lo respalden.
3. **Reduce el riesgo antes de cambiar código:** comprueba qué pruebas existen y, si la cobertura es insuficiente, añade pruebas de caracterización u otra estrategia de validación adecuada al riesgo. Las pruebas aportan evidencia, pero no garantizan por sí solas que todos los comportamientos se preserven.
4. **Registra y prioriza la deuda técnica:** déjala explícita en el backlog con coste de cambio e interés estimado; decide cuándo pagarla.
5. **Mantén la documentación actualizada:** README, diagramas de arquitectura, ADR, runbooks y comentarios que expliquen el "por qué", no el "qué".
6. **Mide la mantenibilidad:** complejidad ciclomática, duplicación, acoplamiento, cohesión, cobertura de tests, índice de defectos, tiempo de ciclo de cambio.

### Mejores prácticas de mantenimiento

- **Catálogo de refactorización** (Fowler): extraer método/clase, mover método/campo, renombrar, sustituir condicional por polimorfismo, consolidar duplicación, eliminar parámetro, inline.
- **Tests de caracterización (*characterization tests*):** tests que capturan el comportamiento actual de código legacy antes de cambiarlo, para poder refactorizar con seguridad.
- **Revisión de código (*code review*):** detecta degradación de diseño temprano y difunde conocimiento.
- **Manejo de errores y registro:** logging estructurado, manejo centralizado de errores, trazabilidad de fallos.
- **Gestión de versiones y branches:** estrategia de branching clara, tags de release, versionado semántico.
- **Monitoreo de calidad estática:** análisis estático, linting, detección de code smells y vulnerabilidades en el CI.

### Mejores prácticas de modernización

- **Inventario y evaluación del legacy:** catálogo de sistemas, tecnologías, dependencias, críticos para el negocio, deuda técnica, vulnerabilidades y coste de mantenimiento.
- **Estrategia de modernización por valor:** prioriza sistemas por riesgo de negocio, coste de mantenimiento y dificultad de cambio, no por antigüedad.
- **Evolución incremental (*Strangler Fig*):** ir reemplazando funcionalidad del sistema monolítico poco a poco por nuevos servicios, manteniendo ambos en coexistencia mediante enrutamiento/facade (Fowler, *Strangler Fig Application*).
- **Pruebas de regresión antes y después:** aporta evidencia para detectar regresiones y comprobar que el comportamiento de negocio esperado se mantiene durante la migración.
- **Despliegue paralelo y *canary* / *blue-green*:** valida el nuevo sistema con tráfico real reducido antes del corte total.
- **Datos y migración:** plan de migración de datos, validación de integridad, retroceso (*rollback*) definido.
- **Parcheo de vulnerabilidades:** mantén dependencias y runtime dentro de versiones soportadas; monitoriza avisos y CVE, evalúa exposición y prioriza correcciones (OWASP Dependency-Check, NIST SP 800-53). NIST SP 800-61 se centra en respuesta a incidentes, no es la referencia principal para gestión de dependencias vulnerables.

### Enfoques de IA

- **Comprensión de código legacy:** LLM explican funciones, módulos y dependencias de código poco documentado; generan diagramas y resúmenes de arquitectura a partir del código.
- **Generación de tests de regresión y caracterización:** IA genera tests unitarios e de integración que capturan el comportamiento actual de código legacy (base segura para refactorizar).
- **Refactorización asistida:** IA sugiere y aplica extraer método, renombrar, sustituir condicionales por polimorfismo, eliminar código muerto, con validación de tests.
- **Detección de deuda técnica y code smells:** ML y LLM identifican código duplicado, métodos largos, alta complejidad ciclomática, acoplamiento elevado y candidatos a refactorizar.
- **Migración de lenguajes y frameworks:** IA traduce código entre lenguajes (ej. Java → C#, VB.NET → C#, AngularJS → Angular/React) y sugiere equivalencias de librerías; revisión humana obligatoria.
- **Análisis de dependencias y modernización de stack:** IA detecta dependencias obsoletas, versiones con CVE y sugiere actualizaciones seguras y planes de migración.
- **Generación de documentación y ADR:** IA redacta README, documentación de API, decisiones de arquitectura y notas de migración a partir del código y commits.
- **Predicción de defectos y áreas riesgosa:** ML predice módulos con mayor probabilidad de defectos basado en historial de cambios, complejidad y cantidad de desarrolladores.

### Herramientas

- **Comprensión y refactorización con IA:** GitHub Copilot, Cursor, GitLab Duo, Amazon Q Developer, Tabnine, Sourcegraph Cody, Replit Agent, mini-SWE-agent (agente ligero; evaluar sus resultados con benchmarks como SWE-bench).
- **Análisis estático y deuda técnica:** SonarQube, SonarQube Cloud, [[Qlty Software Documentation|Qlty]] (antes Code Climate Quality), ESLint, PMD, Checkstyle, SpotBugs, Dependabot, Renovate, Snyk, CodeQL, Semgrep.
- **Testing generado por IA:** Diffblue Cover, Qodo, GitHub Copilot for tests, Pythagora, Keploy (captura de tráfico para tests de caracterización).
- **Modernización y migración:** AWS Application Migration Service (MGN), Azure Migrate, Google Cloud Migration Center, Micro Focus (COBOL/Java), Lattix, Structure101, vFunction, CAST Highlight.
- **Documentación y diagramas:** DocuWriter.ai, Graphviz, Mermaid, PlantUML, Archimate, IA para generación de diagramas.
- **Control de calidad y CI:** GitHub Actions, GitLab CI/CD, Jenkins, Azure DevOps, Sonar en el pipeline.

### Ejemplo de aplicación

**Escenario:** empresa con un sistema de facturación monolítico en Java 8 / Spring Framework 3, sin tests automatizados, con alta complejidad y dependencias con CVE conocidas; se quiere modernizar a Java 21 / Spring Boot 3 y extraer el módulo de pagos como servicio independiente.

1. **Inventario:** el equipo cataloga el monolítico, identifica dependencias obsoletas con CVE, mide complejidad ciclomática y cobertura de tests (≈ 0%).
2. **Comprensión con IA:** un LLM explica los módulos de facturación y pagos, genera un resumen de arquitectura y diagramas de dependencia a partir del código.
3. **Tests de caracterización:** IA genera tests unitarios que capturan el comportamiento actual de la lógica de cálculo de facturas; los tests se revisan y se añaden al CI como red de seguridad.
4. **Refactorización asistida:** IA sugiere extraer la lógica de cálculo de impuestos en un método independiente y renombrar variables obscuras; el equipo valida con los tests de caracterización.
5. **Modernización incremental (*Strangler Fig*):** se crea un nuevo servicio de pagos en Spring Boot 3; un enrutador/facade en el monolítico dirige el tráfico de pagos al nuevo servicio poco a poco (*canary*); se validan pruebas de regresión en cada paso.
6. **Migración de dependencias:** Dependabot/Renovate + IA actualizan librerías obsoletas y parchean CVEs; se valida que los tests sigan pasando.
7. **Documentación:** IA redacta README, ADR de la decisión de extraer pagos y notas de migración; el equipo las revisa y aprueba.
8. **Resultado:** corte al nuevo servicio de pagos sin interrupción del negocio; deuda técnica visible y priorizada en el backlog; cobertura de tests > 60% en módulos críticos; menor coste de cambio y menor riesgo de seguridad.

## Señales de que funciona

- Deuda técnica registrada y priorizada en el backlog con coste e interés estimados.
- Cobertura de tests creciente en módulos críticos; tests de caracterización como red de seguridad antes de refactorizar.
- Menor complejidad ciclomática, acoplamiento y duplicación medidos estáticamente en CI.
- Dependencias y runtime actualizados; CVEs parcheados con regularidad.
- Modernización incremental entregada sin interrupción del negocio (*Strangler Fig*, despliegues canary/blue-green).
- Documentación y ADR actualizados que explican el "por qué" de decisiones de arquitectura y migración.

## Enlaces

- [[Qlty Software Documentation]]
- [[SWE-agent - mini-SWE-agent]]
- [[ISO-IEC-IEEE 14764-2022]]
- [[ISO-IEC-IEEE 14764-2022]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Cunningham - The WyCash Portfolio Management System (1992)]]
- [[Avgeriou et al. - Managing Technical Debt (2016)]]
- [[Lehman 1985 - Laws of Software Evolution]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[Evolución y mantenimiento del software]] — concepto general de la evolución del software.
- [[Migraciones de esquema]] — la modernización de datos se ejecuta como migraciones controladas.
- [[Gestión de cambios y releases]] — los cambios de mantenimiento se gobiernan con este procedimiento.
- [[Deuda técnica]] — la modernización paga la deuda acumulada.
