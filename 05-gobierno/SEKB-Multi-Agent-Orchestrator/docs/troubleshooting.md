---
tipo: concept
ambitos: [ia, gestion, arquitectura]
estado: draft
---

# Troubleshooting - SEKB Multi-Agent Orchestrator

## Índice de problemas comunes

1. [Errores de rate limiting NVIDIA (HTTP 429)](#1-errores-de-rate-limiting-nvidia-http-429)
2. [Subagentes fallan o timeout](#2-subagentes-fallan-o-timeout)
3. [Ejecución interrumpida / recuperación](#3-ejecución-interrumpida--recuperación)
4. [Notas no se integran / MOCs no actualizan](#4-notas-no-se-integran--mocs-no-actualizan)
5. [Validación audit.ps1 falla](#5-validación-auditps1-falla)
6. [Review scores bajos / ciclos de corrección infinitos](#6-review-scores-bajos--ciclos-de-corrección-infinitos)
7. [Problemas de configuración / modelo](#7-problemas-de-configuración--modelo)
8. [Dependencias circulares / bloqueos](#8-dependencias-circulares--bloqueos)

---

## 1. Errores de rate limiting NVIDIA (HTTP 429)

### Síntomas
- Logs muestran: "HTTP 429 received", "Rate limited", "quota exceeded"
- Ejecución muy lenta o detenida
- `rate-limiter.ps1 -ReportStats` muestra `total_429_errors > 0`

### Causas
- Cuota real menor a 40 RPM (plan gratuito, límites de cuenta)
- Demasiados subagentes concurrentes
- Prompts muy largos que consumen muchos tokens
- Múltiples ejecuciones simultáneas

### Soluciones

**Inmediato: Reducir concurrencia**
```powershell
# Ejecutar con 1 solo subagente a la vez
powershell -File ...\orchestrator.ps1 -Block "4" -Concurrency 1
```

**Verificar estado actual**
```powershell
powershell -File ...\rate-limiter.ps1 -ReportStats
# Buscar: "Available (minus reserve): X" - si es 0 o negativo, estás rate limited
```

**Configuración conservadora** (editar `config/rate-limit.yaml`)
```yaml
token_bucket:
  capacity: 20           # Reducir a 20 RPM
  reserve_ratio: 0.30    # Reservar 30% para orchestrator
concurrency:
  default: 1             # Solo 1 subagente concurrente
  max: 2
retry_policy:
  max_attempts: 5        # Más reintentos
  backoff:
    base_seconds: 2      # Backoff más largo
    max_seconds: 60
```

**Monitoreo continuo**
```powershell
# En otra terminal, cada 30s
while ($true) { powershell -File ...\rate-limiter.ps1 -ReportStats; Start-Sleep 30 }
```

---

## 2. Subagentes fallan o timeout

### Síntomas
- Log: "Subagent X failed: ...", "exited with code 1", "timeout"
- Tareas marcadas como `failed` en manifest
- Informe final muestra conceptos fallidos

### Diagnóstico
```powershell
# Ver logs detallados
Get-Content .\.sekb-work\logs\orchestrator.log -Tail 100

# Ver error específico de tarea
$runId = "RUN-20261209-143000-bloque4-arquitectura"
$conceptId = "arquitectura-que-es"
Get-Content ".\.sekb-work\runs\$runId\tasks\$conceptId\review.md" -ErrorAction SilentlyContinue
```

### Causas comunes y soluciones

| Causa | Solución |
|-------|----------|
| Prompt demasiado largo / tokens excedidos | Reducir `max_steps` en config agente, simplificar plantilla prompt |
| Modelo no disponible / error API | Verificar `opencode models`, comprobar `NVIDIA_API_KEY` válida |
| Permisos insuficientes | Revisar `.opencode/agents/sekb-*.json` - permisos `read`, `write`, `shell` |
| Archivo no encontrado (plantilla, audit.ps1) | Verificar paths en `orchestrator.yaml` y agent configs |
| Timeout (30 min default) | Aumentar `task_timeout_minutes` en `orchestrator.yaml` |

### Debug paso a paso
```powershell
# Probar subagent individualmente
opencode run --agent sekb-researcher --prompt "Investiga: Qué es arquitectura. Tipo: concept. Ámbitos: arquitectura, fundamentos. Entrega research.md"
```

---

## 3. Ejecución interrumpida / recuperación

### Síntomas
- Ctrl+C accidental, reinicio sistema, corte energía
- Ejecución previa queda en estado `in_progress`

### Recuperación automática
```powershell
# 1. Listar runs disponibles
ls .\.sekb-work\runs\

# 2. Reanudar (NO repite tareas completed)
powershell -File ...\orchestrator.ps1 -Block "4" -Resume -RunId "RUN-20261209-143000-bloque4-arquitectura"
```

### Qué hace el resume
1. Carga `manifest.json` del run
2. Tareas con `status: completed` → **NO se re-ejecutan**
3. Tareas con `status: running` → Se reintentan (idempotencia por archivo resultado)
4. Tareas `queued` con dependencias satisfechas → Se ejecutan normalmente

### Si resume falla (estado corrupto)
```powershell
# Opción A: Limpiar run y empezar de nuevo
Remove-Item .\.sekb-work\runs\RUN-20261209-143000-bloque4-arquitectura -Recurse -Force
powershell -File ...\orchestrator.ps1 -Block "4"

# Opción B: Editar manifest manualmente (avanzado)
# Cambiar status de tareas problemáticas a "queued" o "pending"
notepad .\.sekb-work\runs\RUN-...\manifest.json
```

---

## 4. Notas no se integran / MOCs no actualizan

### Síntomas
- `report.md` dice "Conceptos desarrollados: X" pero archivos no aparecen en `02-conocimiento/`
- MOCs en `01-mapas/` no tienen nuevos enlaces
- Mapa de cobertura no marca ✅

### Causas y soluciones

| Causa | Verificación | Solución |
|-------|--------------|----------|
| Audit/Review no pasaron | Ver `report.md` → Audit FAIL o Review < 85 | Corregir nota, re-ejecutar |
| Permisos escritura | `Get-Acl .\02-conocimiento\` | Ejecutar PowerShell como Admin o ajustar ACLs |
| Ruta destino incorrecta | Ver `config/orchestrator.yaml` → `paths.knowledge_base` | Corregir path en config |
| Tipo sin carpeta mapeada | Ver `task-coordinator.ps1` → `$TypeToFolder` | Añadir mapeo para tipo |
| Error silencioso integración | Logs `orchestrator.log` busca "Integrating" | Revisar error específico |

### Integración manual (emergencia)
```powershell
# Si todo pasó pero no integró:
$staging = ".\.sekb-work\staging\arquitectura-que-es.md"
$target = ".\02-conocimiento\conceptos\arquitectura-que-es.md"
Move-Item $staging $target -Force

# Actualizar MOC manualmente
$moc = ".\01-mapas\MOC-Arquitectura.md"
$content = Get-Content $moc -Raw
if ($content -notmatch '\[\[Qué es arquitectura\]\]') {
    $content = $content -replace '(## Subtemas\s*\n)', "`$1- [[Qué es arquitectura]] ✅`n"
    Set-Content $moc $content -Encoding UTF8
}
```

---

## 5. Validación audit.ps1 falla

### Síntomas
- Auditor reporta FAIL
- `audit.md` muestra errores en validación determinista

### Errores típicos y corrección

| Error audit.ps1 | Causa | Corrección automática (`-Fix`) |
|-----------------|-------|-------------------------------|
| "Sin tipo" | Falta `tipo:` en frontmatter | Infiere desde carpeta |
| "Ambitos vacios" | `ambitos: []` o falta propiedad | Sugiere según tipo (comentado) |
| "Estado invalido" | Estado no en [inbox,draft,validated,deprecated] | Establece `draft` |
| "Falta fuentes" | Tipo versionable sin `fuentes:` | Añade `fuentes: []` |

### Ejecutar auditoría manual
```powershell
# Solo informe
.\07-auditoria\audit.ps1

# Informe + correcciones seguras
.\07-auditoria\audit.ps1 -Fix

# En staging area
.\07-auditoria\audit.ps1 -VaultPath ".\.sekb-work\staging" -Fix
```

### Validaciones LLM que fallan (auditor)
- **Duplicados semánticos**: Nota similar ya existe → Decidir: ampliar existente / crear nueva / cancelar
- **Enlaces rotos**: `[[Nota inexistente]]` → Corregir enlace o crear nota referenciada
- **Ubicación incorrecta**: Tipo `architecture` en `conceptos/` → Mover a `arquitecturas/`

---

## 6. Review scores bajos / ciclos de corrección infinitos

### Síntomas
- Review score consistentemente < 85
- Ciclos de corrección llegan a 3 sin aprobar
- Concepto marcado `failed` tras 3 ciclos

### Análisis de review
```powershell
# Ver review fallida
Get-Content ".\.sekb-work\runs\RUN-...\tasks\concepto-id\review.md"
```

### Patrones comunes de rechazo

| Criterio bajo | Causa típica | Solución |
|--------------|--------------|----------|
| Técnica (< 20) | Errores conceptuales, definiciones incorrectas | Researcher debe usar fuentes primarias; Writer no inventar |
| Fuentes (< 15) | Sin fuentes, fuentes secundarias, URLs inventadas | Researcher: buscar docs oficiales, standards, papers |
| Completitud (< 10) | Faltan secciones plantilla, sin ejemplos | Writer: seguir plantilla completa, añadir ejemplo |
| Claridad (< 10) | Jerga sin explicar, estructura confusa | Writer: resumen inicial, términos definidos, Mermaid |
| Ejemplos (< 5) | Sin código/ejemplo cuando aplica | Writer: incluir ejemplo real con lenguaje/versión |
| Coherencia (< 5) | Tipo/ámbitos incorrectos, sin enlaces SEKB | Writer: verificar tipo en guía, buscar notas relacionadas |

### Ajustar umbral (solo si necesario)
```yaml
# config/quality.yaml
thresholds:
  approval_score: 80  # Reducir de 85 a 80 (NO recomendado)
```

### Forzar aprobación manual (excepcional)
```powershell
# Editar review.md manualmente a APROBADO + score 85
# Luego re-ejecutar auditoría final
# SOLO si revisaste personalmente y validaste
```

---

## 7. Problemas de configuración / modelo

### Modelo no encontrado
```powershell
# Ver modelos disponibles
opencode models | Select-String nemotron

# Verificar config OpenCode
cat ~/.config/opencode/opencode.json | jq '.provider.nvidia.models'
```

### Variable SEKB_MODEL no funciona
```powershell
# Verificar que se propaga a subagentes
$env:SEKB_MODEL = "nvidia/nvidia/nemotron-3-ultra-550b-a55b"
# En agent config: "model": "${SEKB_MODEL:-nvidia/nvidia/nemotron-3-ultra-550b-a55b}"
# El :- provee fallback si variable no está seteada
```

### Cambiar modelo por defecto permanentemente
```yaml
# config/orchestrator.yaml
system:
  default_model: "google/gemini-3.5-pro"
```

### Agente no se invoca / permisos denegados
```json
// Verificar .opencode/agents/sekb-*.json
{
  "permissions": [
    {"effect": "allow", "resource": "sekb-writer", "action": "subagent"}
  ]
}
// Orchestrator necesita permiso subagent para CADA agente que invoque
```

---

## 8. Dependencias circulares / bloqueos

### Síntomas
- "NO_TASKS_READY" repetido en logs
- Tareas `queued` nunca pasan a `running`
- Deadlock en grafo de dependencias

### Diagnóstico
```powershell
# Ver grafo de dependencias en manifest
$manifest = Get-Content ".\.sekb-work\runs\RUN-...\manifest.json" -Raw | ConvertFrom-Json
$manifest.concepts | Select-Object id, title, dependencies | Format-Table
```

### Resolución
```powershell
# Editar manifest.json - romper ciclo eliminando dependencia
# Buscar: dependencies: ["concepto-b"] donde concepto-b depende de este
notepad ".\.sekb-work\runs\RUN-...\manifest.json"
# Cambiar dependencies: [] para desbloquear
```

### Prevención (mejorar task-coordinator)
El `task-coordinator.ps1` usa heurística simple por tipo. Para bloques complejos:
1. Definir dependencias explícitas en mapa de cobertura
2. O editar `task-coordinator.ps1` → `Resolve-Dependencies` con lógica más sofisticada

---

## Logs y debugging avanzado

### Nivel de log detallado
```powershell
# En orchestrator.ps1, cambiar:
$ErrorActionPreference = "Stop"  # → "Continue" para ver más
Write-Log "DEBUG: $variable" "DEBUG"  # Añadir logs debug
```

### Inspeccionar estado completo
```powershell
# Rate limit
cat .\.sekb-work\state\rate-limit.json | jq

# Manifest actual
cat .\.sekb-work\runs\RUN-...\manifest.json | jq

# Última tarea ejecutada
ls .\.sekb-work\runs\RUN-...\tasks\*\*.md | Sort-Object LastWriteTime -Descending | Select-Object -First 5
```

### Limpieza completa (reset)
```powershell
# CUIDADO: Borra todo estado operativo
Remove-Item .\.sekb-work -Recurse -Force
# Luego re-ejecutar desde cero
```

---

## Contacto y escalación

Si el problema persiste:

1. **Recopila**:
   - `orchestrator.log` completo
   - `manifest.json` del run fallido
   - `rate-limit.json`
   - Salida de `opencode --version` y `opencode models`

2. **Reproduce** con `-DryRun` y `-Concurrency 1`

3. **Reporta** en issue del repositorio con:
   - Bloque intentado
   - Configuración usada
   - Logs relevantes
   - Pasos para reproducir
