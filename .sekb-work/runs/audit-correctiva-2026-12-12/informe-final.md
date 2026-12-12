# Informe consolidado de auditoría — Bloques 5-11

**Fecha:** 2026-12-12  
**Repositorio:** `IvanMB07/software-engineering-knowledge-base`  
**Rama:** `audit/bloques-05-11-integridad`  
**Estado:** los bloques 5-10 (49 notas) han completado la revisión técnica y editorial y sus notas están en `validated`. El bloque 11 (9 notas) sigue pendiente de revisión completa. La rama no está lista para integrar.

## 1. Resumen ejecutivo

Los bloques 5-11 tienen sus **58 subtemas documentados e integrados**. Los bloques 5-10 están validados editorialmente (49/49); el bloque 11 (9 notas) sigue en revisión. La presencia documental no equivale por sí sola a aprobación editorial.

El repositorio contiene actualmente:

| Elemento | Recuento |
|---|---:|
| Notas de conocimiento | 95 |
| Notas de los bloques 5-11 | 58 |
| Fichas de fuentes | 168 |
| Referencias bibliográficas wikilink validadas | 517 |
| Archivos Markdown con frontmatter YAML comprobado | 302 |
| Notas revisadas por la auditoría estructural básica | 317 |
| Diagramas Mermaid revisados | 37 |

La ejecución CI #49010291530, sobre el commit `5f90b88406689c10706428ee4daef104e01423f7`, pasó las comprobaciones de YAML (302 archivos Markdown), referencias bibliográficas (95 notas de conocimiento y 517 wikilinks), consistencia del repositorio y auditoría estructural (317 notas; 37 diagramas Mermaid). Esta evidencia valida los controles automatizados, no la corrección semántica de cada afirmación ni el respaldo de cada fuente.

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

### Bloque 7 — Seguridad, privacidad y confianza (8 notas) — VALIDADO

- Se contrastó STRIDE y PASTA con OWASP y la bibliografía original; se mejoraron mitigaciones para manipulación de pedidos y exposición de datos de pago.
- Se revisaron principios de seguridad, fail-secure, mínimo privilegio, separación de funciones y defensa en profundidad.
- Se actualizaron autenticación, autorización, OAuth 2.0 y OIDC; se incorporó OpenID Connect Core 1.0 y se ajustaron contraseñas y biometría a NIST SP 800-63B-4.
- Se corrigió el ejemplo de HashiCorp Vault con GitHub OIDC: permisos mínimos, ruta KV v2 y exportación de secretos.
- Se actualizó validación de entradas a Pydantic v2 y RFC 8259; se añadieron límites para JSON Schema format, SSRF, XXE y codificación contextual.
- Se corrigió el workflow de dependencias con SHA completos, permisos mínimos, Dependency Review, npm ci y npm audit; se añadió SPDX/ISO 5962 y se distinguió SBOM de procedencia SLSA.
- Se actualizaron referencias de privacidad a NIST Privacy Framework 1.1 e ISO/IEC 27701:2025; se corrigieron alcance CCPA/CPRA, denominación LGPD, seudonimización, retención y supresión.
- Se actualizó respuesta a incidentes con NIST SP 800-61 Rev. 3 y se conservó Rev. 2 como modelo histórico; se corrigieron umbrales, contención, recuperación y herramientas SIEM/SOAR.
- Las ocho notas tienen `estado: validated` y `revisado: 2026-12-12`.

### Bloque 8 — Entrega, operación y evolución (9 notas) — VALIDADO

- Se corrigió la descripción del modelo de objetos Git y se enlazó la documentación oficial de transición SHA-1/SHA-256; se aclaró cuándo reescribir historial y cómo tratar ramas compartidas.
- Se precisó GitHub Flow, GitFlow, trunk-based development y la distinción entre Continuous Delivery y Continuous Deployment.
- Se revisó el pipeline de GitHub Actions: SHA completos, permisos, build, publicación de imagen y despliegue a staging; se dejó explícito que la promoción a producción requiere un job/entorno separado y que el ejemplo no incluye autenticación específica del proveedor.
- Se aclararon los límites de los entornos y la gestión de configuración; producción admite procedimientos de emergencia controlados además del pipeline ordinario.
- Se corrigió la diferencia entre Docker HEALTHCHECK y las probes de Kubernetes; se añadieron controles de estado Terraform, cifrado, locking, permisos y protección del state.
- Se revisó la instrumentación OpenTelemetry: import correcto de ConsoleSpanExporter, apagado ordenado del SDK y minimización de atributos y logs; se evitó registrar identificadores directos y stack traces en logs generales.
- Se ajustó el uso de escalado stateless y la hipótesis de Chaos Engineering a objetivos de estado estable y recuperación medibles.
- Se matizaron blue-green, rollback y cadencias de release; se añadió un proceso de hotfix con validación mínima y reconciliación de ramas.
- Se corrigió la duración del ejemplo de incidente (22 minutos) y se matizaron umbrales de alertas, bloqueo de orígenes y contención.
- Se renombró la ficha DORA para reflejar las cinco métricas actuales y se actualizaron sus enlaces en los bloques 8, 9 y 11.
- Las nueve notas tienen `estado: validated` y `revisado: 2026-12-12`.

### Bloque 9 — Procesos, equipos y gestión (8 notas) — VALIDADO

- Se actualizaron las referencias del ciclo de vida a ISO/IEC/IEEE 12207:2026 y CMMI v3.0; se mantuvieron PMBOK Guide 8.ª edición e ISO 31000:2018 con sus límites y estado de revisión.
- Se alineó Scrum con la Scrum Guide 2020: sprint de un mes o menos, Product Backlog no limitado a historias de usuario, INVEST como heurística y velocity como métrica opcional, no prescrita.
- Se corrigió Cost of Delay para distinguirlo de WSJF; se conservaron los cálculos ilustrativos y la separación entre Story Points y horas.
- Se revisaron RACI, Tuckman y Team Topologies; se corrigieron los límites entre SAFe y LeSS, se retiró la atribución errónea del modelo GRPI y se añadieron fuentes para seguridad psicológica y disfunciones de equipo.
- Se matizó la aplicación de métodos ágiles en entornos regulados y proyectos breves; se aclaró que la trazabilidad y documentación se adaptan al riesgo, contrato y norma aplicable.
- Se actualizó gestión de riesgos con CMMI v3.0, ISO 12207:2026, PMBOK 8 e ISO 31000; se precisó que matrices de riesgo son ordinales y que ROAM no sustituye la respuesta ni la aceptación formal.
- Se corrigió la guía de documentación: se sustituyó IEEE 830 por ISO/IEC/IEEE 29148:2018, se actualizó el ciclo de vida y se matizaron trazabilidad, Definition of Done y documentación regulatoria.
- Se revisaron las retrospectivas: la Prime Directive como pauta de facilitación, acciones pequeñas como heurística y no como máximo normativo, y decisiones de revisión con evidencia.
- Se alinearon las métricas DORA con las cinco métricas actuales y se revisaron Little's Law, SLE, cycle time, WIP y el modelo de calidad ISO/IEC 25010:2023.
- Se repararon tres wikilinks rotos detectados en una nota del bloque 11 (SAFe y seguridad psicológica). La reparación de enlaces no supone validar el contenido de esa nota.
- Las ocho notas tienen `estado: validated` y `revisado: 2026-12-12`.

**Verificación automatizada:** workflow `Documentation and audit` #49010291530, resultado `success` sobre el commit `5f90b88406689c10706428ee4daef104e01423f7`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las ocho notas de conocimiento del bloque 9. No declara validados los bloques 10-11 ni sustituye la revisión global del repositorio.

### Bloque 10 — Tecnologías y herramientas (6 notas) — VALIDADO

- Se aclaró la distinción entre lenguajes dinámicos y TypeScript, que añade tipado estático gradual a JavaScript.
- Se revisaron las definiciones de framework, biblioteca e inversión de control, así como los ejemplos de ecosistemas JavaScript/TypeScript, Java, Python y .NET.
- Se corrigió la redacción de la nota de herramientas de desarrollo y se matizó que la configuración compartida debe versionarse como código cuando sea viable.
- Se actualizó el modelo cloud: prestación por red, modelos de consumo y capacidad reservada, costes fijos residuales y responsabilidades del consumidor en SaaS.
- Se endureció el ejemplo CI/CD: acciones fijadas a SHA completos, permisos mínimos por job, escritura de paquetes solo en build y autenticación OIDC de Azure con contexto AKS explícito. Se alineó la imagen publicada con la desplegada.
- Se mejoró el ejemplo de seguridad en CI: permisos de CodeQL, ejecución de Snyk CLI fijada en dependencias, distinción entre SAST y linting, y sustitución de tfsec por Trivy config/Checkov.
- Se matizaron cumplimiento normativo, calidad de pruebas y pirámide de testing como heurística, no como regla universal.
- Las seis notas tienen `estado: validated` y `revisado: 2026-12-12`.

**Verificación automatizada:** workflow `Documentation and audit` #49010291530, resultado `success` sobre el commit `5f90b88406689c10706428ee4daef104e01423f7`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural.

**Alcance de la aprobación:** cubre las seis notas de conocimiento del bloque 10. No declara validado el bloque 11 ni sustituye la revisión global del repositorio.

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

La comparacióAntes de integrar, se compararán los árboles de `main` y de la rama de auditoría por SHA de blob. Como la rama tiene historial divergente por integraciones previas mediante squash, la integración se preparará en una rama nueva basada en `main` y se copiarán solo los archivos con diferencias reales. El número exacto de archivos modificados, añadidos o eliminados se recalculará en ese momento; no se utilizará el recuento histórico de esta auditoría.

La rama también incorpora cambios en mapas, README, plan de trabajo, fichas de fuentes, pruebas y evidencias de ejecución.

## 6. Pendiente antes de integrar

- Completar la revisión semántica y editorial independiente de las 9 notas del bloque 11. Los bloques 5-10 (49/49) ya están validados; el bloque pendiente ha pasado una primera lectura, pero requiere contraste afirmación-fuente, revisión final de ejemplos/diagramas y decisión editorial individual. El seguimiento está en [revision-editorial-pendiente.md](revision-editorial-pendiente.md).
- Tratar `../audit-2026-12-12/issues-inventory.json` como inventario histórico de la auditoría inicial, no como backlog vigente: contiene diagnósticos ya corregidos y al menos un falso positivo de vocabulario (Caché, cuyo valor actual y correctivo coincidían). El checklist editorial y las comprobaciones actuales son las referencias activas.
- Crear la rama de integración desde el `main` actualizado, copiar solo los 68 archivos modificados y los 9 nuevos, y verificar que el diff resultante coincide exactamente con esos cambios.
- Repetir CI sobre el commit reconciliado y revisar el diff completo antes de fusionar.

## 7. Veredicto

**Controles automatizados superados en CI #49010291530:** estructura, frontmatter YAML, detección de claves duplicadas, resolución de 517 referencias bibliográficas, consistencia automatizada del repositorio y auditoría estructural básica. Esto no equivale a aprobación editorial.

**Pendiente:** validar las 9 notas del bloque 11, reconciliar la evidencia histórica de las ejecuciones del orquestador e integrar finalmente con `main` después de repetir CI sobre el commit reconciliado.

Los bloques 5-10 están cerrados; las notas del bloque 11 mantienen `draft`. No se declara completo el bloque pendiente por el mero hecho de que todos sus archivos existan o de que la CI estructural pase.
