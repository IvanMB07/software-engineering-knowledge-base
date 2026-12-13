---
tipo: concept
ambitos: [arquitectura, ia, gestion]
estado: draft
---

# Diagnóstico Fase 0 - SEKB Multi-Agent Orchestrator

## 1. Inspección del repositorio SEKB

### Estructura documental confirmada
- **15 tipologías aprobadas**: concept, principle, pattern, practice, methodology, architecture, technology, tool, standard, procedure, configuration, case-study, decision, map, source
- **15 plantillas oficiales** en `04-plantillas/` (una por tipo)
- **Modelo de metadatos YAML** con propiedades comunes (tipo, ambitos, estado, fuentes, revisado) y específicas por tipo
- **Vocabulario controlado**: 33 ámbitos definidos
- **Estados**: inbox, draft, validated, deprecated
- **Arquitectura de carpetas**: 00-inicio, 01-mapas, 02-conocimiento, 03-fuentes, 04-plantillas, 05-gobierno, 06-ia, 07-auditoria
- **MOCs temáticos**: 10 MOCs principales + mapa de cobertura general
- **Relaciones internas**: Enlaces wiki-style `[[nota]]` y referencias en MOCs
- **Documentación de funcionamiento**: `06-ia/Instrucciones compartidas para IA.md`, `Flujo de creación de notas.md`, `Reglas de clasificación.md`

### Bloques de conocimiento (Mapa de cobertura)
10 bloques definidos, **Bloque 4 (Arquitectura)** tiene 11 conceptos pendientes:
- Qué es arquitectura y qué decisiones incluye (concept)
- Atributos de calidad y trade-offs (concept)
- Límites, módulos y dependencias (concept)
- Arquitecturas en capas, hexagonal y limpia (architecture)
- Monolitos y sistemas distribuidos (architecture)
- Microservicios (architecture)
- Comunicación síncrona y asíncrona (pattern)
- Eventos y mensajería (pattern)
- Resiliencia y tolerancia a fallos (architecture)
- Decisiones arquitectónicas y ADR (decision)

### Validación existente
Script `audit.ps1` que verifica:
- Tipo válido (15 tipos)
- Ámbitos no vacíos (excepto plantillas)
- Estado válido (inbox/draft/validated/deprecated)
- Fuentes obligatorias para 9 tipos versionables
- Corrección automática conservadora con `-Fix`

---

## 2. OpenCode v2.5.0 - Capacidades confirmadas

### Configuración global (`~/.config/opencode/opencode.json`)
```json
{
  "provider": {
    "nvidia": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "NVIDIA",
      "options": {
        "baseURL": "https://integrate.api.nvidia.com/v1",
        "apiKey": "nvapi-..."  // En environment variable
      },
      "models": {
        "nvidia/nemotron-3-ultra-550b-a55b": {
          "name": "nvidia/nemotron-3-ultra-550b-a55b"
        }
      }
    }
  },
  "agents": {
    "build": { "model": "nvidia/nvidia/nemotron-3-ultra-550b-a55b", "mode": "primary", ... },
    "plan": { "model": "nvidia/nvidia/nemotron-3-ultra-550b-a55b", "mode": "primary", "permissions": { "allow": ["reviewer", "explore" subagents] } },
    "reviewer": { "model": "google/gemini-3.5-flash-lite", "mode": "subagent", ... },
    "explore": { "model": "groq/openai/gpt-oss-20b", "mode": "subagent", "steps": 6, ... },
    "quick": { "model": "google/gemini-3.5-flash-lite", "mode": "primary", ... }
  },
  "model": "nvidia/nvidia/nemotron-3-ultra-550b-a55b",
  "default_agent": "build"
}
```

### Capacidades de subagentes (ver agente `plan`)
- **Modo `subagent`**: Ejecución aislada con contexto propio
- **Herencia de modelo**: No automática - cada agente define su `model` explícitamente
- **Delegación**: Agente `plan` puede invocar `reviewer` y `explore` como subagentes
- **Permisos granulares**: Por recurso y acción (edit, shell, subagent)
- **Steps limit**: Agente `explore` limitado a 6 pasos
- **System prompts**: Configurables por agente

### Limitaciones identificadas
1. **No hay herencia automática de modelo** - cada subagente debe declarar su modelo
2. **No hay control de cuota nativo** - no hay rate limiting, retry, backoff configurables
3. **No hay persistencia de estado entre ejecuciones** - cada sesión es independiente
4. **No hay coordinación multiagente nativa** - requiere implementación propia
5. **Concurrencia**: Un agente `primary` puede lanzar subagentes, pero no hay pool nativo
6. **Modelo NVIDIA**: `nvidia/nvidia/nemotron-3-ultra-550b-a55b` (identificador exacto confirmado)
7. **Endpoint**: `https://integrate.api.nvidia.com/v1` (OpenAI-compatible)
8. **Cuota**: No verificable vía API - asumir 40 RPM como referencia documentada, implementar control conservador

---

## 3. Decisiones técnicas propuestas

### Arquitectura del SEKB Multi-Agent Orchestrator

#### Agentes a crear (configuración local al proyecto `.opencode/agents/`)

| Agente | Rol | Modelo | Modo | Permisos clave |
|--------|-----|--------|------|----------------|
| `sekb-orchestrator` | Principal - Planifica, coordena, integra | NVIDIA Nemotron 3 Ultra (heredado) | primary | read, write (staging), subagent delegation, git (read) |
| `sekb-researcher` | Investigación técnica con fuentes | NVIDIA Nemotron 3 Ultra | subagent | read, web search, no write |
| `sekb-writer` | Redacción de notas en staging | NVIDIA Nemotron 3 Ultra | subagent | write (staging only), read templates |
| `sekb-reviewer` | Revisión técnica independiente | NVIDIA Nemotron 3 Ultra | subagent | read only |
| `sekb-auditor` | Validación estructural determinista | N/A (script + LLM) | subagent | read, shell (audit.ps1) |

#### Control de cuota NVIDIA (implementación propia)
- **Token bucket** local en `.sekb-work/state/rate-limit.json`
- **Concurrencia configurable**: Default 3, ajustable
- **Reintentos**: 3 con backoff exponencial (1s, 2s, 4s)
- **Reducción automática** de concurrencia ante 429 repetidos
- **Reserva**: 20% capacidad para Orchestrator

#### Persistencia operativa (`.sekb-work/`)
```
.sekb-work/
├── config/
│   ├── orchestrator.yaml      # Configuración del sistema
│   ├── agents.yaml            # Definición de agentes y permisos
│   ├── quality.yaml           # Rúbrica, umbrales, ciclos máx
│   └── rate-limit.yaml        # Configuración de cuota NVIDIA
├── runs/
│   └── RUN-{timestamp}-{block}/
│       ├── manifest.yaml      # Bloque, conceptos, dependencias
│       ├── tasks/             # Una subcarpeta por concepto
│       │   └── {concept-id}/
│       │       ├── task.yaml
│       │       ├── research.md
│       │       ├── draft.md
│       │       ├── review.md
│       │       ├── audit.md
│       │       └── final.md
│       ├── results/
│       └── report.md
├── staging/                   # Notas pendientes de integración
│   └── {concept-id}.md
├── state/
│   ├── rate-limit.json        # Token bucket estado actual
│   └── last-run.yaml          # Para recuperación
└── logs/
    └── orchestrator.log
```

#### Integración con SEKB
- **Staging area**: Writers escriben en `.sekb-work/staging/`
- **Orchestrator integra**: Mueve a `02-conocimiento/{tipo}/` tras validación completa
- **MOCs**: Solo Orchestrator actualiza MOCs (evita conflictos)
- **No modifica**: Plantillas, taxonomía, vocabulario, arquitectura general

#### Pipeline de calidad obligatorio
```
Research → Write → Structural Validation (audit.ps1) → Independent Review → 
Correction (max 3 cycles) → Document Audit → Integration → MOC Update → Final Report
```

---

## 4. Viabilidad y riesgos

### ✅ Viable con OpenCode nativo
- Configuración de agentes en `.opencode/agents/` (project-local)
- Subagentes con `mode: subagent` y system prompts específicos
- Permisos granulares por agente
- Ejecución paralela via delegación múltiple
- Scripts de validación existentes (`audit.ps1`)

### ⚠️ Requiere implementación propia
- **Orquestación**: State machine, task queue, dependency graph
- **Rate limiting**: Token bucket + HTTP 429 handling
- **Persistencia**: File-based en `.sekb-work/`
- **Recuperación**: Manifest-based resume logic
- **Quality pipeline**: Coordination logic entre agentes

### ❌ No viable / Requiere workaround
- Herencia automática de modelo → **Solución**: Variable de entorno `SEKB_MODEL` leída por configuración
- Rate limiting nativo → **Solución**: Wrapper local + retry logic en Orchestrator
- Contexto compartido eficiente → **Solución**: Context passing explícito (task briefs)

---

## 5. Próximos pasos - Fase 1

1. **Crear especificación técnica** (`01-fase1-especificacion.md`)
2. **Definir configuración de agentes** (`.opencode/agents/sekb-*.json`)
3. **Implementar Orchestrator** (script + agent config)
4. **Crear utilidades**: Rate limiter, state manager, task coordinator
5. **Validar con prueba piloto** (Bloque 4 - Arquitectura, 2-3 conceptos)

---

**Conclusión**: La arquitectura es **técnicamente viable** usando capacidades nativas de OpenCode v2.5.0. Requiere implementar la capa de orquestación, control de cuota y persistencia como lógica de aplicación (scripts + configuración), no como infraestructura externa.
