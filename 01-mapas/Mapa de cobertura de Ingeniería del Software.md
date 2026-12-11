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

| Subtema                                       | Tipo sugerido | Estado | Nota                                            |                                                 |
| --------------------------------------------- | ------------- | ------ | ----------------------------------------------- | ----------------------------------------------- |
| Modelado y diseño de software                 | concept       | ✅      | [[modelado-y-diseno-de-software                 | Modelado y diseño de software]]                 |
| Diseño orientado a objetos y otros paradigmas | concept       | ✅      | [[diseno-orientado-a-objetos-y-otros-paradigmas | Diseño orientado a objetos y otros paradigmas]] |
| API y contratos                               | concept       | ✅      | [[api-y-contratos                               | API y contratos]]                               |
| Manejo de errores                             | practice      | ✅      | [[manejo-de-errores                             | Manejo de errores]]                             |
| Estado y concurrencia                         | concept       | ✅      | [[estado-y-concurrencia                         | Estado y concurrencia]]                         |
| Inmutabilidad                                 | principle     | ✅      | [[Inmutabilidad]]                               |                                                 |
| Patrones de diseño                            | pattern       | ✅      | [[patrones-de-diseno                            | Patrones de diseño]]                            |
| Principios de diseño                          | principle     | ✅      | [[principios-de-diseno                          | Principios de diseño]]                          |
| Legibilidad y mantenibilidad del código       | practice      | ✅      | [[legibilidad-y-mantenibilidad-del-codigo       | Legibilidad y mantenibilidad del código]]       |
| Refactorización                               | practice      | ✅      | [[refactorizacion                               | Refactorización]]                               |

**MOC relacionado:** [[01-mapas/MOC - Diseño y Construcción]]

---

## 4. Arquitectura de software

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Qué es arquitectura y qué decisiones incluye | concept | ✅ | [[que-es-arquitectura-y-que-decisiones-incluye|Qué es arquitectura y qué decisiones incluye]] |
| Atributos de calidad y trade-offs | concept | ✅ | [[atributos-de-calidad-y-trade-offs|Atributos de calidad y trade-offs]] |
| Límites, módulos y dependencias | concept | ✅ | [[limites-modulos-dependencias|Límites, módulos y dependencias]] |
| Arquitecturas en capas, hexagonal y limpia | architecture | ✅ | [[arquitecturas-en-capas-hexagonal-y-limpia|Arquitecturas en capas, hexagonal y limpia]] |
| Monolitos y sistemas distribuidos | architecture | ✅ | [[monolitos-y-sistemas-distribuidos|Monolitos y sistemas distribuidos]] |
| Microservicios | architecture | ✅ | [[Microservicios]] |
| Comunicación síncrona y asíncrona | pattern | ✅ | [[comunicacion-sincrona-y-asincrona|Comunicación síncrona y asíncrona]] |
| Eventos y mensajería | pattern | ✅ | [[eventos-y-mensajeria|Eventos y mensajería]] |
| Resiliencia y tolerancia a fallos | architecture | ✅ | [[resiliencia-y-tolerancia-a-fallos|Resiliencia y tolerancia a fallos]] |
| Decisiones arquitectónicas y ADR | concept | ✅ | [[decisiones-arquitectonicas-y-adr|Decisiones arquitectónicas y ADR]] |

**MOC relacionado:** [[01-mapas/MOC - Arquitectura]]

**Estado del bloque:** los diez subtemas tienen nota enlazada. La cobertura indica presencia e integración, no aprobación editorial; las notas nuevas permanecen en estado `draft` hasta su revisión.

---

## 5. Datos y persistencia

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Modelado de datos | concept | ⬜ | |
| Bases de datos relacionales y no relacionales | technology | ⬜ | |
| Transacciones y consistencia | concept | ⬜ | |
| Índices y consultas | practice | ⬜ | |
| Migraciones de esquema | procedure | ⬜ | |
| Caché | pattern | ⬜ | |
| Replicación y particionamiento | architecture | ⬜ | |
| Integridad, retención y ciclo de vida de datos | practice | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Datos y Persistencia]]

---

## 6. Verificación, pruebas y calidad

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Verificación y validación | concept | ⬜ | |
| Calidad del software | concept | ⬜ | |
| Niveles y tipos de pruebas | concept | ⬜ | |
| Pruebas unitarias, integración y extremo a extremo | practice | ⬜ | |
| Dobles de prueba | pattern | ⬜ | |
| Diseño para la comprobabilidad | principle | ⬜ | |
| Cobertura y límites de las métricas | practice | ⬜ | |
| Pruebas de rendimiento y seguridad | practice | ⬜ | |
| Revisión de código | practice | ⬜ | |
| Integración continua y calidad automatizada | procedure | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Calidad y Testing]]

---

## 7. Seguridad, privacidad y confianza

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Modelado de amenazas | practice | ⬜ | |
| Principios de seguridad | principle | ⬜ | |
| Autenticación y autorización | technology | ⬜ | |
| Gestión de secretos | configuration | ⬜ | |
| Validación de entradas | practice | ⬜ | |
| Seguridad de dependencias y cadena de suministro | practice | ⬜ | |
| Privacidad y minimización de datos | concept | ⬜ | |
| Registro seguro y respuesta a incidentes | procedure | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Seguridad]]

---

## 8. Entrega, operación y evolución

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Control de versiones y colaboración | practice | ⬜ | |
| Estrategias de branching y revisión | practice | ⬜ | |
| Build, integración y despliegue continuos | procedure | ⬜ | |
| Entornos y configuración | configuration | ⬜ | |
| Contenedores e infraestructura como código | technology | ⬜ | |
| Observabilidad: logs, métricas y trazas | practice | ⬜ | |
| Fiabilidad, disponibilidad y recuperación | architecture | ⬜ | |
| Gestión de cambios y releases | procedure | ⬜ | |
| Incidentes y aprendizaje operativo | practice | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Operaciones y DevOps]]

---

## 9. Procesos, equipo y gestión

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Ciclo de desarrollo y modelos de proceso | methodology | ⬜ | |
| Ágil, Scrum, Kanban y cuándo aplican | methodology | ⬜ | |
| Estimación, planificación y priorización | practice | ⬜ | |
| Trabajo en equipo y colaboración | practice | ⬜ | |
| Gestión de riesgos | practice | ⬜ | |
| Documentación técnica | practice | ⬜ | |
| Revisiones y retrospectivas | procedure | ⬜ | |
| Métricas de flujo y resultados | practice | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Gestión y Procesos]]

---

## 10. Tecnologías y herramientas

| Subtema | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Lenguajes y paradigmas | technology | ⬜ | |
| Frameworks y bibliotecas | technology | ⬜ | |
| Herramientas de desarrollo | tool | ⬜ | |
| Plataformas cloud | technology | ⬜ | |
| Sistemas de build y CI/CD | tool | ⬜ | |
| Herramientas de testing, observabilidad y seguridad | tool | ⬜ | |

**MOC relacionado:** [[01-mapas/MOC - Herramientas y Tecnologías]]

---

## 11. IA aplicada a la Ingeniería del Software

| Ámbito de aplicación | Tipo sugerido | Estado | Nota |
|---------|---------------|--------|------|
| Descubrimiento y análisis de requisitos | practice | ⬜ | |
| Diseño, modelado y arquitectura asistidos por IA | practice | ⬜ | |
| Desarrollo, comprensión y refactorización de código | practice | ⬜ | |
| Testing, verificación y aseguramiento de calidad | practice | ⬜ | |
| Seguridad y análisis de vulnerabilidades | practice | ⬜ | |
| Datos, documentación y gestión del conocimiento técnico | practice | ⬜ | |
| DevOps, observabilidad y operaciones | practice | ⬜ | |
| Gestión de proyectos, planificación y colaboración | practice | ⬜ | |
| Mantenimiento, modernización y evolución del software | practice | ⬜ | |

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