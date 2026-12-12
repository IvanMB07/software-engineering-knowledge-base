# Informe consolidado de auditoría — Bloques 5-11

**Fecha:** 2026-12-12  
**Repositorio:** `IvanMB07/software-engineering-knowledge-base`  
**Rama:** `audit/bloques-05-11-integridad`  
**Estado:** los bloques 5 y 6 (18 notas) han completado la revisión técnica y editorial y sus notas están en `validated`. Los bloques 7-11 (40 notas) siguen pendientes de revisión completa. La rama no está lista para integrar.

## 1. Resumen ejecutivo

Los bloques 5-11 tienen sus **58 subtemas documentados e integrados**. Los bloques 5 y 6 están validados editorialmente (18/18); los bloques 7-11 (40 notas) siguen en revisión. La presencia documental no equivale por sí sola a aprobación editorial.

El repositorio contiene actualmente:

| Elemento | Recuento |
|---|---:|
| Notas de conocimiento | 95 |
| Notas de los bloques 5-11 | 58 |
| Fichas de fuentes | 154 |
| Referencias bibliográficas wikilink validadas | 498 |
| Archivos Markdown con frontmatter YAML comprobado | 288 |
| Notas revisadas por la auditoría estructural básica | 303 |
| Diagramas Mermaid revisados | 37 |

La ejecución CI #49005897075, sobre el commit `19891560e0c2f5b5e26750c332b1fd48e40a5778`, pasó las comprobaciones de YAML (288 archivos Markdown), referencias bibliográficas (95 notas de conocimiento y 498 wikilinks), consistencia del repositorio y auditoría estructural (303 notas; 37 diagramas Mermaid). Esta evidencia valida los controles automatizados, no la corrección semántica de cada afirmación ni el respaldo de cada fuente.

## 2. Alcance y trabajo realizado

### Bloque 5 — Datos y persistencia (8 notas) — VALIDADO

- Se revisaron las distinciones entre modelado conceptual, lógico y físico y se identificó el DDL como dialecto PostgreSQL.
- Se corrigieron generalizaciones sobre ACID, consistencia, CAP, BASE y garantías NoSQL.
- Se distinguió serializabilidad de serializabilidad estricta y se añadieron los comportamientos específicos de PostgreSQL para los niveles de aislamiento.
- Se revisaron índices compuestos, índices de cobertura, index-only scans, consultas SARGable, keyset pagination y búsqueda full-text.
- Se aclararon idempotencia, recuperación, backup y disponibilidad de Flyway Undo (Teams, no Community).
- Se delimitó cache-aside, TTL frente a evicción y el uso de bloqueos Redis.
- Se precisaron las confirmaciones requeridas en replicación síncrona y el retardo de la asíncrona.
- Se revisaron retención, RLS, supresión RGPD, copias de seguridad y sanitización conforme a NIST SP 800-88 Rev. 2.
- Se añadieron fichas de documentación primaria para PostgreSQL (aislamiento, particiones y tipos de datos) y Redgate Flyway.
- Las ocho notas tienen `estado: validated` y `revisado: 2026-12-12`.

### Bloque 6 — Verificación, pruebas y calidad (10 notas) — VALIDADO

- Se contrastó IEEE 1012-2024: cuatro niveles de integridad, asignados según criticidad y riesgo, con rigor de V&V proporcional.
- Se contrastaron ISO/IEC 25010:2023 (nueve características de producto) e ISO/IEC 25019:2023 (beneficialness, freedom from risk y acceptability), incluidas sus subcaracterísticas.
- Se corrigió la presentación de V&V como actividades que pueden solaparse, no como fases obligatoriamente secuenciales.
- Se separaron niveles, tipos y enfoques de prueba; la prueba exploratoria quedó clasificada como enfoque.
- Se revisaron ejemplos de Jest, integración con base de datos de prueba y Playwright; se corrigieron precisión numérica, fixtures y aserciones deterministas.
- Se revisaron dobles de prueba, contratos, testability y límites del mocking.
- Se matizó la interpretación de cobertura, densidad de defectos, KLOC y MTTR; las métricas no se tratan como objetivos de rendimiento individual.
- Se añadieron límites para pruebas de estrés en producción y se aclaró que variables de entorno no sustituyen un gestor de secretos.
- Se corrigieron las pautas de integración continua para comprobar componentes reales dentro del límite de integración y evitar omitir controles críticos por reducir tiempos.
- Se corrigió la referencia de Curtis et al.: el artículo sobre complejidad psicológica de mantenimiento es de 1979, no de 1988.
- Las diez notas tienen `estado: validated` y `revisado: 2026-12-12`.
- CI #49006534563 pasó sobre el commit `8cdc628260ddc4b5cf4f025b034ef80ce7d55cde`.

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

La comparación de árboles Git por SHA de blob con `main` identifica **68 archivos modificados, 9 añadidos y ninguno eliminado**: 58 notas de conocimiento de los bloques 5-11, 4 fichas de fuentes existentes, 2 README, 1 MOC, 1 plan de trabajo y 2 artefactos de auditoría. Los 9 archivos añadidos son nuevas fichas de fuentes. La rama de auditoría tiene un historial divergente por la integración previa mediante squash en `main`; para evitar arrastrar cientos de commits ya representados en el árbol principal, la integración final se preparará en una rama nueva basada en `main`, copiando únicamente estos 77 archivos con diferencias reales. Esta estrategia conserva los cambios de contenido sin duplicar el historial.

La rama también incorpora cambios en mapas, README, plan de trabajo, fichas de fuentes, pruebas y evidencias de ejecución.

## 6. Pendiente antes de integrar

- Completar la revisión semántica y editorial independiente de las 40 notas de los bloques 7-11. Los bloques 5 y 6 (18/18) ya están validados; los otros bloques han pasado una primera lectura, pero requieren contraste afirmación-fuente, revisión final de ejemplos/diagramas y decisión editorial individual. El seguimiento está en [revision-editorial-pendiente.md](revision-editorial-pendiente.md).
- Tratar `../audit-2026-12-12/issues-inventory.json` como inventario histórico de la auditoría inicial, no como backlog vigente: contiene diagnósticos ya corregidos y al menos un falso positivo de vocabulario (Caché, cuyo valor actual y correctivo coincidían). El checklist editorial y las comprobaciones actuales son las referencias activas.
- Crear la rama de integración desde el `main` actualizado, copiar solo los 68 archivos modificados y los 9 nuevos, y verificar que el diff resultante coincide exactamente con esos cambios.
- Repetir CI sobre el commit reconciliado y revisar el diff completo antes de fusionar.

## 7. Veredicto

**Controles automatizados superados en CI #49005897075:** estructura, frontmatter YAML, detección de claves duplicadas, resolución de 498 referencias bibliográficas, consistencia automatizada del repositorio y auditoría estructural básica. Esto no equivale a aprobación editorial.

**Pendiente:** validar las 40 notas de los bloques 7-11, reconciliar la evidencia histórica de las ejecuciones del orquestador e integrar finalmente con `main` después de repetir CI sobre el commit reconciliado.

El bloque 5 está cerrado; las notas de los bloques 6-11 mantienen `draft`. No se declara completo ningún otro bloque por el mero hecho de que todos sus archivos existan o de que la CI estructural pase.
