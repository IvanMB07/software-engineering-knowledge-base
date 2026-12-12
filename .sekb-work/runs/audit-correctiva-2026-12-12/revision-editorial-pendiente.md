# Checklist de revisión editorial independiente — Bloques 5-11

**Fecha de apertura:** 2026-12-12  
**Alcance:** 58 notas de conocimiento  
**Estado de integridad:** metadatos y referencias bibliográficas validados por CI; revisión editorial independiente pendiente.

## Primera pasada editorial — 2026-12-12

Se ha realizado una primera lectura de contenido de las 58 notas de los bloques 5-11. Esta pasada identifica y corrige defectos concretos, pero **no equivale a aprobación editorial completa**: las casillas de cierre permanecen sin marcar hasta terminar el contraste afirmación-fuente, la revisión exhaustiva de ejemplos, diagramas, límites y enlaces, y la decisión editorial final de cada nota.

| Bloque | Notas leídas en primera pasada | Correcciones aplicadas en primera pasada | Estado de revisión completa |
|---|---:|---|---|
| 5 — Datos y persistencia | 8/8 | Modelo relacional y DDL, índices y consultas, transacciones, caché, retención y migraciones | Pendiente |
| 6 — Verificación, pruebas y calidad | 10/10 | V&V, modelos ISO 25010/25019, ejemplo de integración, rendimiento/seguridad, revisión de código y umbrales de CI | Pendiente |
| 7 — Seguridad, privacidad y confianza | 8/8 | PASTA, principios de seguridad, factores de autenticación, secretos, validación de entradas, cadena de suministro, privacidad e incidentes | Pendiente |
| 8 — Entrega, operación y evolución | 9/9 | Branching, CI/CD, entornos, contenedores/IaC, DORA, fiabilidad, releases e incidentes | Pendiente |
| 9 — Procesos, equipos y gestión | 8/8 | Scrum/Kanban, estimación/WSJF, RACI/Tuckman, riesgos, documentación, retrospectivas y métricas de flujo | Pendiente |
| 10 — Tecnologías y herramientas | 6/6 | Lenguajes, observabilidad, herramientas de testing, CI/CD y cloud | Pendiente |
| 11 — IA aplicada a la Ingeniería del Software | 9/9 | Requisitos, diseño, desarrollo, testing, seguridad, datos/documentación, DevOps, gestión y mantenimiento | Pendiente |

### Hallazgos corregidos en esta pasada

- **Transacciones:** el ejemplo de transferencia podía acreditar la cuenta destino aunque el débito no hubiera afectado ninguna fila. Se añadió la comprobación de filas afectadas y el rollback ante fallos.
- **NoSQL y ACID:** se eliminó la generalización de que ACID sea propio de bases relacionales; el alcance de las transacciones depende del motor.
- **Caché:** se separó la expiración TTL de las políticas de evicción.
- **Replicación:** se precisaron el retardo de replicación, las condiciones necesarias para failover y los trade-offs de consistencia/latencia.
- **Migraciones:** se acotó la regla de no modificar migraciones ya aplicadas a entornos compartidos.
- **Verificación y validación:** se corrigió texto con mojibake, se eliminó una secuencia Mermaid que sugería que la verificación debe finalizar antes de validar y se precisó la interpretación de los niveles de integridad de IEEE 1012-2024.
- **Calidad del software:** se separaron los modelos ISO/IEC 25010:2023 (calidad de producto) e ISO/IEC 25019:2023 (calidad en uso); se añadió la ficha de fuente primaria de ISO/IEC 25019.
- **Pruebas E2E:** se corrigió el ejemplo Playwright para utilizar `expect(locator)` y la API de locators.
- **Dobles de prueba:** se corrigieron el mock de Jest y el ejemplo de adaptador de pagos, evitando presentar una llamada antigua de Stripe como patrón actual.
- **Revisión de código e integración continua:** se retiró el umbral universal de 400 líneas y se ajustaron los criterios de CI a la estrategia de ramas y a políticas de checks explícitas.
- **Seguridad y privacidad:** se corrigió la expansión de PASTA, se separaron los factores de autenticación, se matizó el uso de SMS/PSTN, se precisó la gestión de secretos y Kubernetes Secrets, y se distinguieron allowlists, denylists y codificación de salida. Se corrigieron obligaciones RGPD, pseudonimización y referencias SLSA/SSDF.
- **Entrega y operación:** se actualizaron las cinco métricas DORA, se matizaron RTO/RPO, disponibilidad, failover y reintentos, se corrigieron ejemplos de CI/CD y Docker y se aclaró el modelo de responsabilidad compartida cloud.
- **Procesos y equipos:** se corrigieron las accountabilities de Scrum, el alcance del Sprint Backlog, el uso de velocity, la fórmula WSJF, RACI, el modelo de Tuckman y las referencias PMBOK/ISO.
- **Tecnologías y herramientas:** se retiró HTML de la lista de lenguajes de programación, se precisaron los límites de observabilidad y cardinalidad, y se actualizaron nombres de herramientas y ejemplos de pipeline.
- **IA aplicada:** se actualizaron estándares de requisitos y calidad, se añadieron controles de privacidad y procedencia, se aclaró que la confianza declarada por un modelo no está calibrada y se reforzó la revisión de pruebas, código, documentación y decisiones asistidas por IA.

### Segunda pasada de precisión técnica — 2026-12-12

Se ha realizado una segunda pasada dirigida a ejemplos y afirmaciones de mayor riesgo. No sustituye el contraste completo de cada nota con todas sus fuentes.

- **Datos:** se completó el DDL de pedido/producto/línea de pedido; se corrigieron la configuración de búsqueda de texto de PostgreSQL, el ejemplo de bloqueo Redis, el alcance de borrado y pseudonimización y los límites de backup/recuperación.
- **Calidad y pruebas:** se alineó el modelo de calidad en uso de ISO/IEC 25019:2023 con sus tres características; se corrigió el ejemplo de prueba de integración, se acotaron umbrales de CI y se aclaró el uso de EXPLAIN ANALYZE.
- **Seguridad:** se corrigió el ejemplo de Vault GitHub Action y su autenticación OIDC, se matizó la biometría y las preguntas de seguridad, y se reforzaron los límites de logging de datos personales y financieros.
- **Operación:** se separaron los Four Golden Signals de Google SRE de las cinco métricas DORA; se actualizó la inicialización de OpenTelemetry JS, se separaron liveness/readiness y se corrigieron SemVer y el ejemplo de publicación/despliegue CI/CD.
- **Procesos:** se corrigió la composición del Cost of Delay en WSJF, se eliminó el doble cómputo de una historia en el plan de sprint y se matizó la trazabilidad bidireccional como requisito dependiente del riesgo y del contrato.
- **Tecnologías:** se corrigieron distinciones de paradigmas y frameworks, se actualizó el nombre SonarQube Cloud y se aclaró la reproducibilidad de imágenes Docker y fragmentos Terraform.
- **IA:** se actualizaron referencias de arquitectura, incidentes, requisitos, gestión y mantenimiento, y se reforzó la revisión humana de resultados y la gobernanza de datos. Se sustituyeron las referencias obsoletas de Code Climate Quality por Qlty y SWE-agent por mini-SWE-agent, distinguiendo el agente del benchmark SWE-bench.

### Pendiente para las 58 notas leídas

- Contrastar cada afirmación técnica relevante con las fuentes primarias enlazadas; la resolución automática de wikilinks no prueba el respaldo semántico.
- Verificar todos los ejemplos de código, diagramas y tablas; comprobar que no haya contradicciones entre explicación, límites y enlaces.
- Registrar hallazgos residuales y una decisión editorial por nota.

Las 58 notas han pasado por una primera lectura de contenido; ninguna debe marcarse como `validated` hasta completar el contraste afirmación-fuente, la comprobación técnica de ejemplos y la revisión editorial independiente.

## Criterios por nota

- [x] Archivo presente y enlazado desde la navegación del bloque.
- [x] Frontmatter YAML válido y sin claves duplicadas.
- [x] Referencias de `fuentes` con wikilinks resolubles a fichas de `03-fuentes/`.
- [ ] Contrastar las afirmaciones técnicas relevantes con las fuentes primarias.
- [ ] Revisar exactitud, límites, excepciones, ejemplos y terminología.
- [ ] Revisar diagramas, código y tablas contra el texto y las fuentes.
- [ ] Registrar hallazgos, correcciones y decisión editorial.

## Bloque 5 — Datos y persistencia

- [x] **Modelado de datos** — 02-conocimiento/conceptos/Modelado de datos.md (contraste de Codd 1970, SWEBOK 4.0a, DDIA y SQL/Foundation; DDL identificada como específica de PostgreSQL).
- [x] **Bases de datos relacionales y no relacionales** — 02-conocimiento/tecnologias/Bases de datos relacionales y no relacionales.md (contraste de Codd, SQL/Foundation, DDIA, Dynamo y Spanner; matizados límites de RDBMS, documento, wide-column y NewSQL).
- [x] **Transacciones y consistencia** — 02-conocimiento/conceptos/Transacciones y consistencia.md (contraste de Gray/Reuter, Brewer, Pritchett, SQL/Foundation y DDIA; ajustadas garantías de durabilidad, 2PC y sintaxis del ejemplo).
- [x] **Índices y consultas** — 02-conocimiento/practicas/Índices y consultas.md (contraste de SQL/Foundation, DDIA y PostgreSQL; matizados index-only scans, SARGability y EXPLAIN ANALYZE).
- [x] **Migraciones de esquema** — 02-conocimiento/procedimientos/Migraciones de esquema.md (contraste de Ambler/Sadalage, Continuous Delivery, ISO 14764 y documentación oficial de Flyway; corregidos backup, undo, validate y repair).
- [x] **Caché** — 02-conocimiento/patrones/Caché.md (contraste de DDIA, Microsoft Cache-Aside y AWS Reliability; añadidos riesgos de write-behind, privacidad HTTP y expiración de locks).
- [x] **Replicación y particionamiento** — 02-conocimiento/arquitecturas/Replicación y particionamiento.md (contraste de Brewer, Dynamo, Spanner, DDIA y AWS Reliability; precisados PACELC, quorum y condiciones de failover).
- [x] **Integridad, retención y ciclo de vida de datos** — 02-conocimiento/practicas/Integridad, retención y ciclo de vida de datos.md (contraste de GDPR, NIST 800-88 Rev. 2, NIST Privacy Framework, ISO 27001, DAMA y Kimball; corregidos plazos, ON DELETE y ejemplos PostgreSQL).

## Bloque 6 — Verificación, pruebas y calidad

- [x] **Verificación y validación** — 02-conocimiento/conceptos/Verificación y validación.md (contraste de IEEE 1012-2024 y SWEBOK 4.0a; corregido ejemplo y revisada la interpretación de niveles de integridad).
- [x] **Calidad del software** — 02-conocimiento/conceptos/Calidad del software.md (contraste de ISO/IEC 25010:2023, ISO/IEC 25019:2023 y SWEBOK; alineadas las nueve características de producto y las tres de calidad en uso con sus subcaracterísticas).
- [x] **Niveles y tipos de pruebas** — 02-conocimiento/conceptos/Niveles y tipos de pruebas.md (contraste de ISTQB CTFL 4.0.1 y SWEBOK; alineados cinco niveles y tipos funcionales/no funcionales, caja negra/blanca y relacionados con cambios).
- [x] **Pruebas unitarias, integración y extremo a extremo** — 02-conocimiento/practicas/Pruebas unitarias, integración y extremo a extremo.md (contraste de ISTQB, Jest, Playwright, SWEBOK y Practical Test Pyramid; ajustados límites de la pirámide, evidencia y ejemplos).
- [x] **Dobles de prueba** — 02-conocimiento/patrones/Dobles de prueba.md (contraste de Meszaros y Fowler; precisadas las diferencias entre mock, stub, spy y fake y los límites del fake en integración).
- [x] **Diseño para la comprobabilidad** — 02-conocimiento/principios/Diseño para la comprobabilidad.md (contraste de ISO/IEC 25010:2023, SWEBOK, IEEE 1012 y Meszaros; límites de testabilidad y sobre-mockeo revisados).
- [x] **Cobertura y límites de las métricas** — 02-conocimiento/practicas/Cobertura y límites de las métricas.md (contraste de SWEBOK, ISO 25010, McCabe y Curtis; matizados Goodhart, densidad LOC y herramientas .NET).
- [x] **Pruebas de rendimiento y seguridad** — 02-conocimiento/practicas/Pruebas de rendimiento y seguridad.md (contraste de ISO 25010, IEEE 1012, NIST 800-53/800-115 y OWASP ZAP; matizados umbrales de rendimiento y ejecución CI).
- [x] **Revisión de código** — 02-conocimiento/practicas/Revisión de código.md (contraste de Google Engineering Practices, SWEBOK e IEEE 1012; ajustada la profundidad de revisión por riesgo y política del repositorio).
- [x] **Integración continua y calidad automatizada** — 02-conocimiento/procedimientos/Integración continua y calidad automatizada.md (contraste de Fowler, GitHub Actions, ISO/IEC/IEEE 12207:2026, SWEBOK e IEEE 1012; corregidos SonarScanner, MTTR de CI y gates por riesgo/código nuevo).

## Bloque 7 — Seguridad, privacidad y confianza

- [x] **Modelado de amenazas** — 02-conocimiento/practicas/Modelado de amenazas.md (contraste de OWASP Threat Modeling, Microsoft TMT, NIST SP 800-30, ISO 27001 y SWEBOK; referencias metodológicas normalizadas).
- [x] **Principios de seguridad** — 02-conocimiento/principios/Principios de seguridad.md (contraste de Saltzer/Schroeder, NIST SP 800-53, ISO 27001 y SWEBOK; eliminado alias OWASP incorrecto).
- [x] **Autenticación y autorización** — 02-conocimiento/tecnologias/Autenticación y autorización.md (contraste de NIST SP 800-63B-4, RFC 6749, RFC 9700, OWASP y OIDC Core; actualizada política de contraseñas y MFA de administradores).
- [x] **Gestión de secretos** — 02-conocimiento/configuracion/Gestión de secretos.md (contraste de AWS Secrets Manager, HashiCorp Vault, OWASP y NIST SP 800-57 Rev. 5; corregidos rotación, Vault Action y OIDC).
- [ ] **Validación de entradas** — 02-conocimiento/practicas/Validación de entradas.md
- [ ] **Seguridad de dependencias y cadena de suministro** — 02-conocimiento/practicas/Seguridad de dependencias y cadena de suministro.md
- [ ] **Privacidad y minimización de datos** — 02-conocimiento/conceptos/Privacidad y minimización de datos.md
- [ ] **Registro seguro y respuesta a incidentes** — 02-conocimiento/procedimientos/Registro seguro y respuesta a incidentes.md

## Bloque 8 — Entrega, operación y evolución

- [ ] **Control de versiones y colaboración** — 02-conocimiento/practicas/Control de versiones y colaboración.md
- [ ] **Estrategias de branching y revisión** — 02-conocimiento/practicas/Estrategias de branching y revisión.md
- [ ] **Build, integración y despliegue continuos** — 02-conocimiento/procedimientos/Build, integración y despliegue continuos.md
- [ ] **Entornos y configuración** — 02-conocimiento/configuracion/Entornos y configuración.md
- [ ] **Contenedores e infraestructura como código** — 02-conocimiento/tecnologias/Contenedores e infraestructura como código.md
- [ ] **Observabilidad logs, métricas y trazas** — 02-conocimiento/practicas/Observabilidad logs, métricas y trazas.md
- [ ] **Fiabilidad, disponibilidad y recuperación** — 02-conocimiento/arquitecturas/Fiabilidad, disponibilidad y recuperación.md
- [ ] **Gestión de cambios y releases** — 02-conocimiento/procedimientos/Gestión de cambios y releases.md
- [ ] **Incidentes y aprendizaje operativo** — 02-conocimiento/practicas/Incidentes y aprendizaje operativo.md

## Bloque 9 — Procesos, equipo y gestión

- [ ] **Ciclo de desarrollo y modelos de proceso** — 02-conocimiento/metodologias/Ciclo de desarrollo y modelos de proceso.md
- [ ] **Ágil Scrum Kanban y cuándo aplican** — 02-conocimiento/metodologias/Ágil Scrum Kanban y cuándo aplican.md
- [ ] **Estimación planificación y priorización** — 02-conocimiento/practicas/Estimación planificación y priorización.md
- [ ] **Trabajo en equipo y colaboración** — 02-conocimiento/practicas/Trabajo en equipo y colaboración.md
- [ ] **Gestión de riesgos** — 02-conocimiento/practicas/Gestión de riesgos.md
- [ ] **Documentación técnica** — 02-conocimiento/practicas/Documentación técnica.md
- [ ] **Revisiones y retrospectivas** — 02-conocimiento/procedimientos/Revisiones y retrospectivas.md
- [ ] **Métricas de flujo y resultados** — 02-conocimiento/practicas/Métricas de flujo y resultados.md

## Bloque 10 — Tecnologías y herramientas

- [ ] **Lenguajes y paradigmas** — 02-conocimiento/tecnologias/Lenguajes y paradigmas.md
- [ ] **Frameworks y bibliotecas** — 02-conocimiento/tecnologias/Frameworks y bibliotecas.md
- [ ] **Herramientas de desarrollo** — 02-conocimiento/herramientas/Herramientas de desarrollo.md
- [ ] **Plataformas cloud** — 02-conocimiento/tecnologias/Plataformas cloud.md
- [ ] **Sistemas de build y CI-CD** — 02-conocimiento/herramientas/Sistemas de build y CI-CD.md
- [ ] **Herramientas de testing, observabilidad y seguridad** — 02-conocimiento/herramientas/Herramientas de testing, observabilidad y seguridad.md

## Bloque 11 — IA aplicada a la Ingeniería del Software

- [ ] **Descubrimiento y análisis de requisitos** — 02-conocimiento/practicas/Descubrimiento y análisis de requisitos.md
- [ ] **Diseño, modelado y arquitectura asistidos por IA** — 02-conocimiento/practicas/Diseño, modelado y arquitectura asistidos por IA.md
- [ ] **Desarrollo, comprensión y refactorización de código** — 02-conocimiento/practicas/Desarrollo, comprensión y refactorización de código.md
- [ ] **Testing, verificación y aseguramiento de calidad** — 02-conocimiento/practicas/Testing, verificación y aseguramiento de calidad.md
- [ ] **Seguridad y análisis de vulnerabilidades** — 02-conocimiento/practicas/Seguridad y análisis de vulnerabilidades.md
- [ ] **Datos, documentación y gestión del conocimiento técnico** — 02-conocimiento/practicas/Datos, documentación y gestión del conocimiento técnico.md
- [ ] **DevOps, observabilidad y operaciones** — 02-conocimiento/practicas/DevOps, observabilidad y operaciones.md
- [ ] **Gestión de proyectos, planificación y colaboración** — 02-conocimiento/practicas/Gestión de proyectos, planificación y colaboración.md
- [ ] **Mantenimiento, modernización y evolución del software** — 02-conocimiento/practicas/Mantenimiento, modernización y evolución del software.md

## Criterio de cierre

Un bloque solo podrá declararse editorialmente validado cuando todas sus notas tengan revisión completada, los hallazgos estén resueltos o aceptados explícitamente y exista evidencia conservada. La aprobación estructural de CI no sustituye este criterio.
