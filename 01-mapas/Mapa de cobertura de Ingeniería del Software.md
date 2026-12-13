---
tipo: map
ambitos: [fundamentos, arquitectura]
estado: draft
---

# Mapa de cobertura de Ingeniería del Software

Referencia cruzada de áreas, subtemas y tipos de nota esperados. Basado en SWEBOK v4.0, IEEE 610.12 y práctica de ingeniería.

## Índice de bloques

1. [[#1. Fundamentos de Ingeniería del Software]] — Fundamentos de Ingeniería del Software
2. [[#2. Problemas, requisitos y producto]] — Problemas, requisitos y producto
3. [[#3. Diseño y construcción de software]] — Diseño y construcción de software
4. [[#4. Arquitectura de software]] — Arquitectura de software
5. [[#5. Datos y persistencia]] — Datos y persistencia
6. [[#6. Verificación, pruebas y calidad]] — Verificación, pruebas y calidad
7. [[#7. Seguridad, privacidad y confianza]] — Seguridad, privacidad y confianza
8. [[#8. Entrega, operación y evolución]] — Entrega, operación y evolución
9. [[#9. Procesos, equipo y gestión]] — Procesos, equipo y gestión
10. [[#10. Tecnologías y herramientas]] — Tecnologías y herramientas
11. [[#11. IA aplicada a la Ingeniería del Software]] — IA aplicada a la Ingeniería del Software (área transversal)

---

## 1. Fundamentos de Ingeniería del Software

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Software e Ingeniería del Software | concept | ✅ | [[Software e Ingeniería del Software]] |
| Ciclo de vida y proceso de desarrollo | concept | ✅ | [[Ciclo de vida y proceso de desarrollo]] |
| Sistemas, componentes e interfaces | concept | ✅ | [[Sistemas, componentes e interfaces]] |
| Abstracción, modularidad y separación de responsabilidades | principle | ✅ | [[Abstracción, modularidad y separación de responsabilidades]] |
| Cohesión y acoplamiento | concept | ✅ | [[Cohesión y acoplamiento]] |
| Complejidad y gestión de la complejidad | principle | ✅ | [[Complejidad y gestión de la complejidad]] |
| Deuda técnica | concept | ✅ | [[Deuda técnica]] |
| Evolución y mantenimiento del software | concept | ✅ | [[Evolución y mantenimiento del software]] |

**MOC relacionado:** [[01-mapas/MOC - Fundamentos]]

---

## 2. Problemas, requisitos y producto

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Problema, necesidad y oportunidad | concept | ✅ | [[Problema, necesidad y oportunidad]] |
| Stakeholders y usuarios | concept | ✅ | [[Stakeholders y usuarios]] |
| Requisitos funcionales y no funcionales | concept | ✅ | [[Requisitos funcionales y no funcionales]] |
| Atributos de calidad y restricciones | concept | ✅ | [[Atributos de calidad y restricciones]] |
| Descubrimiento, análisis y especificación de requisitos | practice | ✅ | [[Descubrimiento, análisis y especificación de requisitos]] |
| Priorización y trazabilidad | practice | ✅ | [[Priorización y trazabilidad]] |
| Historias de usuario y casos de uso | practice | ✅ | [[Historias de usuario y casos de uso]] |
| Validación de requisitos | procedure | ✅ | [[Validación de requisitos]] |
| Producto, alcance y valor | concept | ✅ | [[Producto, alcance y valor]] |

**MOC relacionado:** [[01-mapas/MOC - Requisitos]]

---

## 3. Diseño y construcción de software

| Subtema                                       | Tipo sugerido | Estado | Nota                                              |
| --------------------------------------------- | ------------- | ------ | ------------------------------------------------- |
| Modelado y diseño de software                 | concept       | ✅      | [[Modelado y diseño de software]]                 |
| Diseño orientado a objetos y otros paradigmas | concept       | ✅      | [[Diseño orientado a objetos y otros paradigmas]] |
| API y contratos                               | concept       | ✅      | [[API y contratos]]                               |
| Manejo de errores                             | practice      | ✅      | [[Manejo de errores]]                             |
| Estado y concurrencia                         | concept       | ✅      | [[Estado y concurrencia]]                         |
| Inmutabilidad                                 | principle     | ✅      | [[Inmutabilidad]]                                 |
| Patrones de diseño                            | pattern       | ✅      | [[Patrones de diseño]]                            |
| Principios de diseño                          | principle     | ✅      | [[Principios de diseño]]                          |
| Legibilidad y mantenibilidad del código       | practice      | ✅      | [[Legibilidad y mantenibilidad del código]]       |
| Refactorización                               | practice      | ✅      | [[Refactorización]]                               |

**MOC relacionado:** [[01-mapas/MOC - Diseño y Construcción]]

---

## 4. Arquitectura de software

| Subtema                                      | Tipo sugerido | Estado | Nota                                             |
| -------------------------------------------- | ------------- | ------ | ------------------------------------------------ |
| Qué es arquitectura y qué decisiones incluye | concept       | ✅      | [[Qué es arquitectura y qué decisiones incluye]] |
| Atributos de calidad y trade-offs            | concept       | ✅      | [[Atributos de calidad y trade-offs]]            |
| Límites, módulos y dependencias              | concept       | ✅      | [[Límites, módulos y dependencias]]              |
| Arquitecturas en capas, hexagonal y limpia   | architecture  | ✅      | [[Arquitecturas en capas, hexagonal y limpia]]   |
| Monolitos y sistemas distribuidos            | architecture  | ✅      | [[Monolitos y sistemas distribuidos]]            |
| Microservicios                               | architecture  | ✅      | [[Microservicios]]                               |
| Comunicación síncrona y asíncrona            | pattern       | ✅      | [[Comunicación síncrona y asíncrona]]            |
| Eventos y mensajería                         | pattern       | ✅      | [[Eventos y mensajería]]                         |
| Resiliencia y tolerancia a fallos            | architecture  | ✅      | [[Resiliencia y tolerancia a fallos]]            |
| Decisiones arquitectónicas y ADR             | concept       | ✅      | [[Decisiones arquitectónicas y ADR]]             |

**MOC relacionado:** [[01-mapas/MOC - Arquitectura]]

---

## 5. Datos y persistencia

| Subtema                                        | Tipo sugerido | Estado | Nota                                               |
| ---------------------------------------------- | ------------- | ------ | -------------------------------------------------- |
| Modelado de datos                              | concept       | ✅      | [[Modelado de datos]]                              |
| Bases de datos relacionales y no relacionales  | technology    | ✅      | [[Bases de datos relacionales y no relacionales]]  |
| Transacciones y consistencia                   | concept       | ✅      | [[Transacciones y consistencia]]                   |
| Índices y consultas                            | practice      | ✅      | [[Índices y consultas]]                            |
| Migraciones de esquema                         | procedure     | ✅      | [[Migraciones de esquema]]                         |
| Caché                                          | pattern       | ✅      | [[Caché]]                                          |
| Replicación y particionamiento                 | architecture  | ✅      | [[Replicación y particionamiento]]                 |
| Integridad, retención y ciclo de vida de datos | practice      | ✅      | [[Integridad, retención y ciclo de vida de datos]] |

**MOC relacionado:** [[01-mapas/MOC - Datos y Persistencia]]

---

## 6. Verificación, pruebas y calidad

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Verificación y validación | concept | ✅ | [[Verificación y validación]] |
| Calidad del software | concept | ✅ | [[Calidad del software]] |
| Niveles y tipos de pruebas | concept | ✅ | [[Niveles y tipos de pruebas]] |
| Pruebas unitarias, integración y extremo a extremo | practice | ✅ | [[Pruebas unitarias, integración y extremo a extremo]] |
| Dobles de prueba | pattern | ✅ | [[Dobles de prueba]] |
| Diseño para la comprobabilidad | principle | ✅ | [[Diseño para la comprobabilidad]] |
| Cobertura y límites de las métricas | practice | ✅ | [[Cobertura y límites de las métricas]] |
| Pruebas de rendimiento y seguridad | practice | ✅ | [[Pruebas de rendimiento y seguridad]] |
| Revisión de código | practice | ✅ | [[Revisión de código]] |
| Integración continua y calidad automatizada | procedure | ✅ | [[Integración continua y calidad automatizada]] |

**MOC relacionado:** [[01-mapas/MOC - Calidad y Testing]]

---

## 7. Seguridad, privacidad y confianza

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Modelado de amenazas | practice | ✅ | [[Modelado de amenazas]] |
| Principios de seguridad | principle | ✅ | [[Principios de seguridad]] |
| Autenticación y autorización | technology | ✅ | [[Autenticación y autorización]] |
| Gestión de secretos | configuration | ✅ | [[Gestión de secretos]] |
| Validación de entradas | practice | ✅ | [[Validación de entradas]] |
| Seguridad de dependencias y cadena de suministro | practice | ✅ | [[Seguridad de dependencias y cadena de suministro]] |
| Privacidad y minimización de datos | concept | ✅ | [[Privacidad y minimización de datos]] |
| Registro seguro y respuesta a incidentes | procedure | ✅ | [[Registro seguro y respuesta a incidentes]] |

**MOC relacionado:** [[01-mapas/MOC - Seguridad]]

---

## 8. Entrega, operación y evolución

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Control de versiones y colaboración | practice | ✅ | [[Control de versiones y colaboración]] |
| Estrategias de branching y revisión | practice | ✅ | [[Estrategias de branching y revisión]] |
| Build, integración y despliegue continuos | procedure | ✅ | [[Build, integración y despliegue continuos]] |
| Entornos y configuración | configuration | ✅ | [[Entornos y configuración]] |
| Contenedores e infraestructura como código | technology | ✅ | [[Contenedores e infraestructura como código]] |
| Observabilidad: logs, métricas y trazas | practice | ✅ | [[Observabilidad logs, métricas y trazas]] |
| Fiabilidad, disponibilidad y recuperación | architecture | ✅ | [[Fiabilidad, disponibilidad y recuperación]] |
| Gestión de cambios y releases | procedure | ✅ | [[Gestión de cambios y releases]] |
| Incidentes y aprendizaje operativo | practice | ✅ | [[Incidentes y aprendizaje operativo]] |

**MOC relacionado:** [[01-mapas/MOC - Operaciones y DevOps]]

---

## 9. Procesos, equipo y gestión

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Ciclo de desarrollo y modelos de proceso | methodology | ✅ | [[Ciclo de desarrollo y modelos de proceso]] |
| Ágil, Scrum, Kanban y cuándo aplican | methodology | ✅ | [[Ágil Scrum Kanban y cuándo aplican|Ágil, Scrum, Kanban y cuándo aplican]] |
| Estimación, planificación y priorización | practice | ✅ | [[Estimación planificación y priorización|Estimación, planificación y priorización]] |
| Trabajo en equipo y colaboración | practice | ✅ | [[Trabajo en equipo y colaboración]] |
| Gestión de riesgos | practice | ✅ | [[Gestión de riesgos]] |
| Documentación técnica | practice | ✅ | [[Documentación técnica]] |
| Revisiones y retrospectivas | procedure | ✅ | [[Revisiones y retrospectivas]] |
| Métricas de flujo y resultados | practice | ✅ | [[Métricas de flujo y resultados]] |

**MOC relacionado:** [[01-mapas/MOC - Gestión y Procesos]]

---

## 10. Tecnologías y herramientas

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Lenguajes y paradigmas | technology | ✅ | [[Lenguajes y paradigmas]] |
| Frameworks y bibliotecas | technology | ✅ | [[Frameworks y bibliotecas]] |
| Herramientas de desarrollo | tool | ✅ | [[Herramientas de desarrollo]] |
| Plataformas cloud | technology | ✅ | [[Plataformas cloud]] |
| Sistemas de build y CI-CD | tool | ✅ | [[Sistemas de build y CI-CD]] |
| Herramientas de testing, observabilidad y seguridad | tool | ✅ | [[Herramientas de testing, observabilidad y seguridad]] |

**MOC relacionado:** [[01-mapas/MOC - Herramientas y Tecnologías]]

---

## 11. IA aplicada a la Ingeniería del Software

| Ámbito de aplicación | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Descubrimiento y análisis de requisitos | practice | ✅ | [[Descubrimiento y análisis de requisitos]] |
| Diseño, modelado y arquitectura asistidos por IA | practice | ✅ | [[Diseño, modelado y arquitectura asistidos por IA]] |
| Desarrollo, comprensión y refactorización de código | practice | ✅ | [[Desarrollo, comprensión y refactorización de código]] |
| Testing, verificación y aseguramiento de calidad | practice | ✅ | [[Testing, verificación y aseguramiento de calidad]] |
| Seguridad y análisis de vulnerabilidades | practice | ✅ | [[Seguridad y análisis de vulnerabilidades]] |
| Datos, documentación y gestión del conocimiento técnico | practice | ✅ | [[Datos, documentación y gestión del conocimiento técnico]] |
| DevOps, observabilidad y operaciones | practice | ✅ | [[DevOps, observabilidad y operaciones]] |
| Gestión de proyectos, planificación y colaboración | practice | ✅ | [[Gestión de proyectos, planificación y colaboración]] |
| Mantenimiento, modernización y evolución del software | practice | ✅ | [[Mantenimiento, modernización y evolución del software]] |

**MOC relacionado:** [[01-mapas/MOC - IA aplicada a la Ingeniería del Software]]

## Leyenda

- ✅ = Nota existente y enlazada
- ⬜ = Pendiente de crear
- ⚠️ = Existe pero requiere revisión/actualización

## MOCs principales

- [[01-mapas/MOC - Fundamentos]]
- [[01-mapas/MOC - Requisitos]]
- [[01-mapas/MOC - Diseño y Construcción]]
- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Datos y Persistencia]]
- [[01-mapas/MOC - Calidad y Testing]]
- [[01-mapas/MOC - Seguridad]]
- [[01-mapas/MOC - Operaciones y DevOps]]
- [[01-mapas/MOC - Gestión y Procesos]]
- [[01-mapas/MOC - Herramientas y Tecnologías]]
- [[01-mapas/MOC - IA aplicada a la Ingeniería del Software]]
