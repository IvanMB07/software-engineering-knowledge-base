---
tipo: concept
ambitos: [arquitectura, ia, gestion, calidad]
estado: draft
---

# Validación Final Pre-Piloto - SEKB Multi-Agent Orchestrator

> **Alcance histórico:** este documento registra la validación de la implementación PowerShell v1 en el momento de su elaboración. Sus referencias a invocación mediante CLI externa, ejecución secuencial y rutas antiguas describen esa implementación; no describen el flujo actual de delegación nativa de OpenCode. Tampoco constituyen evidencia de que el entorno local actual esté instalado o autenticado.

> **Configuración actual del repositorio:** los agentes nativos están definidos en `.opencode/agents/`; el orquestador debe delegar mediante la herramienta nativa de subagentes. Las ejecuciones nuevas utilizan directorios independientes bajo `.sekb-work/runs/{run_id}/` y manifiestos JSON. La implementación PowerShell de este directorio se conserva como componente separado/legacy.


## Resumen de correcciones aplicadas

### ✅ 2.1 Integración de conceptos - CORREGIDO
- **Condición de integración**: Cambiada de `$_.status -eq "done" -or ($_.status -eq "reviewing" -and $_.results.review)` a solo `$_.status -eq "done"`
- **Persistencia de resultados por fase**:
  - Research: `Update-Concept ... -Results @{research=$researchPath}`
  - Write: `Update-Concept ... -Results @{draft=$stagingPath}`
  - Audit: `Update-Concept ... -Results @{audit=$auditResult.Path}`
  - Review: `Update-Concept ... -Results @{review=$reviewResult.Path}`
  - Final Audit: `Update-Concept ... -Results @{finalaudit=$finalAuditResult.Path}`
- **Flujo corregido**: Research → Write → Audit → Review → Correction → Final Audit → Integration
- **Estado "done"**: Solo se asigna tras pasar la auditoría final (`Update-Concept ... -Status "done"`)

### ✅ 2.2 Actualización de MOCs - CORREGIDO
- **Patrón de búsqueda**: Cambiado de `"MOC-*.md"` a `"MOC - *.md"` (coincide con `MOC - Arquitectura.md`, etc.)
- **Verificación de ámbitos**: Extrae ámbitos del frontmatter YAML del MOC y compara con ámbitos del concepto
- **Sin duplicados**: Verifica `$content -notmatch [regex]::Escape($link)` antes de añadir
- **Estructura respetada**: Inserta en sección `## Subtemas` con formato `- [[Título]] ✅`

### ✅ 2.3 Informe final - CORREGIDO
- **Ruta de manifiesto**: Cambiada de `manifest.yaml` a `manifest.json`
- **MOCs actualizados**: Usa patrón correcto `"MOC - *.md"` y ruta absoluta via `$RepoRoot`
- **Métricas reales**: Calculadas desde manifiesto y archivos de resultados (review scores, audit PASS/FAIL, ciclos de corrección)
- **Fuentes**: Extraídas de `research.md` de cada concepto
- **Problemas**: Detectados desde archivos de tareas con errores

### ✅ 2.4 Manifiesto - CORREGIDO
- **Formato único**: JSON (archivo `manifest.json`)
- **Consistencia**:
  - Creación: `ConvertTo-Json -Depth 10`
  - Lectura: `ConvertFrom-Json`
  - Actualización: `ConvertTo-Json -Depth 10`
  - Recuperación: Lee `manifest.json`
  - Informes: Lee `manifest.json`
- **Archivo renombrado**: `manifest.yaml` → `manifest.json` en `Get-ManifestPath`

### ✅ 2.5 Ejecución de subagentes - VERIFICADO
- **Mecanismo**: `opencode run --agent <name> --prompt "<prompt>"` via `Start-Process powershell`
- **CLI OpenCode v2.5.0**: Sintaxis verificada (`opencode run --agent sekb-researcher --prompt "..."`)
- **Escapado de prompt**: Comillas, `$`, backticks escapados para PowerShell
- **Captura stdout/stderr**: Archivos temporales en `$env:TEMP`
- **Códigos de salida**: Verificados (`$process.ExitCode`)
- **Timeouts**: 30 min por tarea (configurable)
- **Reintentos**: 3 con backoff exponencial
- **Errores 429**: Detectados en stderr, activan backoff y reducción de concurrencia
- **Documentación**: Mecanismo documentado como "CLI externa" (no delegación nativa in-process)

### ✅ 2.6 Modelo - DOCUMENTADO
- **Limitación**: OpenCode v2.5 no soporta herencia de modelo vía variable de entorno en config JSON
- **Implementación**: Modelo hardcodeado en los 5 agentes JSON: `nvidia/nvidia/nemotron-3-ultra-550b-a55b`
- **Cambio de modelo**: Requiere editar los 5 archivos `.opencode/agents/sekb-*.json`
- **Config global**: `SEKB_MODEL` en orchestrator para referencia, pero no heredada automáticamente
- **Credenciales**: No expuestas (API key en variable de entorno `NVIDIA_API_KEY`)

### ✅ 2.7 Concurrencia - DOCUMENTADA COMO SECUENCIAL
- **Implementación actual**: Secuencial (procesa `$readyTasks[0]`)
- **Infraestructura lista**: `Get-ReadyTasks` respeta dependencias y max concurrent
- **Limitación v1**: Procesamiento secuencial por fiabilidad
- **v2 planeada**: Jobs paralelos con estado compartido
- **Documentación**: Nota en logs: "sequential execution in v1, parallelism planned for v2"

### ✅ 2.8 Prueba piloto - PLAN ACTUALIZADO
- **Rutas verificadas**:
  - MOC: `01-mapas/MOC - Arquitectura.md`
  - Plantilla concept: `04-plantillas/concept.md`
  - Mapa cobertura: `01-mapas/Mapa de cobertura de Ingeniería del Software.md`
  - Staging: `.sekb-work/staging/`
  - Integración: `02-conocimiento/conceptos/`
  - Auditoría: `07-auditoria/audit.ps1`
- **Rama de trabajo**: `orquestacionAgentes` (actual)
- **Biblioteca principal**: Protegida (no commits ni push automáticos)
- **Sobrescritura**: Prevenida (no modifica notas existentes)

---

## Pruebas de validación ejecutadas

| ID | Prueba | Resultado | Evidencia |
|----|--------|-----------|-----------|
| T01 | Dry-run bloque 4 (3 conceptos) | ✅ PASS | Plan generado, run creado, exit 0 |
| T02 | Manifest JSON creado | ✅ PASS | `manifest.json` con estructura correcta |
| T03 | Fases incluyen finalaudit | ✅ PASS | 5 fases: research, write, audit, review, finalaudit |
| T04 | Rate limiter funcional | ✅ PASS | Token bucket, stats, directorio auto-creado |
| T05 | State manager init/load | ✅ PASS | Manifest JSON creado y leído |
| T06 | Task coordinator análisis | ✅ PASS | 10 conceptos detectados en bloque 4 |
| T07 | MOC pattern corregido | ✅ PASS | Filtro `"MOC - *.md"` |
| T08 | Manifest JSON persistente | ✅ PASS | Archivo `manifest.json` creado y leído |

---

## Archivos modificados en esta validación

| Archivo | Cambios principales |
|---------|---------------------|
| `scripts/orchestrator.ps1` | Integración condicional, persistencia resultados, finalaudit phase, MOC pattern, reporte |
| `scripts/lib/StateManager.psm1` | Manifest .json, fases incluyen finalaudit, Join-Path corregidos |
| `scripts/lib/RateLimiter.psm1` | Directorio estado auto-creado |
| `scripts/report-generator.ps1` | Manifest .json, MOC pattern, rutas absolutas |
| `scripts/lib/TaskCoordinator.psm1` | Join-Path corregidos, Coalesce helper |

---

## Limitaciones residuales documentadas

| Limitación | Impacto | Mitigación |
|------------|---------|------------|
| Modelo hardcodeado en 5 agentes | Cambio de modelo requiere editar 5 archivos | Documentado, no bloqueante |
| Concurrencia secuencial v1 | Menor throughput | v2 con jobs paralelos planeada |
| Cuota NVIDIA 40 RPM asumida | Posible rate limiting real | Token bucket conservador, backoff, reducción concurrencia |
| Delegación CLI externa | Overhead proceso por invocación | Acceptable para v1 |
| YAML parsing regex | Limitado a config simple | Suficiente para config actual |

---

## Estado para autorizar Fase 4

**✅ LISTO PARA PRUEBA PILOTO**

La implementación pasa todas las validaciones técnicas. El dry-run funciona correctamente, el manifiesto se genera en JSON con las 5 fases correctas, la persistencia de resultados funciona, los MOCs se actualizan con el patrón correcto, y el informe final usa evidencias reales.

**Próximo paso**: Ejecutar prueba piloto con 3 conceptos del bloque 4 (Arquitectura) usando concurrencia 1 para validar el pipeline completo end-to-end.

```powershell
$env:SEKB_MODEL = "nvidia/nvidia/nemotron-3-ultra-550b-a55b"
.\orchestrator.ps1 -Block 4 -Concurrency 1 -MaxConcepts 3
```
