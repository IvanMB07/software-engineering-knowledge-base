---
tipo: source
ambitos: [fundamentos, arquitectura, calidad]
estado: draft
---

# McCabe 1976 - A Complexity Measure

**Referencia completa**: McCabe, T. J. (1976). *A Complexity Measure*. IEEE Transactions on Software Engineering, SE-2(4), 308–320.

**Autor**: Thomas J. McCabe Sr. (investigador en métricas de software, fundador de McCabe & Associates, creador de la métrica ciclomática).

**Año**: 1976.

**Alcance**: Artículo fundacional que introduce la **complejidad ciclomática (Cyclomatic Complexity, v(G))** como medida cuantitativa de la complejidad de control de un programa, basada en la teoría de grafos.

## Contenido principal

### Definición formal

Para un grafo de flujo de control *G* con *n* nodos, *e* aristas y *p* componentes conexas:

> **v(G) = e − n + 2p**

Equivalentemente, para un grafo conexo (*p=1*):

> **v(G) = e − n + 2 = número de regiones del grafo**

### Interpretación intuitiva

| v(G) | Significado |
|---|---|
| **1** | Secuencia lineal (sin decisiones) |
| **2** | Un `if` simple (dos caminos: then/else) |
| **3** | `if-else if` o `while` simple |
| **N** | Número de **caminos independientes** (base para testing de caminos) |
| **N** | Número mínimo de casos de prueba para **cobertura de ramas** |

### Propiedades clave

1. **Independencia del lenguaje**: Se calcula sobre grafo de flujo de control, no sintaxis
2. **Aditividad**: v(G₁ ∪ G₂) = v(G₁) + v(G₂) − 1 (para módulos compuestos)
3. **Testing**: v(G) = número mínimo de tests para **branch coverage** (cobertura de decisión)
4. **Mantenibilidad**: Correlaciona con esfuerzo de comprensión, modificación, prueba (validado por Curtis et al. 1979/1988)

### Estructuras de control y su contribución

| Estructura | Incremento en v(G) |
|---|---|
| Secuencia | 0 |
| `if` (sin else) | +1 |
| `if-else` | +1 |
| `while`, `for` | +1 |
| `case`/`switch` con *n* casos | +(n−1) |
| `catch` (excepciones) | +1 por bloque |
| `&&`, `||` en condiciones | +1 por operador (decisión compuesta) |
| `goto` | +1 (desaconsejado; crea grafos no estructurados) |

### Umbrales originales (McCabe 1976)

| v(G) | Clasificación | Acción |
|---|---|---|
| **1–10** | **Simple** | Bajo riesgo, mantenible |
| **11–20** | **Moderado** | Riesgo medio, considerar refactor |
| **21–50** | **Complejo** | Alto riesgo, refactor recomendado |
| **> 50** | **Inmanejable** | Crítico, rediseño obligatorio |

> *"Módulos con v(G) > 10 son candidatos a subdivisión. Módulos con v(G) > 50 son esencialmente inprobables."*

### Complejidad ciclomática extendida (McCabe & Watson, 1996)

Ajusta para constructos modernos: `switch` cuenta como 1 (no n−1), excepciones cuentan decisiones implícitas. Base para herramientas modernas (SonarQube, CodeClimate, `lizard`, `radon`).

## Relación con otros estándares

- **Curtis 1988** — Valida empíricamente v(G) como predictor de esfuerzo/defectos
- **ISO/IEC 25010** — *Analysability* usa v(G) como métrica de *complexity*
- **SWEBOK KA "Software Quality"** — *Measurement* cita a McCabe
- **IEEE 1028** — *Reviews* usa v(G) para criterios de inspección
- **DO-178C / ISO 26262** — Exigen v(G) ≤ 10 (o justificación) para código crítico

## Uso en esta biblioteca

- Base teórica para: *Complejidad y gestión de la complejidad*, *Métricas de calidad de código*, *Refactorización*, *Quality Gates en CI*
- Vocabulario: *complejidad ciclomática*, *v(G)*, *grafo de flujo de control*, *cobertura de ramas*, *testing de base de caminos*, *regiones del grafo*
- Umbrales operativos: **CC ≤ 10** (objetivo), **CC > 20** (quality gate bloqueante)