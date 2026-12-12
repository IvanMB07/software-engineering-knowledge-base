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
| **5** | Datos y persistencia | 🔄 En revisión | 8/8 | Primera lectura editorial 8/8; contraste afirmación-fuente y aprobación independiente pendientes. |
| **6** | Verificación, pruebas y calidad | 🔄 En revisión | 10/10 | Primera lectura editorial 10/10; contrastar fuentes, ejemplos y diagramas; reconciliar manifiestos históricos. |
| **7** | Seguridad, privacidad y confianza | 🔄 En revisión | 8/8 | Primera lectura editorial 8/8; contrastar afirmaciones de seguridad, privacidad y estándares con fuentes primarias. |
| **8** | Entrega, operación y evolución | 🔄 En revisión | 9/9 | Primera lectura editorial 9/9; pendiente contraste de fuentes, ejemplos operativos y criterios de recuperación. |
| **9** | Procesos, equipo y gestión | 🔄 En revisión | 8/8 | Primera lectura editorial 8/8; pendiente validar modelos, métricas y prácticas de gestión con sus fuentes. |
| **10** | Tecnologías y herramientas | 🔄 En revisión | 6/6 | Primera lectura editorial 6/6; pendiente revisar versiones, compatibilidad y vigencia de herramientas. |
| **11** | IA aplicada a la Ingeniería del Software (transversal) | 🔄 En revisión | 9/9 | Primera lectura editorial 9/9; pendiente validar afirmaciones sobre IA, privacidad, seguridad y herramientas. |

**Estado de cobertura:** los bloques 5-11 tienen sus notas registradas (58/58 subtemas). Esta cifra representa presencia documental, no aprobación editorial ni validación semántica. Las notas permanecen en `draft` mientras no exista evidencia de revisión suficiente.

**Fuente de verdad del progreso:** el [Mapa de cobertura de Ingeniería del Software](../01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) y los MOCs asociados. Este plan resume su estado; no debe mantener cifras independientes.

## Siguiente paso

1. Completar el contraste afirmación-fuente de las 58 notas, priorizando normas, requisitos legales, cifras, métricas y afirmaciones de seguridad.
2. Verificar los ejemplos de código, configuraciones, diagramas y enlaces restantes; registrar evidencia y decisión editorial por nota.
3. Si aparecen correcciones adicionales, aplicarlas en una rama de seguimiento basada en `main`, repetir CI y actualizar el informe de auditoría.
4. Mantener pendientes las revisiones editoriales de los bloques 3 y 4; no cambiar estados `draft` sin evidencia.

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
| 2026-12-12 | Se completó una primera lectura editorial de las 58 notas y se corrigieron afirmaciones, ejemplos, referencias y metadatos en los siete bloques. La revisión afirmación-fuente y la aprobación editorial independiente siguen pendientes; las notas permanecen en `draft`. |
| 2026-12-12 | Se integró la primera pasada mediante PR #16 en `main` (squash `737c684`). CI #888 pasó antes de la fusión y CI #890 pasó sobre `main` después de la integración. La revisión afirmación-fuente continúa abierta. |

---

> **Nota de mantenimiento:** al integrar una nota, actualizar primero el MOC y el mapa de cobertura y después reflejar el recuento en este plan. Evitar mantener prompts de sesiones ya ejecutadas dentro de este documento.
