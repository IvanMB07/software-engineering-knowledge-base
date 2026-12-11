---
tipo: concept
ambitos: [ia, gestion, arquitectura]
estado: draft
---

# Guía de Uso - SEKB Multi-Agent Orchestrator

> **Implementación heredada (PowerShell).** Este script es independiente del flujo actual de delegación nativa de OpenCode. Invoca agentes mediante `opencode run --agent` y procesa una tarea por iteración, de forma secuencial. No implementa una fase independiente `finalaudit` ni ofrece concurrencia real. Para el flujo nativo, utiliza `.opencode/agents/sekb-orchestrator.json` y el esquema de trazabilidad. Esta guía describe únicamente cómo ejecutar la implementación heredada.

## Inicio rápido (solo implementación PowerShell heredada)

### Prerrequisitos
1. OpenCode v2.5.0+ instalado y configurado
2. Proveedor NVIDIA configurado con API key válida
3. Repositorio SEKB clonado y en rama `orquestacionAgentes`
4. Variable de entorno `NVIDIA_API_KEY` configurada

### Uso básico

```bash
# Desde la raíz del repositorio SEKB
cd "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base"

# Desarrollar bloque 4 (Arquitectura) - EJECUCIÓN COMPLETA
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4"

# O con modelo personalizado
$env:SEKB_MODEL = "nvidia/nvidia/nemotron-3-ultra-550b-a55b"
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4" -Concurrency 3
```

### Parámetros principales

| Parámetro | Descripción | Default |
|-----------|-------------|---------|
| `-Block` | Número de bloque (1-10 del mapa de cobertura) | **Requerido** |
| `-Model` | Modelo OpenCode a usar | `nvidia/nvidia/nemotron-3-ultra-550b-a55b` |
| `-Concurrency` | Paralelismo | No implementado; el bucle procesa tareas secuencialmente |
| `-MaxConcepts` | Límite de conceptos por ejecución | 15 |
| `-WorkDir` | Directorio de trabajo operativo | `.\.sekb-work` |
| `-DryRun` | Solo muestra plan, no ejecuta | false |
| `-Resume` | Reanuda ejecución interrumpida | false |
| `-RunId` | ID de ejecución a reanudar | - |

## Ejemplos de uso

### 1. Ejecución estándar (bloque 4 - Arquitectura; secuencial)
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4"
```

### 2. Vista previa (dry run) - ver plan sin ejecutar
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4" -DryRun
```

### 3. Reanudar ejecución interrumpida
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4" -Resume -RunId "RUN-20261209-143000-bloque4-arquitectura"
```

### 4. Cambiar modelo (ej. usar Gemini en lugar de Nemotron)
```powershell
$env:SEKB_MODEL = "google/gemini-3.5-pro"
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4"
```

### 5. Ajustar concurrencia (si cuota NVIDIA es baja)
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4" -Concurrency 1
```

## Flujo de ejecución heredado

Al ejecutar `orchestrator.ps1 -Block "4"`:

1. **Análisis**: Lee mapa de cobertura → identifica 11 conceptos ⬜ pendientes
2. **Planificación**: Crea RUN-ID y `manifest.json`, resuelve dependencias
3. **Ejecución paralela** (máx 3 concurrentes):
   - Para cada concepto: Research → Write → Audit → Review → [Corrección]
4. **Integración**: Mueve staging → 02-conocimiento/, actualiza MOCs y mapa cobertura
5. **Reporte**: Genera report.md con resultados verificables

## Monitoreo y control

### Ver estado de rate limiting NVIDIA
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\rate-limiter.ps1 -ReportStats
```

### Ver estado de ejecución actual
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\state-manager.ps1 -Action status -RunId "RUN-20261209-143000-bloque4-arquitectura"
```

### Ver logs en tiempo real
```powershell
Get-Content .\.sekb-work\logs\orchestrator.log -Wait -Tail 50
```

## Generar informe manualmente
```powershell
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\report-generator.ps1 -RunId "RUN-20261209-143000-bloque4-arquitectura"
```

## Estructura de archivos operativos

```
.sekb-work/
├── config/                 # Configuración del sistema
├── runs/
│   └── RUN-20261209-143000-bloque4-arquitectura/
│       ├── manifest.json   # Estado completo de la ejecución
│       ├── tasks/
│       │   └── arquitectura-que-es/
│       │       ├── research.md
│       │       ├── draft.md (en staging)
│       │       ├── review.md
│       │       ├── audit.md
│       │       └── final.md
│       ├── results/
│       └── report.md       # Informe final
├── staging/                # Staging global de esta implementación heredada
│   └── arquitectura-que-es.md
├── state/
│   ├── rate-limit.json     # Token bucket NVIDIA
│   └── last-run.yaml
└── logs/
    └── orchestrator.log
```

## Interpretación del informe final

El `report.md` incluye:

- **Resumen ejecutivo**: conceptos detectados, desarrollados, fallidos
- **Detalle por concepto**: tipo, estado, score review (0-100), audit PASS/FAIL, ciclos corrección
- **MOCs actualizados**: qué mapas temáticos se modificaron
- **Fuentes utilizadas**: lista consolidada de todas las fuentes
- **Problemas encontrados**: defectos críticos, advertencias, pendientes
- **Consumo cuota NVIDIA**: requests, errores 429, reintentos, backoff
- **Próximos pasos**: acciones recomendadas

## Solución de problemas comunes

### Error: "Rate limited" / HTTP 429
```powershell
# Reducir concurrencia
powershell -File ...\orchestrator.ps1 -Block "4" -Concurrency 1

# Ver estado rate limit
powershell -File ...\rate-limiter.ps1 -ReportStats
```

### Error: "Subagent failed" / timeout
- Revisar logs: `Get-Content .\.sekb-work\logs\orchestrator.log -Tail 100`
- Verificar conectividad a `https://integrate.api.nvidia.com/v1`
- Aumentar timeout en configuración si notas son muy complejas

### Ejecución interrumpida (Ctrl+C, reinicio, etc.)
```powershell
# Reanudar desde último estado
powershell -File ...\orchestrator.ps1 -Block "4" -Resume -RunId "RUN-XXXXXX"
# El sistema NO repite tareas ya completadas (status=done en manifest)
```

### Notas no integradas / MOCs no actualizados
- Verificar permisos de escritura en `02-conocimiento/` y `01-mapas/`
- Ejecutar auditoría manual: `.\07-auditoria\audit.ps1 -Fix`
- Revisar `report.md` para ver qué falló

## Configuración avanzada

Editar archivos en `.05-gobierno/SEKB-Multi-Agent-Orchestrator/config/`:

| Archivo | Qué controla |
|---------|--------------|
| `orchestrator.yaml` | Parámetros generales de ejecución |
| `quality.yaml` | Rúbrica, umbrales, defectos críticos |
| `rate-limit.yaml` | Token bucket, retry, backoff NVIDIA |
| `agents.yaml` | Configuración de agentes y plantillas de prompt |

## Cambiar modelo por defecto

Opción 1: Variable de entorno (recomendado, no modifica archivos)
```powershell
$env:SEKB_MODEL = "google/gemini-3.5-pro"
```

Opción 2: Editar `orchestrator.yaml`
```yaml
system:
  default_model: "google/gemini-3.5-pro"
```

## Buenas prácticas

1. **Siempre dry-run primero** para validar plan
2. **Empieza con concurrencia baja** (1-2) si no conoces tu cuota NVIDIA
3. **Revisa el informe final** antes de autorizar PR
4. **No modifiques plantillas ni gobernanza** desde el orchestrator
5. **Usa `-Resume`** tras interrupciones, no reinicies desde cero
6. **Monitoriza rate-limiter** durante ejecuciones largas

## Soporte y debugging

- Logs detallados: `.sekb-work/logs/orchestrator.log`
- Estado persistente: `.sekb-work/runs/RUN-*/manifest.yaml`
- Rate limit: `.sekb-work/state/rate-limit.json`
- Configuración activa: `.opencode/agents/sekb-*.json`