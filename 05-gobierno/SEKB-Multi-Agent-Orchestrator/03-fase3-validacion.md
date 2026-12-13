---
tipo: concept
ambitos: [calidad, gestion, ia]
estado: draft
---

# Fase 3 - Validación: Plan de Pruebas

## Objetivo
Verificar que todos los componentes del SEKB Multi-Agent Orchestrator funcionan correctamente antes de la prueba piloto con contenido real.

## Entorno de pruebas
- Repositorio SEKB en rama `orquestacionAgentes`
- OpenCode v2.5.0+ con proveedor NVIDIA configurado
- Variable `NVIDIA_API_KEY` válida
- Modelos disponibles: `nvidia/nvidia/nemotron-3-ultra-550b-a55b`

---

## Suite de pruebas automatizadas

### T01 - Configuración y descubrimiento
**Objetivo**: Verificar que agentes se cargan y configuración es válida
```powershell
# 1. Verificar agentes registrados
opencode agent list | Select-String sekb-

# 2. Verificar configuración cada agente
foreach ($a in "orchestrator","researcher","writer","reviewer","auditor") {
    cat .\.opencode\agents\sekb-$a.json | ConvertFrom-Json | Select-Object name, model, mode, permissions
}

# 3. Verificar configs YAML
foreach ($f in "orchestrator","quality","rate-limit","agents") {
    cat .\05-gobierno\SEKB-Multi-Agent-Orchestrator\config\$f.yaml | ConvertFrom-Yaml
}
```
**Criterio éxito**: Todos los 5 agentes listados, JSON/YAML válidos, permisos correctos

---

### T02 - Rate Limiter (Token Bucket)
**Objetivo**: Verificar control de cuota NVIDIA
```powershell
# 1. Estado inicial
.\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\rate-limiter.ps1 -ReportStats

# 2. Consumir tokens
for ($i=1; $i -le 5; $i++) { .\rate-limiter.ps1 -ConsumeToken -TokensToConsume 1 }

# 3. Verificar decremento
.\rate-limiter.ps1 -ReportStats

# 4. Simular 429 (requiere mock o test unitario separado)
# Verificar: backoff, reducción concurrencia, stats incrementan
```
**Criterio éxito**: Tokens decrementan, stats actualizan, backoff funciona, concurrencia reduce tras 3x 429

---

### T03 - State Manager (Manifest + Tasks)
**Objetivo**: Verificar persistencia y recovery
```powershell
# 1. Init run
$concepts = @(
    @{id="test-concept-1"; title="Test Concept 1"; type="concept"; scopes=@("fundamentos"); dependencies=@()},
    @{id="test-concept-2"; title="Test Concept 2"; type="concept"; scopes=@("fundamentos"); dependencies=@("test-concept-1")}
) | ConvertTo-Json -Depth 5

$runId = .\state-manager.ps1 -Action init -Block "99" -BlockName "Test" -ConceptsJson $concepts

# 2. Verificar manifest creado
cat .\.sekb-work\runs\$runId\manifest.json

# 3. Update task
.\state-manager.ps1 -Action update-task -RunId $runId -TaskConceptId "test-concept-1" -TaskPhase "research" -TaskStatus "running"
.\state-manager.ps1 -Action update-task -RunId $runId -TaskConceptId "test-concept-1" -TaskPhase "research" -TaskStatus "completed" -TaskResult "path/to/research.md"

# 4. Get next task (debe respetar dependencias)
.\state-manager.ps1 -Action get-next -RunId $runId
# Debe devolver test-concept-1 write primero, luego test-concept-2 research

# 5. Status
.\state-manager.ps1 -Action status -RunId $runId

# 6. Recovery: nuevo proceso carga mismo run
.\state-manager.ps1 -Action load -RunId $runId
```
**Criterio éxito**: Manifest creado, tasks actualizan, dependencias respetadas, status correcto, recovery funciona

---

### T04 - Task Coordinator (Análisis bloque)
**Objetivo**: Verificar parsing mapa cobertura y planificación
```powershell
# Analizar bloque real (4 - Arquitectura)
$plan = .\task-coordinator.ps1 -Action analyze-block -BlockNumber "4"
$plan | ConvertFrom-Json | Select-Object -ExpandProperty concepts | Format-Table id, title, type, scopes, status, dependencies

# Verificar: 11 conceptos detectados, tipos correctos, dependencias resueltas
# Verificar execution_order respeta orden topológico
```
**Criterio éxito**: 11 conceptos detectados para bloque 4, tipos匹配 mapa, dependencias lógicas

---

### T05 - Delegación Subagentes (Integración OpenCode)
**Objetivo**: Verificar que Orchestrator puede invocar subagentes
```powershell
# Test simple: invocar researcher directamente
$prompt = "Investiga: Qué es arquitectura. Tipo: concept. Ámbitos: arquitectura, fundamentos. Entrega research.md con resumen, fuentes, hallazgos."
opencode run --agent sekb-researcher --prompt $prompt

# Verificar: research.md generado con estructura esperada
# Probar writer
$prompt = "Redacta nota para: Qué es arquitectura. Tipo: concept. Ámbitos: arquitectura, fundamentos. Plantilla: 04-plantillas/concept.md. Research: [pequeño research]. Escribe en staging."
opencode run --agent sekb-writer --prompt $prompt

# Verificar: .sekb-work/staging/que-es-arquitectura.md creado con YAML válido
```
**Criterio éxito**: Subagentes responden, generan archivos esperados, formato correcto

---

### T06 - Auditoría Determinista (audit.ps1)
**Objetivo**: Verificar validación YAML integrada
```powershell
# 1. Nota válida
cat .\04-plantillas\concept.md | .\07-auditoria\audit.ps1 -VaultPath ".\04-plantillas" -Fix
# Debe pasar (plantillas excluidas de algunas validaciones)

# 2. Nota con errores (crear test)
$badNote = @"
---
tipo: invalid-type
ambitos: []
estado: unknown
---
# Test
"@
$badNote | Set-Content .\.sekb-work\staging\bad-test.md
.\07-auditoria\audit.ps1 -VaultPath ".\.sekb-work\staging"
# Debe reportar: tipo inválido, ámbitos vacíos, estado inválido

# 3. Con -Fix
.\07-auditoria\audit.ps1 -VaultPath ".\.sekb-work\staging" -Fix
# Debe corregir automáticamente
```
**Criterio éxito**: Detecta errores, -Fix corrige conservadoramente

---

### T07 - Pipeline Completo (Dry Run)
**Objetivo**: Verificar orquestación end-to-end sin llamar APIs
```powershell
# Dry run bloque 4
.\orchestrator.ps1 -Block "4" -DryRun

# Verificar output:
# - Plan muestra 11 conceptos
# - Dependencias resueltas
# - Orden de ejecución lógico
# - No errores de configuración
```
**Criterio éxito**: Plan generado correctamente, sin errores

---

### T08 - Concurrencia y Rate Limiting Integrado
**Objetivo**: Verificar control concurrencia en ejecución real
```powershell
# Ejecutar con concurrencia 1 y modelo rápido (si disponible)
# O usar mock para simular
# Verificar en logs:
# - "CONCURRENCY_LIMIT" cuando alcanza max
# - Tokens consumidos tracked
# - Backoff aplicado si 429 simulado
```
**Criterio éxito**: Concurrencia respetada, rate limiter consultado antes de cada delegación

---

### T09 - Informe Final
**Objetivo**: Verificar generación report.md
```powershell
# Crear run de prueba con algunos conceptos "done"
# Ejecutar report-generator
.\report-generator.ps1 -RunId "RUN-TEST-..."

# Verificar report.md contiene:
# - Resumen ejecutivo
# - Tabla detalle por concepto
# - MOCs actualizados
# - Fuentes
# - Problemas
# - Consumo cuota
# - Próximos pasos
```
**Criterio éxito**: Informe completo, bien formateado, datos correctos

---

### T10 - Recuperación (Resume)
**Objetivo**: Verificar que resume no repite tareas completadas
```powershell
# 1. Iniciar run, completar 1-2 conceptos
# 2. Interrumpir (Ctrl+C)
# 3. Reanudar con -Resume
# 4. Verificar manifest: tareas completed NO se re-ejecutan
# 5. Verificar logs: "Task X already completed, skipping"
```
**Criterio éxito**: Resume funciona, no trabajo duplicado

---

## Matriz de trazabilidad

| Requisito (Fase 1) | Prueba | Estado |
|-------------------|--------|--------|
| Agentes configurados | T01 | ⬜ |
| Rate limiting NVIDIA | T02 | ⬜ |
| Persistencia + recovery | T03 | ⬜ |
| Análisis bloque + deps | T04 | ⬜ |
| Delegación subagentes | T05 | ⬜ |
| Auditoría determinista | T06 | ⬜ |
| Pipeline end-to-end | T07 | ⬜ |
| Concurrencia controlada | T08 | ⬜ |
| Informe final | T09 | ⬜ |
| Recovery resume | T10 | ⬜ |

---

## Criterios de pase Fase 3

- ✅ Todas las 10 pruebas pasan
- ✅ Sin errores críticos en logs
- ✅ Rate limiter funcional (aunque cuota real desconocida)
- ✅ Subagentes invocables y responden
- ✅ Manifest + recovery probado
- ✅ Dry run genera plan válido para bloque 4

---

## Próximo: Fase 4 - Prueba Piloto

Ver `04-fase4-prueba-piloto.md`
