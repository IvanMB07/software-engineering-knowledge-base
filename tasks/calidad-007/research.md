# Investigación: calidad-007 — Cobertura y límites de las métricas

**RUN-ID:** run-20261211-block6-001  
**ID:** calidad-007  
**Título:** Cobertura y límites de las métricas  
**Tipo:** practice  
**Ambios:** [calidad, metricas]  
**Estado:** hallazgo (investigación, preNota)

---

## 1. Definición clara y precisa

La **cobertura de código** es una métrica cuantitativa que mide qué parte del código fuente se ejecuta al correr un conjunto de pruebas (porcentaje de instrucciones, ramas, condiciones, funciones o líneas ejecutadas). Indica qué código *ha sido tocado* por las pruebas, no qué código *ha sido verificado correctamente*.

Los **límites de las métricas de cobertura** son el reconocimiento de que alta cobertura no equivale a alta calidad ni a ausencia de defectos: una métrica mide un aspecto concreto y puede ser engañosa si se usa como objetivo en sí mismo (ley de Goodhart). La cobertura debe complementarse con criterios de aceptación, pruebas de mutación, análisis estático y revisión humana; nunca es suficiente por sí sola para afirmar que el software está bien probado.

## 2. Fuentes autorizadas

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA Software Testing: criterios de cobertura (sentencia, rama, condición, camino), cobertura de requisitos y límites del uso de métricas como criterio de salida.
- [[IEEE 1012 - Verificación y validación de software]] — métricas V&V (cobertura de requisitos, traceability completeness, DDE); métricas como evidencia, no como fin.
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — una métrica no es un objetivo; los umbrales deben derivarse del contexto y stakeholders, no copiarse como universales.
- ISTQB Certified Tester Foundation Level — cobertura de código como criterio de salida complementario; distinción entre cobertura de código y cobertura de requisitos.
- Martin Fowler / Kent Beck — "coverage is not a target"; pruebas que aportan confianza vs. métricas que se pueden jugar.
- Ley de Goodhart — cuando una medida se convierte en objetivo, deja de ser una buena medida.

## 3. Nivel de confianza

**Alta.** La definición de cobertura y sus límites están documentados de forma consistente en SWEBOK, IEEE 1012, ISTQB y literatura canónica. Solo hay matices en los umbrales recomendados (por ejemplo, 80 % vs 100 %), que son contextuales, no universales.

## 4. Elementos clave que debe contener la nota final

- Definición de cobertura de código y los criterios comunes: instrucción/statement, rama/branch, condición/decision, camino/path, función/method.
- Cobertura de requisitos (traceability: cada requisito crítico con ≥ 1 prueba), complementaria a cobertura de código.
- Límites de la métrica: alta cobertura no garantiza corrección (pruebas sin aserciones, código muerto ejecutado, lógica no probada aunque esté cubierta, coincidencia de valores).
- La ley de Goodhart aplicada a cobertura: usar porcentaje como objetivo lleva a pruebas triviales o infladas.
- Uso correcto: cobertura como señal de áreas no probadas (gap analysis), criterio de salida complementario, no como requisito de aceptación aislado.
- Métricas complementarias: pruebas de mutación, densidad de defectos, DDE, tiempo de ejecución de pruebas, estabilidad de pruebas (flaky tests).
- Umbrales contextuales: no hay valor universal; depende de nivel de integridad (IEEE 1012) y criticidad del componente.
- Señales de alerta: 100 % de cobertura con defectos frecuentes; pruebas que solo ejecutan código sin verificar resultados; cobertura alta solo en módulos triviales.

## 5. Posibles wikilinks internos

**Este bloque (6):**
- [[calidad-006|Diseño para la comprobabilidad]] — sin comprobabilidad la cobertura es difícil de interpretar.
- [[calidad-008|Pruebas de rendimiento y seguridad]] — métricas de cobertura no miden rendimiento ni seguridad.
- [[calidad-009|Revisión de código]] — la revisión complementa la métrica con juicio humano.
- [[calidad-010|Integración continua y calidad automatizada]] — CI puede reportar cobertura como gate informativo.
- [[Niveles y tipos de pruebas]] — cobertura varía por nivel de prueba.
- [[Dobles de prueba]] — los dobles afectan qué código se ejecuta realmente.
- [[Verificación y validación]] — cobertura como métrica de verificación.

**Notas existentes en 02-conocimiento/:**
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[atributos-de-calidad-y-trade-offs|Atributos de calidad y trade-offs]] — métrica ≠ objetivo.
- [[manejo-de-errores|Manejo de errores]]

## 6. Ejemplos prácticos aplicables

**Código con cobertura alta pero baja verificación:**
```java
public double calcularDescuento(double monto, String tipoCliente) {
    if ("VIP".equals(tipoCliente)) {
        return monto * 0.9;
    }
    return monto;
}
```
Prueba: `calcularDescuento(100, "VIP")` → cubre 100 % de líneas y ramas, pero nunca aserciona que el resultado sea 90. La cobertura dice "probado"; la verificación dice "no se comprobó nada".

**Uso correcto (gap analysis):**
```text
Cobertura por paquete:
  dominio.pedidos      92 %  ✅
  dominio.pago         68 %  ⚠️ revisar: lógica de tarjetas sin pruebas
  infraestructura.email 12 %  ⚠️ esperado: capa de infraestructura, probar por integración
```
Acción: escribir pruebas del paquete `dominio.pago` (lógica crítica de negocio), no forzar cobertura de `infraestructura.email` con mocks innecesarios.

**shortcut:** No establecer un umbral universal de cobertura (p. ej. "mínimo 80 %"). Los umbrales deben definirse por componente según su criticidad; umbrales universales generan pruebas de relleno que inflan la métrica sin mejorar la calidad.