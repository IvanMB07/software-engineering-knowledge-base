---
tipo: source
ambitos: [fundamentos, arquitectura, calidad, gestion]
estado: draft
---

# Curtis 1988 - Complexity Metrics

**Referencia completa**: Curtis, B., Sheppard, S. B., Milliman, P., Borst, M. A., & Love, T. (1988). *Measuring the Psychological Complexity of Software Maintenance Tasks with Halstead and McCabe Metrics*. IEEE Transactions on Software Engineering, 14(3), 372–387. (También: Curtis, B. et al. (1979). *Measuring Software Complexity*. En *Proceedings of the 4th International Conference on Software Engineering*, 162–170.)

**Autores**: Bill Curtis (investigador en métricas de software, psicología de la programación, CMMI), S. B. Sheppard, P. Milliman, M. A. Borst, T. Love.

**Año**: 1988 (trabajo base 1979).

**Alcance**: Estudio empírico que valida métricas de complejidad (Halstead, McCabe) como predictores de **esfuerzo de mantenimiento**, **dificultad de comprensión** y **propensión a defectos**. Conecta métricas estructurales con carga cognitiva humana.

## Contenido principal

### Pregunta de investigación

> ¿Las métricas de complejidad estáticas (código) correlacionan con la **complejidad psicológica** (esfuerzo mental real de programadores)?

### Métricas evaluadas

| Métrica | Autor | Qué mide | Hallazgo clave |
|---|---|---|---|
| **Complejidad ciclomática (v(G))** | McCabe 1976 | Rutas de control independientes en grafo de flujo | Correlación fuerte con esfuerzo de mantenimiento y defectos |
| **Métricas de Halstead** (N, V, D, E) | Halstead 1977 | Operadores/operandos únicos y totales, volumen, dificultad, esfuerzo | Volumen (V) y Esfuerzo (E) correlacionan con tiempo de comprensión |
| **Líneas de código (LOC)** | — | Tamaño físico | Correlación moderada; peor predictor que ciclomática |
| **Profundidad de anidamiento** | — | Niveles de `if/while/for` anidados | Predictor significativo de errores de lógica |

### Resultados empíricos (estudio con 62 programadores, 6 programas)

| Variable dependiente | Mejor predictor (R²) | Significación |
|---|---|---|
| **Tiempo de mantenimiento** | Ciclomática + Halstead Volume | R² = 0.68 |
| **Dificultad subjetiva (1-7)** | Ciclomática | R² = 0.54 |
| **Número de errores introducidos** | Ciclomática + Halstead Difficulty | R² = 0.47 |
| **Tiempo de comprensión** | Halstead Volume + Ciclomática | R² = 0.61 |

> **Conclusión**: La complejidad ciclomática es el **mejor predictor individual** de esfuerzo de mantenimiento y defectos. Combinar métricas estructurales + de Halstead mejora predicción.

### Umbrales propuestos (basados en distribución empírica)

| Métrica | Bajo riesgo | Riesgo medio | Alto riesgo / Refactor obligatorio |
|---|---|---|---|
| **Ciclomática (v(G))** | ≤ 10 | 11–20 | > 20 |
| **Halstead Volume (V)** | ≤ 1000 | 1001–5000 | > 5000 |
| **Halstead Difficulty (D)** | ≤ 10 | 11–25 | > 25 |
| **Halstead Effort (E)** | ≤ 10⁴ | 10⁴–10⁶ | > 10⁶ |

### Limitaciones reconocidas

- Métricas **no capturan**: complejidad de datos, arquitectura, dominio, conocimiento del programador
- **Contexto importa**: Un `switch` de 20 casos sobre enum tiene CC=20 pero baja carga cognitiva
- **Lenguaje afecta**: Métricas diseñadas para C/Fortran; adaptar para POO, funcional, scripts

## Relación con otros estándares

- **McCabe 1976** — Base teórica de la complejidad ciclomática
- **ISO/IEC 25010** — Sub-característica *Analysability* (analizabilidad) usa métricas de complejidad
- **SonarQube / CodeClimate** — Implementan umbrales basados en Curtis/McCabe
- **SWEBOK KA "Software Quality"** — *Quality Measurement* cita a Curtis

## Uso en esta biblioteca

- Base empírica para: *Complejidad y gestión de la complejidad*, *Métricas de calidad de código*, *Refactorización*, *Quality Gates en CI*
- Vocabulario: *complejidad psicológica*, *complejidad ciclomática*, *métricas de Halstead*, *volumen*, *dificultad*, *esfuerzo*, *umbral de refactor*
- Umbrales: CC > 10 (riesgo), CC > 20 (crítico) — usados en dashboards y quality gates