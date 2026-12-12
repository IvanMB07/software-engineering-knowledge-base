# Checklist de revisión editorial independiente — Bloques 5-11

**Fecha de apertura:** 2026-12-12  
**Alcance:** 58 notas de conocimiento  
**Estado de integridad:** metadatos y referencias bibliográficas validados por CI; revisión editorial independiente pendiente.

## Primera pasada editorial — 2026-12-12

Se ha realizado una primera lectura de contenido de las 58 notas de los bloques 5-11. Esta pasada identifica y corrige defectos concretos, pero **no equivale a aprobación editorial completa**: las casillas de cierre permanecen sin marcar hasta terminar el contraste afirmación-fuente, la revisión exhaustiva de ejemplos, diagramas, límites y enlaces, y la decisión editorial final de cada nota.

| Bloque | Notas leídas en primera pasada | Correcciones aplicadas en primera pasada | Estado de revisión completa |
|---|---:|---|---|
| 5 — Datos y persistencia | 8/8 | Revisión técnica y editorial cerrada; ejemplos, fuentes y enlaces contrastados | **Validado (8/8)** |
| 6 — Verificación, pruebas y calidad | 10/10 | Revisión técnica y editorial cerrada; normas, ejemplos, métricas, diagramas y enlaces contrastados | **Validado (10/10)** |
| 7 — Seguridad, privacidad y confianza | 8/8 | Revisión técnica y editorial cerrada; estándares, ejemplos, referencias legales y controles de seguridad contrastados | **Validado (8/8)** |
| 8 — Entrega, operación y evolución | 9/9 | Revisión técnica y editorial cerrada; ejemplos de pipeline, observabilidad, IaC, fiabilidad, releases e incidentes contrastados | **Validado (9/9)** |
| 9 — Procesos, equipos y gestión | 8/8 | Revisión técnica y editorial cerrada; modelos, estándares, métricas y prácticas de gestión contrastados | **Validado (8/8)** |
| 10 — Tecnologías y herramientas | 6/6 | Revisión técnica y editorial cerrada; ejemplos de CI, seguridad, cloud y herramientas contrastados | **Validado (6/6)** |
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

### Cierre editorial — Bloque 5

**Resultado:** validado; 8/8 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
- Contraste de las afirmaciones sobre modelado relacional, SQL, transacciones, ACID, aislamiento, CAP/BASE, NoSQL, índices, caché, replicación, migraciones y ciclo de vida de datos con las fichas de fuentes enlazadas.
- Contraste adicional de comportamientos específicos de PostgreSQL con su documentación oficial (aislamiento, índices, tipos de datos y mantenimiento de particiones).
- Contraste de la disponibilidad de Flyway Undo con la documentación vigente de Redgate: Teams; no disponible en Community.
- Revisión de ejemplos SQL y comandos: DDL PostgreSQL, transferencias, índices de cobertura, búsqueda full-text, keyset pagination, migraciones, Redis lock, particiones, RLS, retención y backup/restore.
- Corrección de afirmaciones absolutas o ambiguas sobre ACID/NoSQL, serializabilidad estricta, efectos externos al rollback, consistencia de réplicas, TTL frente a evicción y supresión RGPD.
- Revisión de navegación desde el MOC y el mapa de cobertura.

**Fuentes primarias añadidas:** PostgreSQL Documentation — Transaction Isolation; Table Partitioning; Data Types; Redgate Flyway — Migrations and Undo.

**Verificación automatizada:** workflow de GitHub Actions `Documentation and audit` #49005897075, asociado al commit `19891560e0c2f5b5e26750c332b1fd48e40a5778`, resultado `success`. La ejecución validó YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final de la rama antes de integrar.

**Alcance de la aprobación:** cubre las ocho notas de conocimiento del bloque 5. No declara validados los bloques 6-11 ni sustituye la revisión global del repositorio.

### Pendiente para las 9 notas restantes (bloque 11)

- Contrastar cada afirmación técnica relevante con las fuentes primarias enlazadas; la resolución automática de wikilinks no prueba el respaldo semántico.
- Verificar todos los ejemplos de código, diagramas y tablas; comprobar que no haya contradicciones entre explicación, límites y enlaces.
- Registrar hallazgos residuales y una decisión editorial por nota.

Las notas de los bloques 5-10 (49 en total) han completado el contraste de fuentes, la revisión técnica de ejemplos y la revisión editorial; se han marcado `validated` con `revisado: 2026-12-12`. Las 9 notas del bloque 11 siguen en `draft` hasta completar esos mismos criterios.

## Criterios por nota

- [x] Archivo presente y enlazado desde la navegación del bloque.
- [x] Frontmatter YAML válido y sin claves duplicadas.
- [x] Referencias de `fuentes` con wikilinks resolubles a fichas de `03-fuentes/`.
- [ ] Contrastar las afirmaciones técnicas relevantes con las fuentes primarias.
- [ ] Revisar exactitud, límites, excepciones, ejemplos y terminología.
- [ ] Revisar diagramas, código y tablas contra el texto y las fuentes.
- [ ] Registrar hallazgos, correcciones y decisión editorial.

## Bloque 5 — Datos y persistencia (cerrado el 2026-12-12)

- [x] **Modelado de datos** — 02-conocimiento/conceptos/Modelado de datos.md
- [x] **Bases de datos relacionales y no relacionales** — 02-conocimiento/tecnologias/Bases de datos relacionales y no relacionales.md
- [x] **Transacciones y consistencia** — 02-conocimiento/conceptos/Transacciones y consistencia.md
- [x] **Índices y consultas** — 02-conocimiento/practicas/Índices y consultas.md
- [x] **Migraciones de esquema** — 02-conocimiento/procedimientos/Migraciones de esquema.md
- [x] **Caché** — 02-conocimiento/patrones/Caché.md
- [x] **Replicación y particionamiento** — 02-conocimiento/arquitecturas/Replicación y particionamiento.md
- [x] **Integridad, retención y ciclo de vida de datos** — 02-conocimiento/practicas/Integridad, retención y ciclo de vida de datos.md

## Bloque 6 — Verificación, pruebas y calidad (cerrado el 2026-12-12)

- [x] **Verificación y validación** — 02-conocimiento/conceptos/Verificación y validación.md
- [x] **Calidad del software** — 02-conocimiento/conceptos/Calidad del software.md
- [x] **Niveles y tipos de pruebas** — 02-conocimiento/conceptos/Niveles y tipos de pruebas.md
- [x] **Pruebas unitarias, integración y extremo a extremo** — 02-conocimiento/practicas/Pruebas unitarias, integración y extremo a extremo.md
- [x] **Dobles de prueba** — 02-conocimiento/patrones/Dobles de prueba.md
- [x] **Diseño para la comprobabilidad** — 02-conocimiento/principios/Diseño para la comprobabilidad.md
- [x] **Cobertura y límites de las métricas** — 02-conocimiento/practicas/Cobertura y límites de las métricas.md
- [x] **Pruebas de rendimiento y seguridad** — 02-conocimiento/practicas/Pruebas de rendimiento y seguridad.md
- [x] **Revisión de código** — 02-conocimiento/practicas/Revisión de código.md
- [x] **Integración continua y calidad automatizada** — 02-conocimiento/procedimientos/Integración continua y calidad automatizada.md

### Cierre editorial — Bloque 6

**Resultado:** validado; 10/10 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
- Contraste de V&V e integridad con IEEE 1012-2024; se comprobó el esquema de cuatro niveles y su asignación basada en criticidad/riesgo.
- Contraste de los modelos ISO/IEC 25010:2023 (nueve características de producto) e ISO/IEC 25019:2023 (beneficialness, freedom from risk y acceptability), incluidas sus subcaracterísticas.
- Revisión de niveles, tipos y enfoques de prueba; se separó la prueba exploratoria como enfoque y no como nivel.
- Revisión de ejemplos Jest, integración con base de datos de prueba y Playwright; se corrigieron precisión numérica, fixtures y aserción determinista del total.
- Revisión de la taxonomía de dobles de prueba según Meszaros y Fowler; se completó el tipo de resultado del adaptador de pagos y se aclaró el carácter pseudocódigo de la integración externa.
- Revisión de testability, cobertura y límites de métricas; se matizó la densidad de defectos y se evitó tratar cobertura como prueba de corrección.
- Revisión de rendimiento y seguridad; se añadieron límites para pruebas de estrés en producción y se aclaró que variables de entorno no sustituyen un gestor de secretos.
- Revisión de code review y CI; se eliminaron reglas universales y se aclaró que las pruebas de integración deben comprobar componentes reales dentro del límite elegido.
- Corrección de la ficha y los wikilinks del artículo de Curtis et al. (1979), cuyo nombre anterior indicaba erróneamente 1988.
- Revisión de los enlaces desde el MOC de Calidad y Testing y el mapa de cobertura.

**Fuentes contrastadas:** IEEE 1012-2024, ISO/IEC 25010:2023, ISO/IEC 25019:2023, ISTQB CTFL v4.0.1, documentación de Jest y Playwright, Meszaros, Fowler, Google Engineering Practices y documentación de GitHub Actions.

**Verificación automatizada:** workflow `Documentation and audit` #49006534563, resultado `success` sobre el commit `8cdc628260ddc4b5cf4f025b034ef80ce7d55cde`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las diez notas de conocimiento del bloque 6. No declara validados los bloques 7-11 ni sustituye la revisión global del repositorio.

## Bloque 7 — Seguridad, privacidad y confianza (cerrado el 2026-12-12)

- [x] **Modelado de amenazas** — 02-conocimiento/practicas/Modelado de amenazas.md
- [x] **Principios de seguridad** — 02-conocimiento/principios/Principios de seguridad.md
- [x] **Autenticación y autorización** — 02-conocimiento/tecnologias/Autenticación y autorización.md
- [x] **Gestión de secretos** — 02-conocimiento/configuracion/Gestión de secretos.md
- [x] **Validación de entradas** — 02-conocimiento/practicas/Validación de entradas.md
- [x] **Seguridad de dependencias y cadena de suministro** — 02-conocimiento/practicas/Seguridad de dependencias y cadena de suministro.md
- [x] **Privacidad y minimización de datos** — 02-conocimiento/conceptos/Privacidad y minimización de datos.md
- [x] **Registro seguro y respuesta a incidentes** — 02-conocimiento/procedimientos/Registro seguro y respuesta a incidentes.md

### Cierre editorial — Bloque 7

**Resultado:** validado; 8/8 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
- Se contrastó el modelado de amenazas con OWASP Threat Modeling y la metodología PASTA; se retiró una metodología sin referencia primaria suficiente y se mejoraron mitigaciones para manipulación de pedidos y exposición de datos de pago.
- Se revisaron principios de seguridad, fail-secure, mínimo privilegio, separación de funciones, economía de mecanismo y defensa en profundidad.
- Se actualizaron autenticación, autorización, OAuth 2.0 y OIDC; se incorporó OpenID Connect Core 1.0, se aclaró el papel de la biometría como activación local de un autenticador y se ajustaron los requisitos de contraseña a NIST SP 800-63B-4.
- Se revisó la integración de HashiCorp Vault con GitHub OIDC; se corrigieron permisos mínimos, ruta KV v2 y exportación de secretos al entorno.
- Se actualizó la validación de entradas a Pydantic v2 y RFC 8259; se añadieron límites para JSON Schema format, SSRF, XXE y codificación contextual de salida.
- Se corrigió el workflow de auditoría de dependencias: SHA completos, permisos mínimos, dependency review, npm ci y npm audit; se añadieron SPDX/ISO 5962 y se distinguió SBOM de procedencia SLSA.
- Se actualizaron referencias de privacidad: NIST Privacy Framework 1.1 (publicado en diciembre de 2026) e ISO/IEC 27701:2025; se corrigieron alcance CCPA/CPRA, denominación LGPD, seudonimización, retención y supresión.
- Se actualizó la respuesta a incidentes con NIST SP 800-61 Rev. 3, conservando el ciclo de cuatro fases de Rev. 2 como referencia histórica; se corrigieron umbrales, contención, recuperación, herramientas SIEM/SOAR y rotación de credenciales.
- Se añadieron fichas de fuentes para OIDC, almacenamiento de contraseñas, RFC 8259, modelado de amenazas, PASTA, SPDX, ISO/IEC 5962:2026, GitHub Actions y HashiCorp Vault Action.

**Verificación automatizada:** workflow `Documentation and audit` #49007704868, resultado `success` sobre el commit `50e56c069a4935a40872c181f2c01a545fdac713`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las ocho notas de conocimiento del bloque 7. No declara validados los bloques 8-11 ni sustituye la revisión global del repositorio.

## Bloque 8 — Entrega, operación y evolución (cerrado el 2026-12-12)

- [x] **Control de versiones y colaboración** — 02-conocimiento/practicas/Control de versiones y colaboración.md
- [x] **Estrategias de branching y revisión** — 02-conocimiento/practicas/Estrategias de branching y revisión.md
- [x] **Build, integración y despliegue continuos** — 02-conocimiento/procedimientos/Build, integración y despliegue continuos.md
- [x] **Entornos y configuración** — 02-conocimiento/configuracion/Entornos y configuración.md
- [x] **Contenedores e infraestructura como código** — 02-conocimiento/tecnologias/Contenedores e infraestructura como código.md
- [x] **Observabilidad logs, métricas y trazas** — 02-conocimiento/practicas/Observabilidad logs, métricas y trazas.md
- [x] **Fiabilidad, disponibilidad y recuperación** — 02-conocimiento/arquitecturas/Fiabilidad, disponibilidad y recuperación.md
- [x] **Gestión de cambios y releases** — 02-conocimiento/procedimientos/Gestión de cambios y releases.md
- [x] **Incidentes y aprendizaje operativo** — 02-conocimiento/practicas/Incidentes y aprendizaje operativo.md

### Cierre editorial — Bloque 8

**Resultado:** validado; 9/9 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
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

**Fuentes contrastadas:** Git documentation (hash transition), GitHub Flow, DORA, OpenTelemetry, Prometheus, Docker, Kubernetes, Terraform, Argo CD, Google SRE, AWS Well-Architected, Chaos Engineering Principles, Semantic Versioning, NIST SP 800-61 Rev. 3 e ISO/IEC 27035.

**Verificación automatizada:** workflow `Documentation and audit` #49008561352, resultado `success` sobre el commit `733968f19b7524931ce5cafdc299399b3f62d3e8`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las nueve notas de conocimiento del bloque 8. No declara validados los bloques 9-11 ni sustituye la revisión global del repositorio.

## Bloque 9 — Procesos, equipo y gestión (cerrado el 2026-12-12)

- [x] **Ciclo de desarrollo y modelos de proceso** — 02-conocimiento/metodologias/Ciclo de desarrollo y modelos de proceso.md
- [x] **Ágil Scrum Kanban y cuándo aplican** — 02-conocimiento/metodologias/Ágil Scrum Kanban y cuándo aplican.md
- [x] **Estimación planificación y priorización** — 02-conocimiento/practicas/Estimación planificación y priorización.md
- [x] **Trabajo en equipo y colaboración** — 02-conocimiento/practicas/Trabajo en equipo y colaboración.md
- [x] **Gestión de riesgos** — 02-conocimiento/practicas/Gestión de riesgos.md
- [x] **Documentación técnica** — 02-conocimiento/practicas/Documentación técnica.md
- [x] **Revisiones y retrospectivas** — 02-conocimiento/procedimientos/Revisiones y retrospectivas.md
- [x] **Métricas de flujo y resultados** — 02-conocimiento/practicas/Métricas de flujo y resultados.md

### Cierre editorial — Bloque 9

**Resultado:** validado; 8/8 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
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

**Fuentes contrastadas:** ISO/IEC/IEEE 12207:2026, CMMI v3.0, PMBOK Guide 8.ª edición, ISO 31000:2018, Scrum Guide 2020, Kanban Guide 2025, SAFe, LeSS, Tuckman, Team Topologies 2.ª edición, Edmondson, Lencioni, DORA, SWEBOK v4, ISO/IEC/IEEE 29148:2018 e ISO/IEC 25010:2023.

**Verificación automatizada:** workflow `Documentation and audit` #49009879776, resultado `success` sobre el commit `13568346c1f052d8eb08caa2c741f867492e460b`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las ocho notas de conocimiento del bloque 9. No declara validados los bloques 10-11 ni sustituye la revisión global del repositorio.

## Bloque 10 — Tecnologías y herramientas (cerrado el 2026-12-12)

- [x] **Lenguajes y paradigmas** — 02-conocimiento/tecnologias/Lenguajes y paradigmas.md
- [x] **Frameworks y bibliotecas** — 02-conocimiento/tecnologias/Frameworks y bibliotecas.md
- [x] **Herramientas de desarrollo** — 02-conocimiento/herramientas/Herramientas de desarrollo.md
- [x] **Plataformas cloud** — 02-conocimiento/tecnologias/Plataformas cloud.md
- [x] **Sistemas de build y CI-CD** — 02-conocimiento/herramientas/Sistemas de build y CI-CD.md
- [x] **Herramientas de testing, observabilidad y seguridad** — 02-conocimiento/herramientas/Herramientas de testing, observabilidad y seguridad.md

### Cierre editorial — Bloque 10

**Resultado:** validado; 6/6 notas revisadas y actualizadas a `estado: validated`, con `revisado: 2026-12-12`.

**Revisión realizada:**
- Se aclaró la distinción entre lenguajes dinámicos y TypeScript, que añade tipado estático gradual a JavaScript.
- Se revisaron las definiciones de framework, biblioteca e inversión de control, así como los ejemplos de ecosistemas JavaScript/TypeScript, Java, Python y .NET.
- Se corrigió la redacción de la nota de herramientas de desarrollo y se matizó que la configuración compartida debe versionarse como código cuando sea viable.
- Se actualizó el modelo cloud: prestación por red, modelos de consumo y capacidad reservada, costes fijos residuales y responsabilidades del consumidor en SaaS.
- Se endureció el ejemplo CI/CD: acciones fijadas a SHA completos, permisos mínimos por job, escritura de paquetes solo en build y autenticación OIDC de Azure con contexto AKS explícito. Se alineó la imagen publicada con la desplegada.
- Se mejoró el ejemplo de seguridad en CI: permisos de CodeQL, ejecución de Snyk CLI fijada en dependencias, distinción entre SAST y linting, y sustitución de tfsec por Trivy config/Checkov.
- Se matizaron cumplimiento normativo, calidad de pruebas y pirámide de testing como heurística, no como regla universal.

**Verificación automatizada:** workflow `Documentation and audit` #49010291530, resultado `success` sobre el commit `5f90b88406689c10706428ee4daef104e01423f7`. Pasaron YAML, referencias de fuentes, consistencia del repositorio y auditoría estructural. Se repetirá CI sobre el commit final actualizado antes de continuar con el siguiente bloque.

**Alcance de la aprobación:** cubre las seis notas de conocimiento del bloque 10. No declara validado el bloque 11 ni sustituye la revisión global del repositorio.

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
