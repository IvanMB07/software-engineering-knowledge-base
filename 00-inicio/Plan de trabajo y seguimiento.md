---
tipo: map
ambitos: [gestion]
estado: draft
fuentes: []
---

# Plan de trabajo y seguimiento — Biblioteca de Ingeniería de Software

> Registro vivo del estado de los bloques, próximos pasos y decisiones de planificación. Actualizar este documento y el mapa de cobertura al integrar nuevas notas.

## Estado de los bloques

| Bloque | Tema | Estado | Notas | Observaciones |
|---|---|---:|---:|---|
| **1** | Fundamentos de Ingeniería del Software | ✅ Completo | 8/8 | MOC y mapa de cobertura completados. |
| **2** | Problemas, requisitos y producto | ✅ Completo | 9/9 | MOC y mapa de cobertura completados. |
| **3** | Diseño y construcción de software | 🔄 En progreso | 10/10 | Todas las notas están integradas; la auditoría estructural automatizada pasa en CI. La validación editorial del contenido sigue pendiente; las notas conservan estado `draft`. |
| **4** | Arquitectura de software | 🔄 En progreso | 10/10 | Los diez subtemas tienen nota y enlace en el MOC y el mapa. Las notas nuevas permanecen en `draft` hasta completar revisión editorial independiente. |
| **5** | Datos y persistencia | ✅ Validado | 8/8 | Revisión editorial y técnica cerrada el 2026-12-12; 8 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **6** | Verificación, pruebas y calidad | ✅ Validado | 10/10 | Revisión técnica y editorial cerrada el 2026-12-12; 10 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **7** | Seguridad, privacidad y confianza | ✅ Validado | 8/8 | Revisión técnica y editorial cerrada el 2026-12-12; 8 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **8** | Entrega, operación y evolución | ✅ Validado | 9/9 | Revisión técnica y editorial cerrada el 2026-12-12; 9 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **9** | Procesos, equipo y gestión | ✅ Validado | 8/8 | Revisión técnica y editorial cerrada el 2026-12-12; 8 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **10** | Tecnologías y herramientas | ✅ Validado | 6/6 | Revisión técnica y editorial cerrada el 2026-12-12; 6 notas con `estado: validated` y fecha `revisado`. CI estructural y referencias superadas. |
| **11** | IA aplicada a la Ingeniería del Software (transversal) | 🔄 En revisión | 9/9 | Primera lectura editorial 9/9; pendiente validar afirmaciones sobre IA, privacidad, seguridad y herramientas. |

**Estado de cobertura:** los bloques 5-11 tienen sus notas registradas (58/58 subtemas). Los bloques 5-10 están validados editorialmente (49/49); el bloque 11 (9 notas) sigue en revisión y permanece en `draft`.

**Fuente de verdad del progreso:** el [Mapa de cobertura de Ingeniería del Software](../01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) y los MOCs asociados. Este plan resume su estado; no debe mantener cifras independientes.

## Siguiente paso

1. Completar el contraste afirmación-fuente de las 9 notas pendientes del bloque 11, priorizando afirmaciones sobre IA, versiones de modelos, seguridad, privacidad y límites de herramientas.
2. Verificar los ejemplos de código, configuraciones, diagramas y enlaces de esas 9 notas; registrar evidencia y decisión editorial por nota.
3. Ejecutar la auditoría final y repetir las comprobaciones automatizadas sobre el commit definitivo.
4. Reconciliar la rama de auditoría con `main` y preparar un PR cuando no queden incidencias bloqueantes.
5. Mantener pendientes las revisiones editoriales de los bloques 3 y 4; no cambiar estados `draft` sin evidencia.

## Criterios de actualización

- Marcar un subtema como completado únicamente cuando exista su nota y esté enlazada desde el MOC y el mapa de cobertura.
- Mantener coherentes el tipo de nota, el título del wikilink y la ubicación del archivo.
- No declarar un bloque completo mientras existan subtemas pendientes o incidencias de integridad relevantes.
- Registrar en el historial los hitos realmente integrados; no usar entradas vacías como tareas futuras.

## Historial

| Fecha | Acción |
|---|---|
| 2026-12-09 | Se registró la finalización de los Bloques 1 y 2 y el inicio del desarrollo de los bloques siguientes. |
| 2026-12-09 | Se integraron seis notas del Bloque 3 y una nota del Bloque 4; el mapa de cobertura refleja esos avances. |
| 2026-12-11 | Se completó la integración de los diez subtemas del Bloque 3. La cobertura 10/10 indica presencia e integración, no validación editorial: las notas siguen en `draft`. |
| 2026-12-11 | Se documentaron los diez subtemas del Bloque 4, se actualizaron sus fuentes y relaciones entre bloques. La cobertura 10/10 indica presencia e integración; la revisión editorial independiente sigue pendiente y las notas nuevas permanecen en `draft`. |
| 2026-12-12 | Se registró la presencia de los 58 subtemas de los bloques 5-11 y se automatizó la validación de referencias. CI #881 validó 95 notas de conocimiento y 494 wikilinks, además de YAML, consistencia y auditoría estructural. |
| 2026-12-12 | Se completó la primera lectura editorial de las 58 notas. Se cerró la revisión técnica y editorial del bloque 5 (8/8 notas validadas); los bloques 6-11 (50 notas) siguen pendientes de contraste y aprobación. |
| 2026-12-12 | CI #49005897075 pasó sobre el commit `19891560e0c2f5b5e26750c332b1fd48e40a5778`: 288 frontmatter YAML, 95 notas de conocimiento, 498 referencias de fuentes, consistencia del repositorio y auditoría estructural (303 notas y 37 diagramas Mermaid). |
| 2026-12-12 | Se cerró la revisión editorial del bloque 6 (10/10 notas validadas). Los bloques 5 y 6 suman 18 notas validadas; quedan 40 notas en revisión (bloques 7-11). |
| 2026-12-12 | Se cerró la revisión editorial del bloque 7 (8/8 notas validadas). Los bloques 5-7 suman 26 notas validadas; quedan 32 notas en revisión (bloques 8-11). |
| 2026-12-12 | Se cerró la revisión editorial del bloque 8 (9/9 notas validadas). Los bloques 5-8 suman 35 notas validadas; quedan 23 notas en revisión (bloques 9-11). |
| 2026-12-12 | Se cerró la revisión editorial del bloque 9 (8/8 notas validadas). Los bloques 5-9 suman 43 notas validadas; quedan 15 notas en revisión (bloques 10-11). |
| 2026-12-12 | Se cerró la revisión editorial del bloque 10 (6/6 notas validadas). Los bloques 5-10 suman 49 notas validadas; quedan 9 notas en revisión (bloque 11). |
| 2026-12-12 | CI #49010291530 pasó sobre el commit `5f90b88406689c10706428ee4daef104e01423f7`: 302 frontmatter YAML, 95 notas de conocimiento, 517 referencias de fuentes, consistencia del repositorio y auditoría estructural (317 notas y 37 diagramas Mermaid). |
| 2026-12-12 | Se actualizó el informe y la lista de verificación con el cierre del bloque 10; se repetirá CI sobre el commit de cierre antes de iniciar la integración. |
| 2026-12-12 | CI #49009559194 pasó sobre el commit `37263970ee26b718e35d98005a4bb4284aef6af0`: 302 frontmatter YAML, 95 notas de conocimiento, 517 referencias de fuentes, consistencia del repositorio y auditoría estructural (317 notas y 37 diagramas Mermaid). |
| 2026-12-12 | CI #49009879776 pasó sobre el commit `13568346c1f052d8eb08caa2c741f867492e460b`: 302 frontmatter YAML, 95 notas de conocimiento, 517 referencias de fuentes, consistencia del repositorio y auditoría estructural (317 notas y 37 diagramas Mermaid). |
| 2026-12-12 | CI #49008561352 pasó sobre el commit `733968f19b7524931ce5cafdc299399b3f62d3e8`: 298 frontmatter YAML, 95 notas de conocimiento, 508 referencias de fuentes, consistencia del repositorio y auditoría estructural (313 notas y 37 diagramas Mermaid). |
| 2026-12-12 | CI #49007704868 pasó sobre el commit `50e56c069a4935a40872c181f2c01a545fdac713`: 297 frontmatter YAML, 95 notas de conocimiento, 507 referencias de fuentes, consistencia del repositorio y auditoría estructural (312 notas y 37 diagramas Mermaid). |

---

> **Nota de mantenimiento:** al integrar una nota, actualizar primero el MOC y el mapa de cobertura y después reflejar el recuento en este plan. Evitar mantener prompts de sesiones ya ejecutadas dentro de este documento.
