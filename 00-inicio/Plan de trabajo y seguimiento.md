---
tipo: map
ambitos: [gestion, planificacion]
estado: draft
fuentes: []
---

# Plan de trabajo y seguimiento — Biblioteca de Ingeniería de Software

> **Propósito**: Registro vivo del estado de los bloques, próximos pasos y prompts listos para copiar/pegar en nuevas sesiones.
> **Actualizar**: Al completar cada hito, marcar checklist y rotar "Siguiente paso".

---

## ✅ Checklist de bloques

| Bloque | Tema | Estado | Notas | MOC | Mapa cobertura | Auditoría |
|---|---|---|---:|:---:|:---:|:---:|
| **1** | Fundamentos de Ingeniería del Software | ✅ **COMPLETO** | 8/8 | ✅ | ✅ | ✅ 0 warnings |
| **2** | Problemas, Requisitos y Producto | ✅ **COMPLETO** | 9/9 | ✅ | ✅ | ✅ 0 warnings |
| **3** | Diseño y Construcción de Software | ⬜ Pendiente | 0/10 | ⬜ | ⬜ | — |
| **4** | Arquitectura de Software | ⬜ Pendiente | 0/10 | ⬜ | ⬜ | — |
| **5** | Datos y Persistencia | ⬜ Pendiente | 0/8 | ⬜ | ⬜ | — |
| **6** | Verificación, Pruebas y Calidad | ⬜ Pendiente | 0/10 | ⬜ | ⬜ | — |
| **7** | Seguridad, Privacidad y Confianza | ⬜ Pendiente | 0/8 | ⬜ | ⬜ | — |
| **8** | Entrega, Operación y Evolución | ⬜ Pendiente | 0/9 | ⬜ | ⬜ | — |
| **9** | Procesos, Equipo y Gestión | ⬜ Pendiente | 0/8 | ⬜ | ⬜ | — |
| **10** | Tecnologías y Herramientas | ⬜ Pendiente | 0/6 | ⬜ | ⬜ | — |

**Área transversal (fuera de la secuencia de bloques):** IA aplicada a la Ingeniería del Software — MOC creado y enlazado; 0 notas de conocimiento creadas. Desarrollo de contenidos pendiente.

**Leyenda**: ✅ = Hecho y auditado | 🔄 = En progreso | ⬜ = Pendiente | ⚠️ = Con incidencias

---

## 🎯 Siguiente paso

> **Iniciar Bloque 3 — Diseño y Construcción de Software**: crear 10 notas (4 `concept`, 3 `practice`, 1 `pattern`, 1 `principle`, 1 `procedure`), MOC - Diseño y Construcción, actualizar Mapa de cobertura, y cross-linking con Bloques 1-2.

---

## 📋 Prompts para sesiones de desarrollo — Bloque 3

### Contexto compartido
- **Mapa de cobertura Bloque 3** (10 subtemas, ver `01-mapas/Mapa de cobertura...md` sección 3)
- **MOCs existentes**: `MOC - Diseño y Construcción` (vacío), `MOC - Fundamentos`, `MOC - Requisitos`, `MOC - Arquitectura`
- **Convenciones obligatorias** (evitar regresiones):
  - Frontmatter completo: `tipo`, `ambitos` (array YAML con `diseño`), `estado: draft`, `fuentes` (≥3, títulos exactos a `03-fuentes/`)
  - `diseño` con tilde (nunca `diseno`)
  - Estructura homogénea: Resumen → Contexto → Explicación → Ejemplo → Trade-offs → Mermaid → Idea clave → **Enlaces**
  - Enlaces obligatorios: `[[MOC - Diseño y Construcción]]`, `[[MOC - Fundamentos]]`, `[[MOC - Requisitos]]`, prev/next, transversales a Bloques 1-2
  - Mermaid probado en Obsidian
  - Tipos según Mapa: `concept` (1,2,3,6,9), `practice` (4,7,9), `pattern` (8), `principle` (10), `procedure` (5)

### Fuentes a crear ANTES/ DURANTE (si no existen en `03-fuentes/`)
- `Gamma et al. - Design Patterns (1994).md` (source, [patrones, arquitectura])
- `Martin - Clean Architecture (2017).md` (source, [arquitectura, diseño])
- `Fowler - Patterns of Enterprise Application Architecture (2002).md` (source, [patrones, arquitectura])
- `Evans - Domain-Driven Design (2003).md` (source, [diseño, arquitectura])
- `ISO-IEC 25010` (ya existe), `SWEBOK` (ya existe)

---

### 🟦 SESIÓN A — Bloque 3 Parte 1 (5 notas: subtemas 1-5)

**Objetivo**: Crear 5 notas + fuentes necesarias. Al final: `audit.ps1` → 0 warnings en estas 5 notas.

| # | Subtema | Tipo | Carpeta destino |
|---|---|---|---|
| 1 | Modelado y diseño de software | `concept` | `02-conocimiento/conceptos/` |
| 2 | Diseño orientado a objetos y otros paradigmas | `concept` | `02-conocimiento/conceptos/` |
| 3 | API y contratos | `concept` | `02-conocimiento/conceptos/` |
| 4 | Manejo de errores | `practice` | `02-conocimiento/practices/` |
| 5 | Estado y concurrencia | `concept` | `02-conocimiento/conceptos/` |

**Enlaces cross-block obligatorios en estas notas**:
- #1 → `[[Ciclo de vida y proceso de desarrollo]]`, `[[Abstracción, modularidad y separación de responsabilidades]]`, `[[Sistemas, componentes e interfaces]]`
- #2 → `[[Abstracción, modularidad y separación de responsabilidades]]`, `[[Cohesión y acoplamiento]]`, `[[Sistemas, componentes e interfaces]]`
- #3 → `[[Sistemas, componentes e interfaces]]`, `[[Abstracción, modularidad y separación de responsabilidades]]`, `[[Comunicación síncrona y asíncrona]]` (futuro B4)
- #4 → `[[Complejidad y gestión de la complejidad]]`, `[[Cohesión y acoplamiento]]`, `[[Validación de requisitos]]`
- #5 → `[[Sistemas, componentes e interfaces]]`, `[[Complejidad y gestión de la complejidad]]`, `[[Arquitectura evolutiva y fitness functions]]` (futuro)

**Recíprocos en Bloques 1-2 (añadir en sección Enlaces)**:
- `Abstracción, modularidad y SoC` → `[[Modelado y diseño de software]]`, `[[Diseño orientado a objetos...]]`
- `Cohesión y acoplamiento` → `[[Diseño orientado a objetos...]]`, `[[Estado y concurrencia]]`
- `Sistemas, componentes e interfaces` → `[[API y contratos]]`, `[[Manejo de errores]]`
- `Complejidad y gestión...` → `[[Manejo de errores]]`, `[[Estado y concurrencia]]`
- `Validación de requisitos` → `[[Manejo de errores]]`

---

### 🟨 SESIÓN B — Bloque 3 Parte 2 (5 notas + MOC + Mapa cobertura)

**Objetivo**: Crear 5 notas restantes + `MOC - Diseño y Construcción` + actualizar Mapa de cobertura Bloque 3. Al final: `audit.ps1` → 0 warnings en 5 notas + MOC + Mapa.

| # | Subtema | Tipo | Carpeta destino |
|---|---|---|---|
| 6 | Inmutabilidad | `principle` | `02-conocimiento/conceptos/` |
| 7 | Patrones de diseño | `pattern` | `02-conocimiento/patterns/` |
| 8 | Principios de diseño | `principle` | `02-conocimiento/conceptos/` |
| 9 | Legibilidad y mantenibilidad del código | `practice` | `02-conocimiento/practices/` |
| 10 | Refactorización | `practice` | `02-conocimiento/practices/` |

**Fuentes a crear en esta sesión**:
- `Gamma et al. - Design Patterns (1994).md`
- `Martin - Clean Architecture (2017).md`
- `Fowler - PoEAA (2002).md`
- `Evans - DDD (2003).md`

**Tareas adicionales (solo Sesión B)**:
1. Crear `01-mapas/MOC - Diseño y Construcción.md` con 10 enlaces ✅
2. Actualizar `Mapa de cobertura` sección 3: cambiar ⬜ a ✅ con enlaces `[[Nota]]` y tipos correctos
3. Cross-linking recíproco Bloques 1-2 (completar los de notas 6-10)
4. Enlace `MOC - Diseño y Construcción` → `[[MOC - Arquitectura]]` y `[[MOC - Requisitos]]`

**Enlaces cross-block obligatorios (notas 6-10)**:
- #6 → `[[Abstracción, modularidad y SoC]]`, `[[Cohesión y acoplamiento]]`, `[[Estado y concurrencia]]`
- #7 → `[[Abstracción, modularidad y SoC]]`, `[[Cohesión y acoplamiento]]`, `[[Principios de diseño]]`
- #8 → `[[Abstracción, modularidad y SoC]]`, `[[Cohesión y acoplamiento]]`, `[[Patrones de diseño]]`
- #9 → `[[Cohesión y acoplamiento]]`, `[[Complejidad y gestión...]]`, `[[Refactorización]]`
- #10 → `[[Deuda técnica]]`, `[[Complejidad y gestión...]]`, `[[Cohesión y acoplamiento]]`, `[[Evolución y mantenimiento]]`

**Recíprocos en Bloques 1-2 (añadir en sección Enlaces)**:
- `Abstracción, modularidad y SoC` → `[[Inmutabilidad]]`, `[[Patrones de diseño]]`, `[[Principios de diseño]]`
- `Cohesión y acoplamiento` → `[[Inmutabilidad]]`, `[[Patrones de diseño]]`, `[[Principios de diseño]]`, `[[Legibilidad...]]`, `[[Refactorización]]`
- `Deuda técnica` → `[[Refactorización]]`
- `Complejidad y gestión...` → `[[Legibilidad...]]`, `[[Refactorización]]`
- `Evolución y mantenimiento` → `[[Refactorización]]`

---

## 🔍 Prompt para sesión AUDITORA / CORRECTORA (post-desarrollo Bloque 3)

> **Ejecutar tras Sesiones A + B (o en sesión dedicada)**. Objetivo: validación integral Bloque 3 igual que Bloques 1-2.

### Checklist auditoría Bloque 3

#### 1. Integridad del grafo (enlaces)
- [ ] MOC - Diseño y Construcción tiene 10 enlaces `[[Nota]]` ✅
- [ ] Cada nota tiene `[[MOC - Diseño y Construcción]]` en Enlaces
- [ ] Enlaces prev/next coherentes (1→2→3→4→5→6→7→8→9→10)
- [ ] Cross-links Bloque 3 ↔ Bloques 1-2 bidireccionales (ver tablas arriba)
- [ ] Mapa de cobertura sección 3: 10/10 ✅ con enlaces y tipos correctos
- [ ] MOC - Ingeniería del Software lista MOC - Diseño y Construcción

#### 2. Coherencia del bloque
- [ ] Progresión lógica narrativa (Modelado → OO/Paradigmas → API → Errores → Estado → Inmutabilidad → Patrones → Principios → Legibilidad → Refactor)
- [ ] Terminología consistente (API, contrato, patrón, principio, refactor, inmutabilidad, concurrencia)
- [ ] Profundidad homogénea (estructura estándar + Mermaid en todas)
- [ ] Tipos correctos: 1,2,3,5,9,10 = `concept` | 4,9,10 = `practice` | 7 = `pattern` | 6,8 = `principle`

#### 3. Metadatos y gobernanza
- [ ] `audit.ps1` → 0 warnings en 10 notas + MOC + Mapa
- [ ] Frontmatter completo en 10/10 (`tipo`, `ambitos` con `diseño`, `estado`, `fuentes` ≥3)
- [ ] Fuentes citadas existen en `03-fuentes/` (títulos idénticos a wiki-links)
- [ ] `ambitos` array YAML multilínea (pasa script auditoría)
- [ ] `diseño` con tilde en todos los archivos

#### 4. Calidad de contenido
- [ ] Mermaid renderiza en Obsidian en 10/10 notas
- [ ] Ejemplos concretos (caso facturación/e-commerce/PYMEs)
- [   ] Trade-offs tabla en cada nota
- [ ] Confusiones frecuentes tabla en cada nota
- [ ] Idea clave una frase contundente
- [ ] Sin duplicación de contenido entre notas

#### 5. Cross-linking completado
- [ ] Bloque 1: 7 notas actualizadas con enlaces a Bloque 3
- [ ] Bloque 2: 9 notas actualizadas con enlaces a Bloque 3
- [ ] Navegación circular funciona: MOC1 → nota1 → nota3 → MOC3 → nota1 → MOC1

---

### Comando rápido auditoría
```powershell
cd "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base"
powershell -ExecutionPolicy Bypass -File .\07-auditoria\audit.ps1
```


## 💡 Idea futura — SEKB Web

Explorar, cuando la biblioteca esté consolidada, una versión web de consulta que permita recorrer el conocimiento mediante un grafo interactivo, mapas temáticos y búsqueda. La biblioteca Markdown seguirá siendo la fuente de información y Obsidian continuará como entorno de edición; la web sería una forma adicional de visualizar y consultar el mismo contenido.

Es una idea por evaluar, no un compromiso ni una prioridad del desarrollo actual. Antes de plantearla, revisar herramientas existentes y comprobar qué valor diferencial tendría para esta biblioteca.

Referencias iniciales:
- [Quartz](https://quartz.jzhao.xyz/) — publicación web de notas Markdown con enlaces, búsqueda y grafo.
- [Nodum](https://nodum.md/) — base de conocimiento web con Markdown, backlinks y grafo interactivo.
- [WebObsidian](https://github.com/xnohat/webobsidian) — alternativa web autoalojada compatible con bóvedas de Obsidian.

---

## 📝 Historial de actualizaciones

| Fecha | Acción | Responsable |
|---|---|---|
| 2026-12-09 | Bloques 1 y 2 completados y auditados (0 warnings). Cross-linking B1↔B2 hecho. Plan creado. | — |
| | Inicio Bloque 3 (Sesión A) | |
| | Fin Bloque 3 (Sesión B + Auditoría) | |
| | Inicio Bloque 4 | |

---

> **Nota para siguiente actualización**: Al completar Bloque 3, marcar ✅ en checklist, rotar "Siguiente paso" a Bloque 4, y reemplazar prompts Sesiones A/B/Auditora por los del Bloque 4 (basados en Mapa de cobertura sección 4).