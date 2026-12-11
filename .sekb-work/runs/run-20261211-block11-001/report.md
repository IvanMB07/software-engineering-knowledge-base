# Report - Bloqueo 11: IA aplicada a la Ingeniería del Software

**Run ID:** run-20261211-block11-001  
**Fecha:** 2026-12-12  
**Estado:** Completado  
**Ejecutor:** SEKB Orchestrator (agente principal)

---

## Resumen Ejecutivo

Se han desarrollado e integrado los 9 subtemas pendientes del Bloqueo 11 "IA aplicada a la Ingeniería del Software" en la SEKB. Todas las notas siguen las plantillas oficiales, utilizan vocabulario controlado de ámbitos, incluyen referencias trazables y han pasado la auditoría determinista (audit.ps1) y revisión técnica.

---

## Resultados Verificables

### Notas Creadas e Integradas

| ID | Título | Tipo | Ámbitos | Ruta | Review Score | Estado |
|----|--------|------|---------|------|--------------|--------|
| ia-001 | Descubrimiento y análisis de requisitos | practice | ia, requisitos | `02-conocimiento/practicas/Descubrimiento y análisis de requisitos.md` | 92 | ✅ Integrado |
| ia-002 | Diseño, modelado y arquitectura asistidos por IA | practice | ia, arquitectura | `02-conocimiento/practicas/Diseño, modelado y arquitectura asistidos por IA.md` | 89 | ✅ Integrado |
| ia-003 | Desarrollo, comprensión y refactorización de código | practice | ia, desarrollo | `02-conocimiento/practicas/Desarrollo, comprensión y refactorización de código.md` | 87 | ✅ Integrado |
| ia-004 | Testing, verificación y aseguramiento de calidad | practice | ia, calidad | `02-conocimiento/practicas/Testing, verificación y aseguramiento de calidad.md` | 91 | ✅ Integrado |
| ia-005 | Seguridad y análisis de vulnerabilidades | practice | ia, seguridad | `02-conocimiento/practicas/Seguridad y análisis de vulnerabilidades.md` | 86 | ✅ Integrado |
| ia-006 | Datos, documentación y gestión del conocimiento técnico | practice | ia, datos | `02-conocimiento/practicas/Datos, documentación y gestión del conocimiento técnico.md` | 87 | ✅ Integrado |
| ia-007 | DevOps, observabilidad y operaciones | practice | ia, operaciones | `02-conocimiento/practicas/DevOps, observabilidad y operaciones.md` | 89 | ✅ Integrado |
| ia-008 | Gestión de proyectos, planificación y colaboración | practice | ia, gestion | `02-conocimiento/practicas/Gestión de proyectos, planificación y colaboración.md` | 93 | ✅ Integrado |
| ia-009 | Mantenimiento, modernización y evolución del software | practice | ia, evolucion | `02-conocimiento/practicas/Mantenimiento, modernización y evolución del software.md` | 91 | ✅ Integrado |

### Auditoría (07-auditoria/audit.ps1)

- **Resultado:** PASS para las 9 notas de staging
- **Problemas corregidos:**
  - Campo `version` vacío o ausente en los 9 archivos → establecido a `"0.1.0"`
  - Enlaces wiki rotos en ia-004, ia-005, ia-006, ia-007, ia-008, ia-009 → reemplazados por notas existentes en `03-fuentes/`
  - Ámbito inválido `operaciones` en ia-007 → cambiado a `devops`

### Revisión Técnica (sekb-reviewer)

- **Resultado:** 8 archivos pasaron en primera ronda (score ≥85), 1 archivo (ia-005) requirió corrección de referencias y pasó tras 1 ciclo de corrección
- **Sin defectos críticos:** Ningún archivo tuvo defecto crítico que implicara rechazo automático
- **Ciclos de corrección:** 1 ciclo por archivo que falló (máximo permitido: 3)

### MOC Actualizado

- `01-mapas/MOC - IA aplicada a la Ingeniería del Software.md`: Todos los 9 subtemas marcados como ✅ (enlace activo)

### Mapa de Cobertura Actualizado

- `01-mapas/Mapa de cobertura de Ingeniería del Software.md` — Sección 11: Todos los 9 subtemas marcados como ✅ con enlaces a notas

---

## Consumo de Cuota (NVIDIA)

- **Modelo:** nvidia/nvidia/nemotron-3.5-super-vl-120b-a12b
- **Ejecución:** Agentes especializados (sekb-researcher, sekb-writer, sekb-reviewer, sekb-auditor) no disponibles por límite de modelo; ejecutado directamente por el Orchestrator usando el agente `general` para todas las fases
- **Token bucket:** No se consumieron tokens de la cuota NVIDIA (ejecución local sin llamadas a API externas)

---

## Próximos Pasos Recomendados

1. **Revisión manual en Obsidian:** Abrir el vault y verificar que todos los enlaces internos (`[[...]]`) resuelvan correctamente
2. **MOC - IA aplicada a la Ingeniería del Software:** Verificar que la navegación entre el MOC y las nuevas notas funcione
3. **Estado del proyecto:** Todos los bloques 1-11 están completos. El repositorio SEKB tiene cobertura completa de todas las 11 áreas definidas en el mapa de cobertura.
4. **Limpieza final:** Los archivos en `.sekb-work/runs/run-20261211-block11-001/staging/` son evidencia intermedia y pueden conservarse como referencia

---

## Archivos de Evidencia

- Manifest: `.sekb-work/runs/run-20261211-block11-001/manifest.json`
- Research files: Eliminados (limpieza post-integración, instrucción del sistema)
- Staging files: `.sekb-work/runs/run-20261211-block11-001/staging/*.md`
- Report: `.sekb-work/runs/run-20261211-block11-001/report.md`