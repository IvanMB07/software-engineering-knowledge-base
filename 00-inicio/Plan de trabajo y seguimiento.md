---
tipo: map
ambitos: [gestion, planificacion]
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
| **5** | Datos y persistencia | ⬜ Pendiente | 0/8 | — |
| **6** | Verificación, pruebas y calidad | ⬜ Pendiente | 0/10 | — |
| **7** | Seguridad, privacidad y confianza | ⬜ Pendiente | 0/8 | — |
| **8** | Entrega, operación y evolución | ⬜ Pendiente | 0/9 | — |
| **9** | Procesos, equipo y gestión | ⬜ Pendiente | 0/8 | — |
| **10** | Tecnologías y herramientas | ⬜ Pendiente | 0/6 | — |

**Área transversal:** IA aplicada a la Ingeniería del Software. El MOC está creado y enlazado; todavía no hay notas de conocimiento registradas.

**Fuente de verdad del progreso:** el [Mapa de cobertura de Ingeniería del Software](../01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) y los MOCs asociados. Este plan resume su estado; no debe mantener cifras independientes.

## Siguiente paso

1. Completar la validación editorial y técnica de las diez notas del Bloque 3 antes de cambiar su estado documental.
2. Revisar la navegación y los enlaces en Obsidian.
3. Completar la revisión editorial independiente del Bloque 4 y corregir los hallazgos antes de cambiar estados documentales.
4. Iniciar el Bloque 5 (Datos y persistencia) cuando la revisión de los bloques anteriores esté cerrada.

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

---

> **Nota de mantenimiento:** al integrar una nota, actualizar primero el MOC y el mapa de cobertura y después reflejar el recuento en este plan. Evitar mantener prompts de sesiones ya ejecutadas dentro de este documento.
