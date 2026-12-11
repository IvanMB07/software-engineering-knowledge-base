# Investigación: calidad-010 — Integración continua y calidad automatizada

**RUN-ID:** run-20261211-block6-001  
**ID:** calidad-010  
**Título:** Integración continua y calidad automatizada  
**Tipo:** procedure  
**Ambios:** [calidad, operaciones, devops]  
**Estado:** hallazgo (investigación, preNota)

---

## 1. Definición clara y precisa

La **integración continua y calidad automatizada** es el procedimiento de integrar cambios de código con frecuencia (idealmente varias veces al día) en una rama compartida, construyéndolos y verificándolos de forma automática en cada integración mediante un pipeline que ejecuta análisis estático, pruebas unitarias, pruebas de integración y quality gates, de modo que los defectos se detecten temprano y el estado del software principal permanezca siempre verificable y desplegable.

La calidad automatizada consiste en codificar criterios de calidad como verificaciones ejecutables sin intervención manual en el camino crítico: linting, análisis estático de calidad y seguridad, pruebas, cobertura informativa y umbrales de aceptación que bloquean o permiten la integración. Es una práctica operativa de DevOps que vincula desarrollo, verificación y entrega.

## 2. Fuentes autorizadas

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA Software Construction (integración continua, construcción automática) y KA Software Quality (quality gates, verificación automatizada).
- [[IEEE 1012 - Verificación y validación de software]] — quality gates en CI/CD, V&V automatizado por fase, shift-left de verificación y validación.
- [[ISO-IEC 12207 - Ciclo de vida del software]] — procesos de integración, verificación y validación automatizables en el ciclo de vida.
- Martin Fowler — *Continuous Integration* (práctica: integración frecuente, build automático, testes en cada integración, romper el build tiene prioridad máxima).
- Jez Humble y David Farley — *Continuous Delivery* — pipeline de despliegue, quality gates, automatización de pruebas como requisito de entrega continua.
- DORA / State of DevOps Report — métricas de desempeño de entrega (frecuencia de despliegue, tiempo de plomo, tasa de fallo, tiempo de restauración) vinculadas a automatización de pruebas y CI.

## 3. Nivel de confianza

**Alta.** La práctica de CI y calidad automatizada está bien documentada en SWEBOK, IEEE 1012, ISO/IEC 12207 y literatura canónica de entrega continua. La selección de herramientas y umbrales concretos es contextual; el procedimiento general es estable.

## 4. Elementos clave que debe contener la nota final

- Objetivo: detectar defectos temprano, mantener la rama principal en estado verificable, reducir tiempo de retroalimentación, habilitar entrega continua.
- Prerrequisitos: control de versiones, build automático reproducible, suite de pruebas automatizadas, entorno de ejecución aislado (contenedor o máquina limpia), definición de done.
- Pasos del pipeline: commit → build → análisis estático (linting, calidad, seguridad SAST) → pruebas unitarias → pruebas de integración → empaquetado → calidad gate (cobertura informativa, umbrales de defects críticos) → artefacto versiónado → despliegue a entorno de pruebas (opcional dentro del alcance de CI).
- Quality gates: condiciones de entrada/salida por etapa; un gate fallido detiene el pipeline y bloquea la integración hasta resolverlo.
- Calidad automatizada como código: configuración de pipeline versionada junto al código (pipelines as code), no configuración manual en la herramienta.
- Feedback rápido: las verificaciones rápidas (lint, unit tests) primero; las más lentas (integración, rendimiento) después, para minimizar tiempo de espera.
- Recuperación ante errores: build roto tiene prioridad máxima; rollback rápido; revertir cambios que rompan la rama principal; investigar causa raíz de fallos intermitentes (flaky tests).
- Métricas: frecuencia de integración, tiempo de build/pipeline, tasa de fallo de build, defects detectados en CI vs en producción, tiempo de plomo.
- Limitaciones: CI no sustituye pruebas de aceptación manuales ni revisión de código; calidad automatizada verifica lo que se codificó como prueba, no toda la calidad del sistema.

## 5. Posibles wikilinks internos

**Este bloque (6):**
- [[calidad-006|Diseño para la comprobabilidad]] — CI ejecuta pruebas que requieren diseño comprobable.
- [[calidad-007|Cobertura y límites de las métricas]] — CI reporta cobertura como señal informativa, no como objetivo.
- [[calidad-008|Pruebas de rendimiento y seguridad]] — CI ejecuta pruebas de rendimiento y seguridad como gates.
- [[calidad-009|Revisión de código]] — la revisión suele ser paso previo al merge gate en CI.
- [[Verificación y validación]] — V&V automatizado en pipeline.
- [[Niveles y tipos de pruebas]] — pruebas que CI ejecuta en cada integración.

**Notas existentes en 02-conocimiento/:**
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]

## 6. Ejemplos prácticos aplicables

**Pipeline de CI (ejemplo conceptual):**
```
1. Push a rama de funcionalidad
2. Build + compilar (fallo rápido si no compila)
3. Linting y formateo (fallo si hay errores de estilo)
4. Análisis estático de calidad y seguridad (SAST) — gate: no vulnerabilidades críticas
5. Pruebas unitarias — gate: todas pasan
6. Pruebas de integración con base de datos efímera — gate: todas pasan
7. Empaquetar artefacto con versión (Git SHA)
8. Reportar cobertura (informativo, no bloqueante salvo umbral acordado)
9. Si todo pasa: merge permitido a rama principal tras revisión de código
```

**Recuperación ante build roto:**
> El desarrollador cuya integración rompió el build lo arregla antes de continuar con nuevas funcionalidades; si no se resuelve en tiempo acordado, se revierte el cambio que lo rompió para mantener la rama principal desplegable.

**shortcut:** No bloquear el pipeline con pruebas lentas o inestables en el camino crítico. Las pruebas de rendimiento o de integración pesada pueden ejecutarse en etapas separadas o en programación nocturna, no como gate de cada commit, para evitar desincentivar las integraciones frecuentes.