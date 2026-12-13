---
tipo: practice
ambitos: [ia, datos]
estado: draft
fuentes:
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[Nygard - Documenting Architecture Decisions]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
---

# Datos, documentación y gestión del conocimiento técnico con IA

## Objetivo

Aplicar IA a la gestión de datos técnicos, documentación y conocimiento del software: generación de documentación a partir del código (docstrings, referencias de API desde OpenAPI/Swagger), redacción y mantenimiento de ADR, asistentes de código sobre repositorio (RAG), runbooks, guías de incorporación, detección de desvío de documentación (drift), catálogo y trazabilidad de datos, y gestión de la calidad de datos.

La documentación desactualizada y los silos de conocimiento pueden dificultar la incorporación, la evolución y las auditorías. La IA puede apoyar la creación y el mantenimiento de documentación, la búsqueda sobre repositorios y la detección de desvíos entre código y docs. Sus respuestas y citas pueden ser incompletas o incorrectas; la documentación generada requiere revisión y, cuando sea posible, verificación automática contra el código (OpenAPI, tests).

## Cuándo aplicarla

Aplicar esta práctica cuando:

- La documentación esté desfasada respecto al código y se necesite detectar y corregir desvíos (drift).
- El conocimiento esté concentrado en pocas personas (bajo bus factor) y se quiera democratizar con asistentes sobre el repositorio.
- Haya que incorporar nuevos miembros al equipo y reducir el tiempo de onboarding.
- Se quiera generar y mantener documentación (docstrings, referencias de API, ADR, runbooks) asistida por IA.
- Se necesite catálogo y trazabilidad de datos técnicos (línea de datos, calidad de datos).
- Se quiera aplicar Diátaxis (tutoriales, guías "cómo hacer", referencia, explicación) según el público: desarrollador, operador, usuario o auditor.

No aplicar esta práctica sin revisión humana de la documentación generada por IA, ni confiar en APIs, parámetros o comportamientos alucinados sin verificación contra el código.

## Cómo aplicarla

### Principios clave

1. **Docs as Code:** la documentación vive en el mismo repositorio que el código, en Markdown, versionada, revisada por pull request y desplegada con CI.
2. **Documenta lo que importa:** decisiones de arquitectura, requisitos, contratos de API, operaciones y despliegue. El código muestra la implementación, pero no sustituye la explicación del propósito, las decisiones, los contratos externos ni los procedimientos operativos.
3. **Documentación viva:** actualizar la documentación afectada en el mismo cambio que el código; identificar y corregir documentación desfasada, porque puede inducir a decisiones incorrectas.
4. **ADR para decisiones significativas:** registro breve y modular (contexto, decisión, consecuencias, formato Nygard), solo decisiones relevantes.
5. **Un público por tipo de doc:** aplicar Diátaxis según el lector: desarrollador, operador, usuario o auditor.
6. **Trazabilidad proporcional al riesgo:** mantener relaciones entre requisitos, diseño, código, pruebas y operación cuando el contrato, la criticidad o la norma aplicable lo requieran (ISO/IEC 12207).
7. **Modelo C4 para arquitectura:** diagramas de contexto, contenedores, componentes y código según el nivel de abstracción necesario (Simon Brown).
8. **Definición de Done con documentación relevante:** actualizar README, contratos de API o guías operativas cuando el cambio afecte a esos artefactos.
9. **Gobernanza de datos técnicos:** catálogo de datos, línea de datos (data lineage) y controles de calidad de datos (ISO/IEC 25012, DAMA-DMBOK como referencia de industria).

### Enfoques y herramientas de IA relevantes

| Enfoque | Qué hace | Ejemplos de herramientas / enfoque |
|---------|----------|-----------------------------------|
| Asistentes de código con RAG | Responden preguntas sobre el repositorio citando archivos y líneas | GitHub Copilot Chat, Cursor, Cody (Sourcegraph), Amazon Q Developer |
| Generación de documentación | Docstrings, comentarios, referencias de API y resúmenes de cambios | LLM integrados en IDE; generadores de docstrings; release notes desde commits convencionales |
| Generación de ADR | Borrador de registros de decisión (contexto, decisión, consecuencias) a partir de discusiones de PR | LLM + plantilla Nygard |
| Detección de drift de documentación | Compara documentación (OpenAPI, README) con código y reporta desvíos | Comparadores de especificación OpenAPI; LLM sobre diffs de código vs docs |
| Diagrama de arquitectura asistido | Sugiere diagramas C4 y componentes desde la estructura del código | LLM + PlantUML/Mermaid; estructuración de diagramas desde código |
| Gestión del conocimiento técnico | Bases de conocimiento, Wikis con búsqueda semántica y grafos | Notion/Obsidian con IA, GraphRAG, herramientas de knowledge graph |
| Calidad y catálogo de datos | Validación de datos, catálogo y línea de datos | dbt (tests de datos), Great Expectations, Amundsen, DataHub, Monte Carlo |
| Documentación de operaciones | Runbooks y playbooks de incidentes asistidos por IA | LLM sobre logs e incidentes pasados; plantillas de runbook |

### Pasos de aplicación (ejemplo: plataforma de reservas)

1. Se instala un asistente RAG sobre el repositorio (Cody/Cursor/Copilot Chat). Un desarrollador nuevo pregunta: "¿cómo se calcula el impuesto y dónde está documentado?" y el asistente propone la función, el archivo/línea y el ADR pertinente; el desarrollador comprueba que las citas existen y respaldan la respuesta.
2. Tras un PR que cambia el cálculo de impuestos, un LLM redacta el borrador del ADR (contexto, decisión, consecuencias) revisado y mergeado por el arquitecto en `docs/adr/`.
3. CI genera la especificación OpenAPI desde el código y la compara con `docs/api/`; un proceso asistido por IA detecta drift en un parámetro y propone la actualización.
4. En datos, dbt tests y Great Expectations validan calidad de las tablas de entrada; DataHub cataloga la línea de datos desde el origen hasta los dashboards.

**Resultado ilustrativo:** se espera reducir el tiempo de onboarding y los debates repetidos, mejorar la sincronización de documentación y facilitar la trazabilidad; el efecto debe medirse y no se presupone que se alcance en un plazo fijo.

### Mejores prácticas operativas

- Revisar toda documentación generada por IA; verificar APIs y parámetros contra el código.
- Actualizar docs en el mismo cambio que el código; eliminar documentación desfasada.
- Usar ADR solo para decisiones significativas, con formato Nygard.
- Aplicar Diátaxis según el público objetivo.
- Implementar pruebas de calidad de datos (dbt, Great Expectations) y catálogo de datos (DataHub/Amundsen).

## Señales de que funciona

- La documentación está sincronizada con el código (sin drift detectado en OpenAPI/README).
- Los asistentes RAG aportan citas verificables a archivos y líneas; se comprueba que cada cita respalda la respuesta.
- Cada decisión de arquitectura relevante tiene un ADR registrado.
- Los nuevos miembros se incorporan en días gracias a documentación y asistente sobre el repositorio.
- Existe trazabilidad requisitos ↔ código ↔ documentación.
- Los datos técnicos tienen catálogo, línea de datos y controles de calidad.

## Enlaces

- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[ISO-IEC-IEEE 29148-2018]]
- [[Nygard - Documenting Architecture Decisions]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[CMMI v3.0 - Marco de madurez]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Documentación técnica]] — versión general de la práctica de documentación sin apoyo de IA.
- [[Decisiones arquitectónicas y ADR]] — los ADR son parte del conocimiento técnico que esta práctica gestiona.
