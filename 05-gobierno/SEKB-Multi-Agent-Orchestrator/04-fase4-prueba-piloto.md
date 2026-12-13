---
tipo: concept
ambitos: [calidad, gestion, ia]
estado: draft
---

# Fase 4 - Prueba Piloto: Bloque 4 (Arquitectura) - Subconjunto

## Objetivo
Ejecutar una prueba controlada con un subconjunto pequeño del Bloque 4 (Arquitectura de software) para validar:
- Calidad del contenido generado
- Consumo real de cuota NVIDIA
- Rendimiento y fiabilidad
- Correcta integración en SEKB
- Detección de problemas no vistos en validación sintética

## Alcance de la prueba

### Conceptos seleccionados (3 de 11)
| ID | Título | Tipo | Ámbitos | Prioridad |
|----|--------|------|---------|-----------|
| `arquitectura-que-es` | Qué es arquitectura y qué decisiones incluye | concept | arquitectura, fundamentos | Core |
| `arquitectura-atributos-calidad` | Atributos de calidad y trade-offs | concept | arquitectura, calidad | Core |
| `arquitectura-limites-modulos` | Límites, módulos y dependencias | concept | arquitectura, patrones | Core |

**Justificación**: Son los 3 conceptos base (tipo concept), sin dependencias complejas entre sí, cubren fundamentos del bloque.

### Excluidos de la prueba piloto
- Tipos `architecture`, `pattern`, `decision` (más complejos, requieren fuentes versionables)
- Conceptos con dependencias cruzadas complejas

---

## Preparación

### 1. Verificar prerrequisitos
```powershell
# Rama correcta
git branch
# Debe mostrar: * orquestacionAgentes

# OpenCode funcional
opencode --version
# v2.5.0+

# Modelo NVIDIA disponible
opencode models | Select-String nemotron-3-ultra

# API Key configurada
$env:NVIDIA_API_KEY
# Debe mostrar nvapi-...

# Configuración agents cargada
opencode agent list | Select-String sekb-
# 5 agentes listados
```

### 2. Estado inicial del repositorio
```powershell
# Verificar que conceptos NO existen aún
ls .\02-conocimiento\conceptos\arquitectura-*.md -ErrorAction SilentlyContinue
# Debe devolver nada (o solo los ya existentes de otros bloques)

# Verificar MOC-Arquitectura sin estos enlaces
cat .\01-mapas\MOC-Arquitectura.md | Select-String "Qué es arquitectura|Atributos de calidad|Límites, módulos"
# No debe encontrar coincidencias

# Verificar mapa de cobertura muestra ⬜
cat .\01-mapas\Mapa de cobertura de Ingeniería del Software.md | Select-String "arquitectura-que-es|arquitectura-atributos-calidad|arquitectura-limites-modulos"
# Debe mostrar ⬜
```

### 3. Configuración conservadora para prueba
```yaml
# Editar config/orchestrator.yaml temporalmente
execution:
  max_concurrent_tasks: 1  # Secuencial para monitorear cuota
  max_concepts_per_run: 3
  task_timeout_minutes: 20

rate_limit:
  requests_per_minute: 20  # Conservador
  reserve_for_orchestrator: 0.30
  retry_attempts: 3
```

---

## Ejecución

### Comando de lanzamiento
```powershell
cd "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base"

# Opción A: Ejecutar 3 conceptos con orquestador (recomendado)
$env:SEKB_MODEL = "nvidia/nvidia/nemotron-3-ultra-550b-a55b"
powershell -File .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\orchestrator.ps1 -Block "4" -Concurrency 1 -MaxConcepts 3

# Opción B: Si quieres limitar a los 3 específicos, editar task-coordinator o manifest manualmente
```

### Monitoreo durante ejecución

**Terminal 1: Logs en tiempo real**
```powershell
Get-Content .\.sekb-work\logs\orchestrator.log -Wait -Tail 100
```

**Terminal 2: Rate limit cada 30s**
```powershell
while ($true) { 
    Clear-Host
    .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\rate-limiter.ps1 -ReportStats
    Start-Sleep 30 
}
```

**Terminal 3: Estado manifest (opcional)**
```powershell
while ($true) { 
    Clear-Host
    .\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\state-manager.ps1 -Action status -RunId "RUN-..." | ConvertFrom-Json | Format-List
    Start-Sleep 15 
}
```

---

## Criterios de evaluación

### 1. Calidad del contenido (Manual - revisar notas generadas)

| Concepto | Archivo | Verificaciones |
|----------|---------|----------------|
| Qué es arquitectura | `02-conocimiento/conceptos/arquitectura-que-es.md` | ✅ YAML válido, tipo concept, ámbitos correctos, resumen claro, definición precisa, ejemplo, límites, enlaces SEKB, fuentes |
| Atributos calidad | `02-conocimiento/conceptos/arquitectura-atributos-calidad.md` | ✅ ISO 25010 referenciado, trade-offs explicados, ejemplos, enlaces |
| Límites/módulos | `02-conocimiento/conceptos/arquitectura-limites-modulos.md` | ✅ Acoplamiento/cohesión, principios, ejemplos, enlaces |

**Checklist por nota**:
- [ ] Frontmatter YAML completo y válido
- [ ] `tipo: concept`, `ambitos: [...]` válidos, `estado: draft`
- [ ] Resumen inicial directo (1-2 párrafos)
- [ ] Estructura según plantilla concept.md
- [ ] Ejemplo desarrollado o analogía
- [ ] Sección "Límites y confusiones frecuentes"
- [ ] Enlaces `[[...]]` a notas SEKB existentes (mínimo 3)
- [ ] Fuentes referenciadas en texto + `fuentes:` en YAML (opcional para concept)
- [ ] Mermaid si aplica (arquitectura)
- [ ] Español claro, términos técnicos en inglés

### 2. Pipeline de calidad (Automático - verificar report.md)

| Métrica | Objetivo | Verificación |
|---------|----------|--------------|
| Research completado | 3/3 | `report.md` → Detalle por concepto |
| Write completado | 3/3 | Archivos en staging → conocimiento |
| Audit PASS | 3/3 | `report.md` → Audit ✅ PASS |
| Review score ≥ 85 | 3/3 | `report.md` → Review Score ≥ 85 |
| Correction cycles | 0-1 c/u | `report.md` → Ciclos corrección ≤ 1 |
| Critical defects | 0 | `report.md` → Defectos críticos = 0 |

### 3. Integración SEKB (Automático + Manual)

| Acción | Verificación |
|--------|--------------|
| Notas movidas a `02-conocimiento/conceptos/` | `ls .\02-conocimiento\conceptos\arquitectura-*.md` → 3 archivos |
| MOC-Arquitectura actualizado | `cat .\01-mapas\MOC-Arquitectura.md` → 3 nuevos enlaces ✅ |
| Mapa cobertura actualizado | `cat .\01-mapas\Mapa...md` → 3 conceptos ✅ |
| Git diff limpio | `git diff --stat` → Solo archivos esperados |

### 4. Consumo cuota NVIDIA (Automático)

| Métrica | Límite aceptable | Verificación |
|---------|------------------|--------------|
| Total requests | < 100 | `report.md` → Consumo aproximado |
| Errores 429 | 0 | `report.md` → Errores 429 = 0 |
| Reintentos | < 5 | `report.md` → Reintentos < 5 |
| Max concurrencia usada | 1 | Logs → "Concurrency: 1" |
| Duración total | < 30 min | `report.md` → Duración |

### 5. Fiabilidad y recovery

| Escenario | Prueba | Resultado esperado |
|-----------|--------|-------------------|
| Interrupción (Ctrl+C) en medio | Matar proceso, reanudar `-Resume` | No repite completed, continúa desde siguiente |
| Subagent falla temporal | Simular (desconectar red brevemente) | Retry + backoff, luego éxito |
| Audit FAIL inicial | Forzar error YAML | Writer corrige, Audit PASS final |

---

## Registro de resultados

### Plantilla de reporte piloto

```markdown
# PRUEBA PILOTO - Bloque 4 (Subconjunto 3 conceptos)

**Fecha**: 2026-12-09
**Run ID**: RUN-20261209-XXXXX-bloque4-arquitectura
**Duración**: XX min
**Configuración**: Concurrency=1, RPM=20, Model=Nemotron 3 Ultra

## Resultados por concepto

| Concepto | Research | Write | Audit | Review Score | Corrections | Integrado |
|----------|----------|-------|-------|--------------|-------------|-----------|
| arquitectura-que-es | ✅ | ✅ | ✅ PASS | 92 | 0 | ✅ |
| arquitectura-atributos-calidad | ✅ | ✅ | ✅ PASS | 88 | 1 | ✅ |
| arquitectura-limites-modulos | ✅ | ✅ | ✅ PASS | 90 | 0 | ✅ |

## Calidad contenido (revisión manual)

### arquitectura-que-es.md
- [x] YAML válido
- [x] Resumen claro
- [x] Definición precisa (IEEE 1471, Bass et al.)
- [x] Ejemplo: sistema e-commerce capas
- [x] Límites: vs diseño, vs patrones
- [x] Enlaces: [[Ciclo de vida y proceso de desarrollo]], [[Sistemas, componentes e interfaces]], [[Abstracción, modularidad y separación de responsabilidades]]
- [x] Fuentes: IEEE 1471, ISO 42010, Bass 2021

### arquitectura-atributos-calidad.md
- [x] ISO 25010 referenciado (8 atributos)
- [x] Trade-offs tabla: rendimiento vs mantenibilidad, etc.
- [x] Ejemplo: decisión DB SQL vs NoSQL
- [x] Enlaces: [[ISO-IEC 25010 - Calidad de sistemas y software]], [[Atributos de calidad y restricciones]]

### arquitectura-limites-modulos.md
- [x] Acoplamiento/cohesión definidos
- [x] Principios: SRP, CCP, CRP
- [x] Ejemplo: módulo pagos vs notificaciones
- [x] Enlaces: [[Cohesión y acoplamiento]], [[Patrones de diseño|Patrones de diseño]]

## Integración SEKB
- [x] 3 notas en `02-conocimiento/conceptos/`
- [x] MOC-Arquitectura: 3 enlaces ✅ añadidos
- [x] Mapa cobertura: 3 ✅ actualizados
- [x] Git diff: solo archivos esperados

## Cuota NVIDIA
- Requests totales: XX
- Errores 429: 0
- Reintentos: X
- Tokens aprox: XXK in / XXK out
- Coste estimado: $X.XX

## Problemas detectados
1. **Menor**: Researcher a veces usa fuente secundaria (blog) → marcado en draft
2. **Menor**: Writer omite sección "Visualización" en plantilla → no crítico
3. **OK**: Rate limiter funcionó, sin 429

## Conclusión
- ✅ Pipeline funcional end-to-end
- ✅ Calidad contenido aceptable (scores 88-92)
- ✅ Integración SEKB correcta
- ✅ Cuota controlada (concurrency=1 seguro)
- ⚠️ Ajustar: Researcher priorizar fuentes primarias en prompt
- ⚠️ Ajustar: Writer incluir siempre sección Visualización si aplica

## Decisión: ¿Continuar con bloque 4 completo?
- [ ] SÍ - Configuración validada, escalar a 11 conceptos
- [ ] NO - Requerir ajustes primero (documentar cuáles)
```

---

## Próximos pasos post-piloto

### Si PILOTO EXITOSO (✅)
1. **Restaurar configuración normal**: Concurrency=3, RPM=40 en `orchestrator.yaml`
2. **Ejecutar bloque 4 completo** (11 conceptos):
   ```powershell
   powershell -File ...\orchestrator.ps1 -Block "4" -Concurrency 3
   ```
3. **Monitorear** primera ejecución completa (puede tardar 1-2 horas)
4. **Validar** informe final y autorizar PR

### Si PILOTO CON PROBLEMAS MENORES (⚠️)
1. **Documentar ajustes** en prompts/config
2. **Actualizar**:
   - `sekb-researcher.json` system prompt → priorizar fuentes primarias
   - `sekb-writer.json` system prompt → recordar secciones opcionales
   - `quality.yaml` → ajustar pesos si necesario
3. **Re-ejecutar piloto** con ajustes
4. **Luego** bloque completo

### Si PILOTO FALLIDO (❌)
1. **Analizar logs** y `report.md` detalladamente
2. **Identificar causa raíz**: Rate limit, calidad, integración, bugs scripts
3. **Corregir** en Fase 2 (scripts, configs, agents)
4. **Re-validar** Fase 3 (suite pruebas)
5. **Repetir piloto**

---

## Checklist de cierre Fase 4

- [ ] 3 conceptos generados y integrados
- [ ] Scores review ≥ 85 todos
- [ ] Audit PASS todos
- [ ] 0 defectos críticos
- [ ] MOCs y mapa cobertura actualizados
- [ ] Git diff limpio y esperado
- [ ] Cuota NVIDIA dentro de límites (0 errores 429)
- [ ] Recovery probado (opcional: interrumpir y reanudar)
- [ ] Decisión documentada: ¿Escalar a bloque completo?
- [ ] Lecciones aprendidas documentadas
