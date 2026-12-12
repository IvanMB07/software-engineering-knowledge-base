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
| **5** | Datos y persistencia | 🔄 En revisión | 8/8 | Notas presentes; referencias a fuentes validadas por CI; falta revisión semántica y editorial independiente. |
| **6** | Verificación, pruebas y calidad | 🔄 En revisión | 10/10 | Notas presentes; referencias a fuentes validadas por CI; manifiesto histórico incompleto y revisión semántica/editorial pendiente. |
| **7** | Seguridad, privacidad y confianza | 🔄 En revisión | 8/8 | Notas y referencias estructurales validadas; revisión semántica/editorial pendiente y evidencias históricas no retenidas. |
| **8** | Entrega, operación y evolución | 🔄 En revisión | 9/9 | Integración documentada; pendiente auditoría semántica y editorial global. |
| **9** | Procesos, equipo y gestión | 🔄 En revisión | 8/8 | Integración documentada; pendiente auditoría semántica y editorial global. |
| **10** | Tecnologías y herramientas | 🔄 En revisión | 6/6 | Integración documentada; pendiente auditoría semántica y editorial global. |
| **11** | IA aplicada a la Ingeniería del Software (transversal) | 🔄 En revisión | 9/9 | Integración documentada; pendiente auditoría semántica y editorial global. |

**Estado de cobertura:** los bloques 5-11 tienen sus notas registradas (58/58 subtemas). Esta cifra representa presencia documental, no aprobación editorial ni validación semántica. Las notas permanecen en `draft` mientras no exista evidencia de revisión suficiente.

**Fuente de verdad del progreso:** el [Mapa de cobertura de Ingeniería del Software](../01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) y los MOCs asociados. Este plan resume su estado; no debe mantener cifras independientes.

## Siguiente paso

1. Completar la revisión semántica y técnica de las 58 notas de los bloques 5-11; la validación estructural y la resolución de referencias bibliográficas ya están automatizadas en CI.
2. Completar la revisión técnica y editorial independiente de los bloques 5-11 y registrar evidencias por nota.
3. Ejecutar la auditoría final y repetir las comprobaciones automatizadas sobre el commit definitivo.
4. Mantener las notas nuevas en `draft` hasta que exista una revisión editorial independiente y evidencia conservada.
5. Completar la revisión editorial pendiente de los bloques 3 y 4; no cambiar estados `draft` sin evidencia.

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
| 2026-12-12 | Se registró la presencia de los 58 subtemas de los bloques 5-11. Se incorporó una prueba de referencias bibliográficas para las 95 notas de conocimiento; la CI valida 448 referencias, consistencia y estructura. La revisión semántica y editorial continúa pendiente. |
| 2026-12-12 | Se corrigieron afirmaciones técnicas demasiado absolutas en datos, pruebas, seguridad, operaciones, procesos y uso de IA; se ampliaron las fichas de fuentes y se reconciliaron los informes históricos cuya evidencia de ejecución no está retenida. |
| 2026-12-12 | Se integró el PR #15 en `main` mediante squash (`5e251bf`). Se eliminaron tres archivos Markdown vacíos duplicados de la raíz y la CI #695 pasó sobre el estado final de `main`. La revisión editorial independiente sigue pendiente. |

---

> **Nota de mantenimiento:** al integrar una nota, actualizar primero el MOC y el mapa de cobertura y después reflejar el recuento en este plan. Evitar mantener prompts de sesiones ya ejecutadas dentro de este documento.
