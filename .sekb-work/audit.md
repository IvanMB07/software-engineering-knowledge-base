# Audit: Qué es arquitectura y qué decisiones incluye

## Resultado global: FAIL

---

## Validación determinista (audit.ps1)

| Check | Resultado | Detalle |
|-------|-----------|---------|
| Tipo válido | PASS | `concept` está en la lista de 15 tipos oficiales |
| Ámbitos | PASS | `[fundamentos]` no vacío, valor válido del vocabulario controlado (33 ámbitos) |
| Estado | PASS | `draft` es uno de los valores válidos (inbox, draft, validated, deprecated) |
| Fuentes | PASS | Tipo `concept` no requiere fuentes obligatorias (solo 9 tipos versionables). Fuentes presentes son opcionales y válidas |
| YAML válido | PASS | Sintaxis correcta, frontmatter único, sin duplicados |

---

## Validaciones LLM

| Validación | Resultado | Evidencia |
|------------|-----------|-----------|
| Nomenclatura archivo | PASS | Archivo: `que-es-arquitectura-y-que-decisiones-incluye.md` — kebab-case descriptivo, sin mayúsculas, sin espacios |
| Ubicación por tipo | PASS | Tipo `concept` → debe integrarse en `02-conocimiento/conceptos/` |
| Duplicados semánticos | PASS | No existe nota en `02-conocimiento/conceptos/` ni `01-mapas/` que cubra "definición general de arquitectura + tipología de decisiones arquitectónicas". Notas relacionadas cubren aspectos específicos (cohesión/acoplamiento, deuda técnica, atributos de calidad, sistemas/componentes) pero no son duplicados |
| Enlaces internos | **FAIL** | 5 enlaces `[[...]]` no resuelven a archivos existentes:<br>1. `[[ADR - Architecture Decision Records]]` (por crear)<br>2. `[[Atributos de Calidad - ISO 25010]]` (por crear)<br>3. `[[Patrones Arquitectónicos]]` (por crear)<br>4. `[[Arquitectura Evolutiva]]` (por crear)<br>5. `[[Conway's Law y Team Topologies]]` (por crear) |
| Relaciones tipo-ámbito | PASS | `concept` + `fundamentos` coherente: la nota define el concepto base de arquitectura, encaja en fundamentos de ingeniería del software |
| MOCs a actualizar | INFO | **MOC - Arquitectura.md** (línea 15): ya referencia `[[Qué es arquitectura y qué decisiones incluye]]` con estado ⬜<br>**MOC - Fundamentos.md**: debería añadir esta nota en su lista de subtemas (actualmente tiene 8 conceptos, falta arquitectura) |
| Calidad frontmatter | PASS | Propiedades en snake_case (`tipo`, `ambitos`, `estado`, `fuentes`), listas YAML válidas, sin propiedades inventadas, fechas ISO no aplicables |

---

## Issues bloqueantes (FAIL)

1. **Enlaces internos rotos (5)**  
   - **Ubicación**: Sección "## Enlaces" (líneas 145-149)  
   - **Problema**: Los 5 wikilinks apuntan a notas que no existen en el vault  
   - **Corrección requerida**:  
     a) Crear las 5 notas referenciadas antes de integrar, **O**  
     b) Eliminar/comentar los enlaces "por crear" y añadirlos cuando existan, **O**  
     c) Cambiar a enlaces externos o referencias textuales si las notas no se crearán pronto

---

## Issues no bloqueantes (WARNING)

*Ninguno*

---

## Resumen para Orchestrator

- **¿Nota lista para integración?** **NO** — Requiere resolver los 5 enlaces internos rotos
- **MOCs a actualizar**:  
  1. `01-mapas/MOC - Arquitectura.md` (ya preparado, cambiar ⬜ → ✅ tras integración)  
  2. `01-mapas/MOC - Fundamentos.md` (añadir en subtemas)
- **Notas relacionadas a enlazar** (cuando existan):  
  - ADR - Architecture Decision Records  
  - Atributos de Calidad - ISO 25010  
  - Patrones Arquitectónicos  
  - Arquitectura Evolutiva  
  - Conway's Law y Team Topologies
- **Ubicación final**: `02-conocimiento/conceptos/que-es-arquitectura-y-que-decisiones-incluye.md`