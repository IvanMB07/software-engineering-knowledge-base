# Informe consolidado de auditoría — Bloques 5-11

**Fecha:** 2026-12-12  
**Repositorio:** `IvanMB07/software-engineering-knowledge-base`  
**Rama:** `audit/bloques-05-11-integridad`  
**Estado:** la validación automatizada de estructura, YAML, referencias y consistencia pasó en CI #869 (commit `d4def4c`). Se ha realizado una primera lectura editorial de las 58 notas; la comprobación exhaustiva afirmación-fuente y la decisión editorial independiente siguen pendientes. No integrar todavía.

## 1. Resumen ejecutivo

Los bloques 5-11 tienen sus **58 subtemas documentados e integrados** en la biblioteca. La presencia de las notas no equivale a aprobación editorial.

El repositorio contiene actualmente:

| Elemento | Recuento |
|---|---:|
| Notas de conocimiento | 95 |
| Notas de los bloques 5-11 | 58 |
| Fichas de fuentes | 148 |
| Referencias bibliográficas wikilink validadas | 492 |
| Archivos Markdown con frontmatter YAML comprobado | 273 |
| Notas revisadas por la auditoría estructural básica | 288 |
| Diagramas Mermaid revisados | 37 |

La ejecución CI #869, sobre el commit `d4def4c`, pasó las comprobaciones de YAML (282 archivos Markdown), referencias bibliográficas (95 notas de conocimiento y 492 wikilinks), consistencia del repositorio y auditoría estructural. Esta evidencia valida los controles automatizados, no la corrección semántica de cada afirmación ni el respaldo de cada fuente.

## 2. Alcance y trabajo realizado

### Bloque 5 — Datos y persistencia (8 notas)

- Se revisaron las distinciones entre modelado conceptual, lógico y físico.
- Se corrigieron generalizaciones sobre ACID, consistencia, CAP y BASE.
- Se precisó que la consistencia ACID no equivale por sí sola a consistencia fuerte distribuida.
- Se matizaron las decisiones de índices según motor, distribución, selectividad y carga.
- Se aclararon idempotencia, rollback y bloqueos en migraciones.
- Se delimitó el patrón cache-aside y el papel del origen autoritativo.
- Se revisaron las afirmaciones sobre replicación, particionamiento y convergencia.
- Se matizaron las excepciones del derecho de supresión del RGPD y se añadió la referencia a NIST SP 800-88 Rev. 2.

### Bloque 6 — Verificación, pruebas y calidad (10 notas)

- Se corrigió la presentación de verificación y validación como fases necesariamente secuenciales.
- Se matizaron las definiciones de pruebas unitarias, integración y extremo a extremo.
- Se añadieron referencias específicas para dobles de prueba.
- Se reforzaron los límites de cobertura y métricas.
- Se corrigió el uso de 400 líneas como umbral universal de revisión de código: se trata de una heurística.
- Se sustituyeron afirmaciones de garantía por objetivos operativos y controles configurables en CI.

### Bloque 7 — Seguridad, privacidad y confianza (8 notas)

- Se corrigieron términos y clasificación de principios de seguridad.
- Se precisó que la validación de entradas no sustituye codificación de salida, consultas parametrizadas, canonicalización ni límites de recursos.
- Se matizó la relación entre escaneo de dependencias y ausencia de vulnerabilidades.
- Se corrigieron las explicaciones de k-anonymity y privacidad diferencial.
- Se alineó la respuesta a incidentes con NIST SP 800-61 Rev. 3, conservando el ciclo de cuatro fases de Rev. 2 como referencia histórica.
- Se revisaron recomendaciones de logging, minimización de datos y retención.

### Bloque 8 — Entrega, operación y evolución (9 notas)

- Se matizaron las afirmaciones sobre ramas siempre desplegables y despliegues sin riesgo.
- Se distinguió entrega continua de despliegue continuo.
- Se actualizaron ejemplos de runners de GitHub Actions y de imágenes Node.js.
- Se revisaron recomendaciones sobre secretos, logs, observabilidad, disponibilidad y recuperación.
- Se aclaró que el flujo operativo de incidentes es una adaptación práctica y no una reproducción literal de NIST SP 800-61 Rev. 3.

### Bloque 9 — Procesos, equipos y gestión (8 notas)

- Se añadieron referencias al Manifiesto Ágil, Scrum Guide 2020 y Kanban Guide de mayo de 2025.
- Se corrigió la terminología de Scrum: Product Owner, Scrum Master y Developers son las tres responsabilidades del Scrum Team.
- Se precisó que un Sprint dura un mes o menos; los ciclos de una a cuatro semanas son una práctica frecuente, no una regla independiente.
- Se matizaron las afirmaciones sobre estimación, trazabilidad documental y resultados de las retrospectivas.

### Bloque 10 — Tecnologías y herramientas (6 notas)

- Se corrigió la clasificación de Express y FastAPI como frameworks web.
- Se matizaron las afirmaciones sobre reproducibilidad de builds, cloud y herramientas de testing.
- Se distinguieron los modelos de continuous delivery y continuous deployment.
- Se actualizaron los ejemplos de GitHub Actions y runners.
- Se añadieron fichas de documentación oficial para lenguajes y frameworks citados por las notas.

### Bloque 11 — IA aplicada a la Ingeniería del Software (9 notas)

- Se incorporaron referencias al NIST AI RMF 1.0, NIST AI 600-1, ISO/IEC 42001 y OWASP GenAI LLM Top 10 2026.
- Se matizaron las afirmaciones sobre generación de requisitos, diseño, código, pruebas y mantenimiento asistidos por IA.
- Se reforzaron la revisión humana, la validación de salidas, el análisis de amenazas y la gestión de riesgos.
- Se aclaró que las pruebas aportan evidencia y reducen riesgo, pero no constituyen una garantía absoluta de preservación del comportamiento.

## 3. Integridad bibliográfica y automatización

Se añadió `07-auditoria/tests/validate-source-references.rb` al workflow. La prueba:

1. Recorre las 95 notas de conocimiento.
2. Comprueba que los tipos que requieren fuentes tengan una lista no vacía.
3. Exige que cada entrada de `fuentes` sea un wikilink YAML correctamente entrecomillado.
4. Resuelve cada referencia contra una ficha de tipo `source` en `03-fuentes/`.
5. Detecta referencias inexistentes y ambiguas.

También se amplió `validate-frontmatter.rb` para detectar claves YAML duplicadas, problema que se había observado en campos `aliases`.

La validación bibliográfica no certifica que una fuente respalde semánticamente cada afirmación. Esa comprobación sigue formando parte de la revisión editorial.

## 4. Reconciliación de ejecuciones históricas

Los manifiestos y reportes de las ejecuciones de los bloques 5-11 se conservan como evidencia histórica. Sin embargo, varios manifiestos hacen referencia a artefactos `tasks/*/research.md`, `staging/*.md`, `audit.md` y `review.md` que no están presentes en el árbol Git.

Por tanto:

- Los estados históricos y las puntuaciones de revisión se conservan como datos registrados por el orquestador.
- No se consideran resultados reproducibles ni revisiones independientes verificadas.
- Los manifiestos incluyen ahora `evidence_reconciliation`.
- Los bloques 5 y 6 disponen de documentos `reconciliation.md`.
- Los reportes de los bloques 7-11 incluyen una sección que limita explícitamente el alcance de sus resultados históricos.

No se han cambiado retroactivamente fases incompletas a completadas.

## 5. Cambios fuera del alcance directo

La comparación de árboles Git con `main` (no de historiales de commits) identifica un conjunto acotado de archivos con diferencias reales de contenido. La rama de auditoría tiene un historial divergente por la integración previa mediante squash en `main`; para evitar arrastrar cientos de commits ya representados en el árbol principal, la integración final se preparará en una rama nueva basada en `main`, copiando únicamente los archivos cuyo contenido difiere y los nuevos registros de fuentes. Esta estrategia conserva los cambios reales sin duplicar el historial.

La rama también incorpora cambios en mapas, README, plan de trabajo, fichas de fuentes, pruebas y evidencias de ejecución.

## 6. Pendiente antes de integrar

- Completar la revisión semántica y editorial independiente de las 58 notas. La primera pasada de lectura de contenido cubre 58/58 notas de los bloques 5-11 y ha generado correcciones concretas en los siete bloques. Las 58 siguen pendientes de contraste afirmación-fuente exhaustivo, revisión final de ejemplos/diagramas y decisión editorial independiente. El seguimiento nota a nota está en [revision-editorial-pendiente.md](revision-editorial-pendiente.md).
- Tratar `../audit-2026-12-12/issues-inventory.json` como inventario histórico de la auditoría inicial, no como backlog vigente: contiene diagnósticos ya corregidos y al menos un falso positivo de vocabulario (Caché, cuyo valor actual y correctivo coincidían). El checklist editorial y las comprobaciones actuales son las referencias activas.
- Revisar las 37 notas anteriores incluidas en el diff de la rama y confirmar que las modificaciones de navegación y metadatos son las esperadas.
- Reconciliar el único commit de `main` que estaba ausente de la rama. El workflow reconoce los tres archivos Markdown vacíos de la raíz únicamente cuando existe una nota canónica no vacía con el mismo nombre; tras integrar la rama, eliminarlos de `main` en un commit de limpieza.
- Repetir CI sobre el commit reconciliado y revisar el diff completo antes de fusionar.

## 7. Veredicto

**Controles automatizados superados en CI #869:** estructura, frontmatter YAML, detección de claves duplicadas, resolución de 492 referencias bibliográficas, consistencia automatizada del repositorio y auditoría estructural básica. Esto no equivale a aprobación editorial.

**Pendiente:** validación semántica y editorial independiente nota a nota, conservación de evidencia reproducible para las ejecuciones históricas e integración final con `main`.

Las notas nuevas mantienen el estado `draft`. No se declara completo ningún bloque por el mero hecho de que todos sus archivos existan o de que la CI estructural pase.
