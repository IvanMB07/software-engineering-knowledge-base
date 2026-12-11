# Investigación: calidad-009 — Revisión de código

**RUN-ID:** run-20261211-block6-001  
**ID:** calidad-009  
**Título:** Revisión de código  
**Tipo:** practice  
**Ambios:** [calidad, diseno]  
**Estado:** hallazgo (investigación, preNota)

---

## 1. Definición clara y precisa

La **revisión de código** (code review / peer review) es la práctica de inspeccionar el código fuente escrito por un integrante del equipo mediante otro integrante o varios, antes de que se integre en la rama principal, con el objetivo de detectar defectos, mejorar la legibilidad y mantenibilidad, asegurar el cumplimiento de estándares y compartir conocimiento del dominio y del código.

Es una actividad de verificación estática (no ejecuta el código) que se sitúa entre el análisis automatizado (linting, análisis estático de seguridad) y las pruebas dinámicas. Cuando se formaliza como inspección (método Fagan) o como revisión por pares ligera basada en pull requests, sus objetivos incluyen: detectar errores de lógica, verificar conformidad con requisitos y diseño, evaluar comprobabilidad, validar manejo de errores y asegurar que los cambios sean entendibles por más de un autor.

## 2. Fuentes autorizadas

- [[IEEE 1012 - Verificación y validación de software]] — revisiones e inspecciones (walkthroughs, technical reviews, inspecciones formales Fagan, peer reviews) como técnicas V&V aplicables a requisitos, diseño y código; métrica Inspection Yield (defectos/hora).
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA Software Quality y KA Software Construction: inspecciones de código y revisiones por pares como técnica de control de calidad.
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]] — revisión de código como parte de actividades de mantenimiento y control de calidad del producto de software.
- *Code Complete* (Steve McConnell) — inspecciones y walkthroughs, eficacia de revisión de código para detección de defectos frente a pruebas.
- *The Pragmatic Programmer* (Hunt y Thomas) — revisión como mecanismo de aprendizaje compartido y detección temprana de problemas.
- Dybå, Høybergh, et al. — estudios empíricos sobre inspecciones de código y revisión por pares en ingeniería de software.

## 3. Nivel de confianza

**Alta.** La práctica de revisión de código está documentada en IEEE 1012, SWEBOK y literatura canónica (McConnell, Hunt/Thomas). Existe evidencia empírica de su eficacia para detección temprana de defectos. Los matices (formalidad, herramientas, tamaño de cambios) son contextuales.

## 4. Elementos clave que debe contener la nota final

- Objetivos: detección de defectos, legibilidad, estándares, cumplimiento de diseño, comprobabilidad, manejo de errores, seguridad, compartir conocimiento.
- Modalidades: inspección formal (Fagan), revisión por pares ligera (pull request), pair programming como revisión continua en tiempo real, revisión distribuida/asincrónica.
- Qué revisar: lógica de negocio, nombres y claridad, manejo de errores y casos límite, pruebas acompañantes, dependencias, seguridad (validación de entradas, secretos), rendimiento evidente, documentación cuando sea necesaria.
- Qué no revisar: formato cosmético cubierto por linter/formateador, decisiones de gusto sin impacto, reescritura por preferencia personal.
- Criterios de entrada y salida: cambios con tests, descripción del PR, build verde, análisis estático aprobado; salida: aprobación, cambios solicitados o rechazo.
- Tamaño del cambio: revisiones de cambios pequeños son más efectivas; cambios grandes requieren desglose o revisión por partes.
- Métricas y señales: tiempo de revisión, defects encontrados, tasa de aprobación, defectos escapados a producción, conocimiento compartido (bus factor).
- Relación con otros controles: complementa pruebas automatizadas y análisis estático; no las sustituye.
- Cultura: revisión como mejora del producto, no como crítica personal; feedback constructivo y con justificación.

## 5. Posibles wikilinks internos

**Este bloque (6):**
- [[calidad-006|Diseño para la comprobabilidad]] — la revisión evalúa si el código es comprobable.
- [[calidad-007|Cobertura y límites de las métricas]] — revisión complementa métricas con juicio humano.
- [[calidad-008|Pruebas de rendimiento y seguridad]] — revisión detecta problemas de seguridad y rendimiento antes de pruebas dinámicas.
- [[calidad-010|Integración continua y calidad automatizada]] — la revisión suele ser paso previo al merge gate en CI.
- [[Verificación y validación]] — revisión e inspección como técnicas V&V estáticas.
- [[Niveles y tipos de pruebas]] — la revisión es verificación estática, distinta de pruebas dinámicas.

**Notas existentes en 02-conocimiento/:**
- [[legibilidad-y-mantenibilidad-del-codigo|Legibilidad y mantenibilidad del código]]
- [[refactorizacion|Refactorización]]
- [[manejo-de-errores|Manejo de errores]]
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[atributos-de-calidad-y-trade-offs|Atributos de calidad y trade-offs]]

## 6. Ejemplos prácticos aplicables

**Checklist de revisión de código (pull request):**
```
□ Los cambios incluyen o actualizan pruebas automatizadas
□ Los nombres de variables, funciones y clases expresan intención
□ Manejo de errores y casos límite (null, vacío, valores fuera de rango)
□ No hay secretos, credenciales ni tokens en el código
□ Validación de entradas en puntos de entrada (API, CLI, UI)
□ Las dependencias nuevas están justificadas y revisadas
□ El cambio es pequeño y enfocado (< ~400 líneas cuando sea posible)
□ El comportamiento público documentado cuando cambia el contrato
```

**Ejemplo de comentario constructivo:**
> "Esta función asume que `pedidos` nunca es null. ¿Qué ocurre si el llamador pasa null? Propongo validar al inicio o documentar el contrato en el tipo, para evitar NullPointerException en runtime."

**shortcut:** No revisar cambios muy grandes en una sola pasada; la eficacia de la revisión decae con el tamaño. Si el cambio supera un umbral de complejidad o líneas, solicitar desglose en PRs más pequeños o revisión por módulos. Esto es una heurística de proceso, no una regla rígida.