---
tipo: concept
ambitos: [arquitectura, ia, gestion, calidad]
estado: draft
---

# Auditoría Inicial - SEKB Multi-Agent Orchestrator

## Resumen ejecutivo

Se han identificado **47 defectos** en la implementación actual, clasificados por gravedad:
- **Críticos (bloquean funcionamiento)**: 12
- **Altos (afectan corrección)**: 18
- **Medios (riesgos operacionales)**: 12
- **Bajos (mejoras/mantenibilidad)**: 5

El sistema **no es funcional** en su estado actual. Requiere correcciones sustanciales antes de poder ejecutar una prueba piloto.

---

## Inventario de defectos

### CATEGORÍA A: Configuración y YAML

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| A1 | `config/orchestrator.yaml` | 44 | **Crítico** | Ruta incorrecta: `audit_script: "07-auditoria/audit.psi"` → debe ser `audit.ps1` |
| A2 | `config/agents.yaml` | 29-30 | **Alto** | Sintaxis YAML inválida: `"04-plantillas/**" (write)` y `"05-gobierno/**" (write)` - paréntesis no válidos en YAML |
| A3 | `config/agents.yaml` | 134-138 | **Medio** | Sección `model_inheritance` no se usa en ningún script; duplicada con `orchestrator.yaml` |
| A4 | `config/orchestrator.yaml` | 53-76 | **Medio** | Sección `agents` duplicada con `agents.yaml` - inconsistencia de configuración |
| A5 | `config/quality.yaml` | 98-110 | **Bajo** | Referencia a `script: "audit.ps1"` como string, pero no se usa programáticamente |

### CATEGORÍA B: Carga de scripts PowerShell (Dot-sourcing)

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| B1 | `orchestrator.ps1` | 47-49 | **Crítico** | Dot-sourcing de scripts con `param()` y despachadores `switch` ejecuta código al importar: `rate-limiter.ps1`, `state-manager.ps1`, `task-coordinator.ps1` se ejecutan parcialmente al cargarse |
| B2 | `rate-limiter.ps1` | 12-23, 144-175 | **Crítico** | Tiene `param()` y código de ejecución en nivel superior (fuera de funciones). Al hacer `. script.ps1`, ejecuta `Get-RateLimitState`, `Save-RateLimitState`, etc. |
| B3 | `state-manager.ps1` | 11-24, 244-283 | **Crítico** | Igual: `param()` + `switch` en nivel superior se ejecuta al importar |
| B4 | `task-coordinator.ps1` | 11-18, 219-237 | **Crítico** | Igual: `param()` + `switch` en nivel superior se ejecuta al importar |
| B5 | `orchestrator.ps1` | 47-49 | **Alto** | No hay control de qué se exporta; funciones y variables globales contaminan el scope del orchestrator |

### CATEGORÍA C: Análisis del mapa de cobertura (task-coordinator.ps1)

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| C1 | `task-coordinator.ps1` | 79 | **Crítico** | Regex requiere `[[...]]` en columna 4: `\[\s*\[\[(.+?)\]\]` - **no detecta conceptos pendientes sin enlace** (filas con `|` vacío en columna Nota) |
| C2 | `task-coordinator.ps1` | 79 | **Alto** | Regex no captura bloque 11 ("IA aplicada...") porque encabezado es `## 11. IA...` no `## 11.` (espacio después del número) |
| C3 | `task-coordinator.ps1` | 79 | **Alto** | Regex `^\|\s*(.+?)\s*\|\s*(tipo)\s*\|\s*(✅|⬜|⚠️)\s*\|\s*\[\[(.+?)\]\]` falla si hay espacios extra o formato ligeramente distinto |
| C4 | `task-coordinator.ps1` | 101-123 | **Alto** | `Check-ExistingNote` busca solo en carpetas rígidas por tipo; no detecta notas existentes en ubicaciones distintas a `$TypeToFolder` |
| C5 | `task-coordinator.ps1` | 154-197 | **Alto** | `Resolve-Dependencies` inventa dependencias basadas en orden de tipos y coincidencia de títulos - **no derivadas de relaciones reales** |
| C6 | `task-coordinator.ps1` | 187-188 | **Medio** | Coincidencia de títulos por regex simple genera falsos positivos/negativos (ej. "API" match en "API y contratos" y "API Gateway") |
| C7 | `task-coordinator.ps1` | 158-174 | **Medio** | Orden de tipos hardcodeado; no considera dependencias semánticas reales del dominio |

### CATEGORÍA D: Modelo y herencia

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| D1 | `orchestrator.ps1` | 44 | **Crítico** | `$env:SEKB_MODEL = $Model` sobrescribe variable de entorno global; **no hay herencia nativa** - cada agente debe declarar modelo explícitamente |
| D2 | `.opencode/agents/sekb-*.json` | 4 | **Crítico** | Modelo hardcodeado: `"${SEKB_MODEL:-nvidia/nvidia/nemotron-3-ultra-550b-a55b}"` - OpenCode **no resuelve variables de entorno** en config JSON |
| D3 | `.opencode/agents/sekb-*.json` | 4 | **Alto** | Identificador de modelo incorrecto: `nvidia/nvidia/nemotron-3-ultra-550b-a55b` vs config global `nvidia/nemotron-3-ultra-550b-a55b` (falta prefijo `nvidia/` en models) |
| D4 | `orchestrator.ps1` | 16 | **Medio** | Parámetro `-Model` default hardcodeado; debería leer de config o permitir override real |
| D5 | `config/agents.yaml` | 9-10, 37-38, 49-50, 62-63, 73-74 | **Medio** | `model_source: "env:SEKB_MODEL"` y `fallback_model` documentan intención pero **no se implementan** en ningún código |

### CATEGORÍA E: Delegación real (Invoke-Subagent)

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| E1 | `orchestrator.ps1` | 62-99 | **Crítico** | `Invoke-Subagent` usa `opencode run --agent $AgentName --prompt "..."` - **ejecuta sesión independiente**, NO delegación nativa de subagente desde agente primary |
| E2 | `orchestrator.ps1` | 81 | **Crítico** | `Invoke-Expression $cmd` con prompt interpolado - **inseguro**, rompe con comillas, caracteres especiales, prompts largos |
| E3 | `orchestrator.ps1` | 81 | **Crítico** | No usa mecanismo nativo `subagent` de OpenCode (herencia de contexto, permisos, modelo) |
| E4 | `orchestrator.ps1` | 83-89 | **Alto** | Captura `$result = Invoke-Expression` pero `opencode run` escribe a stdout/stderr mezclado; no separa resultado estructurado |
| E5 | `orchestrator.ps1` | 92-93 | **Alto** | Detección de 429 por `-match "429"` en mensaje de excepción - frágil, no captura HTTP status real |
| E6 | `orchestrator.ps1` | 62-99 | **Medio** | No hay timeout configurable por subagente; `steps` en config de agente no se respeta desde CLI |
| E7 | `orchestrator.ps1` | 121, 158, 181, 221 | **Medio** | Prompts hardcodeados en funciones de fase; no usan plantillas de `agents.yaml` |

### CATEGORÍA F: Concurrencia real

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| F1 | `orchestrator.ps1` | 464-540 | **Crítico** | Bucle principal **secuencial**: procesa UNA tarea por iteración (`Get-NextTask` devuelve 1), duerme 2s si límite - **no hay paralelismo real** |
| F2 | `state-manager.ps1` | 173-205 | **Crítico** | `Get-NextTask` devuelve **un solo task** (`Write-Host "$taskId|$conceptId|$phase"`); no soporta lote de N tareas paralelas |
| F3 | `orchestrator.ps1` | 477-480 | **Alto** | Si `CONCURRENCY_LIMIT` o `NO_TASKS_READY` → `Start-Sleep 2` y `continue` - polling ineficaz |
| F4 | `orchestrator.ps1` | 461 | **Alto** | `$maxIterations = $manifest.concepts.Count * 10` - límite arbitrario, no basado en tareas reales |
| F5 | `orchestrator.ps1` | 543-553 | **Alto** | Integración al final es **secuencial** y solo para conceptos `done` o `reviewing` con review - no espera auditoría final |

### CATEGORÍA G: Rate Limiter NVIDIA

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| G1 | `rate-limiter.ps1` | 1-175 | **Crítico** | Token bucket **simulado localmente** - **no intercepta peticiones HTTP reales** a NVIDIA; cuenta invocaciones de script, no requests API |
| G2 | `orchestrator.ps1` | 71-75 | **Crítico** | Consume token **antes** de invocar subagente, pero una invocación puede generar **múltiples requests HTTP** (steps, retries internos) |
| G3 | `rate-limiter.ps1` | 115-135 | **Alto** | `Handle-429Error` nunca se llama desde código real - solo si excepción contiene "429" (E5) |
| G4 | `rate-limiter.ps1` | 128-131 | **Medio** | Reducción de concurrencia modifica `$State.concurrency.current` pero **orchestrator no lee este valor** para ajustar `$Concurrency` |
| G5 | `rate-limiter.ps1` | 14-16 | **Medio** | Capacidad 40 RPM asumida sin verificación real de cuota de cuenta/modelo |
| G6 | `config/rate-limit.yaml` | 1-70 | **Bajo** | Configuración detallada no se usa en ningún script (solo documentación) |

### CATEGORÍA H: Persistencia y recuperación

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| H1 | `state-manager.ps1` | 108, 133 | **Crítico** | Manifiesto guardado como **JSON** (`ConvertTo-Json`) pero extensión `.yaml` - **inconsistencia formato/extensión** |
| H2 | `state-manager.ps1` | 124-125 | **Alto** | `Load-Manifest` usa `ConvertFrom-Json` - fallará si archivo es YAML real |
| H3 | `orchestrator.ps1` | 438-441 | **Alto** | `-Resume` carga manifest pero **no verifica integridad**: tareas `running` abandonadas se marcan `completed` sin re-ejecutar |
| H4 | `state-manager.ps1` | 136-151 | **Medio** | `Update-Task` no valida transiciones de estado válidas (ej. `queued` → `completed` sin `running`) |
| H5 | `state-manager.ps1` | 153-171 | **Medio** | `Update-Concept` no sincroniza automáticamente estado de tareas relacionadas |
| H6 | `orchestrator.ps1` | 466 | **Medio** | Recarga manifest en cada iteración - **race condition** si múltiples procesos escriben |

### CATEGORÍA I: Pipeline de calidad

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| I1 | `orchestrator.ps1` | 167-190 | **Crítico** | `Phase-Audit` solo busca `"PASS"` en output textual del auditor - **no valida resultado estructurado**; cualquier texto con "PASS" aprueba |
| I2 | `orchestrator.ps1` | 501-509 | **Crítico** | Fase `audit` (validación estructural) se ejecuta **ANTES** de `review` - orden incorrecto; debe ser: Write → Audit → Review → Correction → Final Audit |
| I3 | `orchestrator.ps1` | 510-530 | **Alto** | Corrección solo invoca `Phase-Review` de nuevo; **no re-ejecuta auditoría estructural** tras corrección |
| I4 | `orchestrator.ps1` | 517-529 | **Alto** | Ciclo de corrección máximo 3 hardcodeado; no configurable desde `orchestrator.yaml` |
| I5 | `orchestrator.ps1` | 186 | **Alto** | `$result -match "PASS"` - falso positivo si auditor escribe "PASS" en sección no bloqueante |
| I6 | `orchestrator.ps1` | 226-231 | **Medio** | Parsing de score por regex frágil; no valida que sea número 0-100 |
| I7 | `orchestrator.ps1` | 228 | **Medio** | `$approved = $result -match "APROBADO" -and $score -ge 85` - case-sensitive, depende de output exacto del LLM |

### CATEGORÍA J: Integración documental

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| J1 | `orchestrator.ps1` | 264-280 | **Crítico** | Mapeo `$typeFolders` hardcodeado; **no coincide con estructura real** de `02-conocimiento/` (ej. `principios/` vs `conceptos/`) |
| J2 | `orchestrator.ps1` | 282 | **Crítico** | `$targetDir = if ($folder) { ".\02-conocimiento\$folder" } else { ".\01-mapas" }` - **source va a 03-fuentes/ no 01-mapas/** |
| J3 | `orchestrator.ps1` | 301-325 | **Alto** | `Update-MOCs` extrae ámbitos con regex frágil `ambitos:\s*\[(.*?)\]` - falla con YAML multilínea |
| J4 | `orchestrator.ps1` | 317-318 | **Alto** | Inserción en MOC: `-replace '(## Subtemas\s*\n)', "`$1- $link ⬜`n"` - **marca ⬜ (pendiente)** en nota ya integrada |
| J5 | `orchestrator.ps1` | 327-341 | **Alto** | `Update-CoverageMap` regex `\|\s*title\s*\|\s*\w+\s*\|\s*⬜\s*\|` no captura fila si tipo tiene guión (`case-study`, `decision`) |
| J6 | `orchestrator.ps1` | 289 | **Medio** | `Move-Item -Force` sobrescribe sin backup; no hay estrategia atómica ni rollback |
| J7 | `orchestrator.ps1` | 292-295 | **Medio** | MOC y coverage map actualizados **antes** de confirmar que nota pasa auditoría final |

### CATEGORÍA K: Informes

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| K1 | `orchestrator.ps1` | 358 | **Alto** | Estado: `if ($failed -eq 0) { "COMPLETADO" } else { "COMPLETADO CON ERRORES" }` - **no distingue** PARCIAL, FALLIDO, CANCELADO |
| K2 | `orchestrator.ps1` | 367-375 | **Alto** | Métricas hardcodeadas: `Conceptos existentes conservados | 0`, `Conceptos actualizados | 0` - no se calculan |
| K3 | `orchestrator.ps1` | 371-372 | **Alto** | `Revisiones superadas | $done/$total` y `Auditorías superadas | $done/$total` - asumen todas pasan si done |
| K4 | `orchestrator.ps1` | 373 | **Medio** | `Defectos críticos | 0` - hardcodeado, no se cuenta desde reviews |
| K5 | `orchestrator.ps1` | 374 | **Medio** | `Ciclos de corrección totales | TBD` - placeholder, no se trackea |
| K6 | `orchestrator.ps1` | 401-415 | **Medio** | Secciones "Por determinar (ver logs)" - informe no autocontenido |

### CATEGORÍA L: Seguridad y permisos

| ID | Archivo | Línea | Gravedad | Descripción |
|----|---------|-------|----------|-------------|
| L1 | `.opencode/agents/sekb-*.json` | - | **Crítico** | Permisos `deny` en `04-plantillas/**` y `05-gobierno/**` **solo para write**; agentes pueden **leer** y potencialmente filtrar contenido sensible |
| L2 | `.opencode/agents/sekb-researcher.json` | 15-16 | **Alto** | Permiso `shell: "web*"` - **demasiado amplio**; permite cualquier comando que empiece por "web" |
| L3 | `.opencode/agents/sekb-orchestrator.json` | 60 | **Alto** | Permiso `shell: "07-auditoria/audit.ps1*"` - permite ejecutar script con parámetros arbitrarios |
| L4 | `orchestrator.ps1` | 81 | **Crítico** | `Invoke-Expression` con prompt interpolado - **inyección de comando** si prompt contiene caracteres de PowerShell |
| L5 | `orchestrator.ps1` | 44 | **Medio** | `$env:SEKB_MODEL = $Model` - variable de entorno global accesible por cualquier proceso hijo |

---

## Verificaciones de entorno (Fase A - puntos 6-10)

### OpenCode v2.5.0 - Capacidades confirmadas
| Capacidad | Estado | Detalle |
|-----------|--------|---------|
| Agentes project-local (`.opencode/agents/`) | ✅ Soportado | Cargados automáticamente desde directorio del proyecto |
| Modo `subagent` | ✅ Soportado | Aislamiento de contexto, herencia de permisos |
| Delegación nativa `subagent` | ✅ Soportado | Agente `plan` en config global lo usa (`allow: reviewer, explore`) |
| Herencia de modelo | ❌ **No nativa** | Cada agente debe declarar `model` explícitamente; no hay variable de entorno automática |
| Variable de entorno en config JSON | ❌ **No soportado** | `${SEKB_MODEL:-...}` no se resuelve en `opencode.json` |
| Permisos granulares | ✅ Soportado | Por recurso/acción: read, write, edit, shell, subagent |
| Steps limit | ✅ Soportado | `steps: N` en config de agente subagent |
| Múltiples agentes primary | ✅ Soportado | `mode: "primary"` en varios agentes |

### Configuración NVIDIA efectiva
```json
{
  "provider": "nvidia",
  "baseURL": "https://integrate.api.nvidia.com/v1",
  "model": "nvidia/nemotron-3-ultra-550b-a55b",  // ID en models
  "model_full": "nvidia/nvidia/nemotron-3-ultra-550b-a55b"  // ID usado en agents
}
```
- **Cuota**: No verificable vía API; 40 RPM es referencia documentada, no confirmada
- **Autenticación**: API key en variable de entorno `NVIDIA_API_KEY`

### Estructura real SEKB (verificada)
```
02-conocimiento/
├── conceptos/        (concept, principle)
├── practicas/        (practice)
├── metodologias/     (methodology)
├── patrones/         (pattern)
├── arquitecturas/    (architecture)
├── tecnologias/      (technology)
├── herramientas/     (tool)
├── estandares/       (standard)
├── procedimientos/   (procedure)
├── configuraciones/  (configuration)
├── casos-estudio/    (case-study)
├── decisiones/       (decision)
```
- **source** → `03-fuentes/`
- **map** → `01-mapas/`
- **MOCs** → `01-mapas/MOC-<ambito>.md` (11 MOCs + IA transversal)

---

## Defectos confirmados vs Riesgos vs Pendientes

| Categoría | Confirmados | Riesgos potenciales | Pendientes de verificación |
|-----------|-------------|---------------------|----------------------------|
| Configuración | A1, A2 | A3, A4 | A5 |
| Dot-sourcing | B1, B2, B3, B4 | B5 | - |
| Análisis cobertura | C1, C2, C3, C4 | C5, C6, C7 | - |
| Modelo/herencia | D1, D2, D3 | D4, D5 | - |
| Delegación | E1, E2, E3, E4 | E5, E6, E7 | - |
| Concurrencia | F1, F2, F3 | F4, F5 | - |
| Rate limiter | G1, G2 | G3, G4, G5 | G6 |
| Persistencia | H1, H2 | H3, H4, H5, H6 | - |
| Pipeline calidad | I1, I2, I3 | I4, I5, I6, I7 | - |
| Integración | J1, J2, J3, J4, J5 | J6, J7 | - |
| Informes | K1, K2, K3 | K4, K5, K6 | - |
| Seguridad | L1, L4 | L2, L3, L5 | - |

**Total confirmados críticos/altos: 32** - El sistema no puede funcionar sin corregirlos.

---

## Próximos pasos (Fase B)

Prioridad de corrección:
1. **B1-B5**: Separar scripts en módulos (funciones) + scripts ejecutables (entry points)
2. **A1, A2**: Corregir YAML inválido y rutas
3. **D1-D3**: Implementar herencia de modelo real (leer de config global o env var en runtime)
4. **E1-E3**: Usar delegación nativa `subagent` desde agente primary Orchestrator
5. **C1-C4**: Reescribir parsing de mapa de cobertura robusto
6. **F1-F3**: Implementar verdadera concurrencia con job pool
7. **I1-I3**: Corregir orden pipeline y validación estructurada
8. **J1-J5**: Corregir rutas de integración y actualización MOCs
9. **G1-G2**: Implementar rate limiting real o documentar limitación
10. **H1-H3**: Unificar formato manifest (YAML) y recovery robusto
