# Investigación: calidad-001 — Verificación y validación

| Campo | Valor |
|-------|-------|
| ID | calidad-001 |
| Título | Verificación y validación |
| Tipo | concept |
| Ámbitos | [calidad, verificacion] |
| Carpeta investigación | tasks/calidad-001/research.md |
| RUN-ID | run-20261211-block6-001 |
| Fecha | 2026-12-11 |
| Estado del artefacto | research (borrador de investigación, no nota final de SEKB) |

## 1. Definición clara y precisa

**Verificación (Verification)** es el proceso de evaluar productos de software (requisitos, diseño, código y artefactos intermedios) para determinar si cumplen con las especificaciones, estándares y diseños definidos. Responde a la pregunta: «¿Estamos construyendo el producto bien?» (conformidad con la especificación).

**Validación (Validation)** es el proceso de evaluar el software durante o al final del desarrollo para determinar si satisface las necesidades reales del usuario y el uso previsto en su entorno operativo. Responde a la pregunta: «¿Estamos construyendo el producto correcto?» (adecuación a la necesidad del stakeholder).

**Relación fundamental (IEEE 1012-2016):** la verificación precede y habilita la validación. No se puede validar un producto que no se haya verificado primero. V&V no son una fase final, sino actividades transversales a lo largo de todo el ciclo de vida del software. V&V no garantizan la ausencia de defectos: aportan evidencia de conformidad y adecuación dentro de un nivel de rigor y coste acordado.

## 2. Fuentes autorizadas

| Fuente | Tipo | Aporte |
|--------|------|--------|
| [[IEEE 1012 - Verificación y validación de software]] | IEEE Std 1012-2016, IEEE Computer Society | Definiciones canónicas de V&V, actividades por fase del SDLC, técnicas (revisiones, análisis estático, pruebas dinámicas, análisis formal), 4 niveles de integridad/rigor, métricas V&V (DDE, trazabilidad, defectos escapados), relación con otros estándares. Nota source ya existente en 03-fuentes/. |
| ISO/IEC 12207 | Estándar ISO/IEC | Procesos de ciclo de vida que incluyen Verificación, Validación y Verificación y Validación; mapeo directo con IEEE 1012. |
| IEEE 830 | IEEE | SRS como entrada principal del plan V&V; cualidades de requisitos (verificable, trazable) que habilitan V&V. |
| IEEE 1074 | IEEE | Detalla actividades V&V por proceso de ciclo de vida. |
| ISO/IEC 25010:2023 | ISO/IEC | Modelo de calidad para definir criterios de validación (atributos no funcionales). Nota source ya existente en 03-fuentes/. |
| SWEBOK Guide v4.0 | IEEE Computer Society | KA «Software Quality» y KA «Software Testing»; V&V es transversal a ambas. Nota source ya existente en 03-fuentes/. |
| CMMI v2.0 | CMMI Institute | Áreas de proceso VER (Verificación) y VAL (Validación) en nivel de madurez 3. Nota source en 03-fuentes/. |
| IEEE 610.12-1990 | IEEE | Glosario de terminología de ingeniería del software (términos base verification/validation). Nota source en 03-fuentes/. |

## 3. Nivel de confianza: ALTA

Definiciones establecidas en estándares IEEE consolidados (1012-2016, 610.12-1990), con nota source ya incorporada al repo que las desarrolla. Riesgo mínimo de reinterpretación.

## 4. Elementos clave que debe contener la nota final

- Definición de verificación y validación con las preguntas canónicas de IEEE 1012 («¿construimos el producto bien?» / «¿construimos el producto correcto?»).
- Tabla comparativa: foco, actividades, artefactos, momento del ciclo de vida.
- Regla de precedencia: verificación precede y habilita validación; no se valida sin verificar.
- Actividades por fase del SDLC (concepto, requisitos, diseño, implementación, integración, sistema/aceptación, operación/mantenimiento).
- Técnicas V&V: revisiones e inspecciones, análisis estático, pruebas dinámicas, análisis formal, simulación/prototipado.
- Niveles de integridad y rigor V&V (4 niveles de IEEE 1012 según consecuencia del fallo).
- Métricas V&V: DDE, trazabilidad bidireccional requisitos↔diseño↔código↔pruebas, cobertura de requisitos, defectos escapados.
- Relación con calidad: ISO/IEC 25010 como base de criterios de validación; V&V evidencia calidad, no la declara absoluta.
- Definition of Done y quality gates en CI/CD (estático → unitario → integración → validación de staging → canary).
- Shift-left V&V y límites: V&V reduce riesgo, no elimina defectos.

## 5. Posibles wikilinks internos

Mismo bloque (BLOQUE 6): [[Calidad del software]], [[Niveles y tipos de pruebas]], [[Pruebas unitarias, integración y extremo a extremo]], [[Dobles de prueba]], [[Diseño para la comprobabilidad]], [[Cobertura y límites de las métricas]], [[Revisión de código]], [[Integración continua y calidad automatizada]].

Notas existentes en 02-conocimiento/: [[Manejo de errores]], [[Validación de requisitos]], [[Atributos de calidad y restricciones]], [[Atributos de calidad y trade-offs]], [[ISO-IEC 25010-2023 - Modelo de calidad del producto]], [[Ciclo de vida y proceso de desarrollo]].

Fuentes en 03-fuentes/: [[IEEE 1012 - Verificación y validación de software]], [[SWEBOK Guide v4.0 - IEEE Computer Society]], [[CMMI v2.0 - Marco de madurez]], [[ISO/IEC 12207 - Ciclo de vida del software]], [[IEEE 830 - Especificación de requisitos de software]], [[IEEE 1074 - Procesos de ciclo de vida del software]].

## 6. Ejemplos prácticos aplicables

- **Verificación en implementación:** code review de un pull request + análisis estático (linting, SonarQube/ESLint) antes de mezclar a la rama principal.
- **Validación de sistema:** prueba de aceptación de usuario (UAT) con criterios de aceptación reales antes del release.
- **Quality gate en CI:** pipeline que bloquea el despliegue si fallan: análisis estático → pruebas unitarias → pruebas de integración → despliegue en staging y smoke test.
- **Trazabilidad:** cada requisito funcional vinculado a al menos un caso de prueba y a código; defectos escapados a producción analizan causa raíz y se añaden pruebas de regresión.