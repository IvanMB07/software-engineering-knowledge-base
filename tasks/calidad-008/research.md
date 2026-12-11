# Investigación: calidad-008 — Pruebas de rendimiento y seguridad

**RUN-ID:** run-20261211-block6-001  
**ID:** calidad-008  
**Título:** Pruebas de rendimiento y seguridad  
**Tipo:** practice  
**Ambios:** [calidad, seguridad, rendimiento]  
**Estado:** hallazgo (investigación, preNota)

---

## 1. Definición clara y positiva

Las **pruebas de rendimiento y seguridad** son pruebas no funcionales que evalúan atributos de calidad distintos de la corrección funcional.

- **Pruebas de rendimiento:** miden el comportamiento del sistema bajo carga en términos de tiempo de respuesta, volumen de trabajo (throughput), uso de recursos (CPU, memoria, red, disco) y estabilidad sostenida. Incluyen pruebas de carga (carga esperada), estrés (más allá de lo esperado), resistencia/soak (carga sostenida en el tiempo) y picos (spikes). El objetivo es verificar que el sistema cumple los objetivos de desempeño y no se degrada inaceptablemente bajo carga.
- **Pruebas de seguridad:** buscan vulnerabilidades y verifican controles de protección: autenticación, autorización, integridad, confidencialidad y disponibilidad. Incluyen análisis estático de seguridad (SAST), análisis dinámico (DAST), pruebas de penetración controladas, validación de entradas, pruebas de inyección (SQLi, XSS), gestión de sesiones y controles de acceso.

Ambas se ejecutan preferiblemente de forma automatizada en el pipeline de entrega (shift-left y shift-right), con escenarios basados en amenazas reales y objetivos de rendimiento definidos por stakeholders.

## 2. Fuentes autorizadas

- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — características eficiencia de desempeño (tiempo de respuesta, throughput, uso de recursos) y seguridad (autenticación, autorización, confidencialidad, integridad, no repudio, fiabilidad, seguridad operacional).
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA Software Testing: tipos de prueba no funcional, rendimiento y seguridad; KA Software Security Engineering.
- [[IEEE 1012 - Verificación y validación de software]] — pruebas de sistema (rendimiento, seguridad, carga) en fase de sistema/aceptación; niveles de integridad exigen mayor rigor en pruebas no funcionales.
- OWASP (Open Web Application Security Project) — OWASP Testing Guide, Top 10, ASVS (Application Security Verification Standard) como referencia de pruebas de seguridad.
- ISO/IEC 27001 / ISO 27002 — controles de seguridad y prueba de controles A.12 (operaciones), A.14 (adquisición, desarrollo y mantenimiento).
- NIST SP 800-115 — guía técnica para pruebas de seguridad (penetration testing).
- ISO/IEC 25010:2023 — eficiencia de desempeño como característica de calidad; los umbrales deben ser contextuales.

## 3. Nivel de confianza

**Alta.** El alcance y objetivos de pruebas de rendimiento y seguridad están bien definidos en ISO/IEC 25010, SWEBOK, IEEE 1012, OWASP y NIST. La selección de herramientas y umbrales específicos es contextual, pero la definición del concepto es estable.

## 4. Elementos clave que debe contener la nota final

- Objetivo de cada familia de pruebas (rendimiento: tiempos, throughput, recursos, estabilidad; seguridad: vulnerabilidades, controles de acceso, protección de datos).
- Tipos de pruebas de rendimiento: carga, estrés, resistencia/soak, picos, escalabilidad.
- Tipos de pruebas de seguridad: SAST, DAST, pruebas de penetración, validación de entradas, inyección, autenticación/autorización, gestión de sesiones, configuración segura.
- Escenarios basados en requisitos no funcionales y amenazas (modelado de amenazas como entrada).
- Umbrales y criterios de aceptación definidos por stakeholders (p. ej. p95 de latencia < 200 ms, 1000 usuarios concurrentes, cero vulnerabilidades críticas).
- Entorno representativo: datos, volumen y topología próximos a producción para que los resultados sean válidos.
- Automatización en CI/CD: pruebas de rendimiento y seguridad como quality gates, con cuidado de no bloquear entregas por pruebas inestables.
- Limitaciones: pruebas de rendimiento no predicen todo comportamiento en producción; pruebas de seguridad no demuestran ausencia de vulnerabilidades, solo que no se encontraron las buscadas.
- Trade-off: seguridad y rendimiento pueden tensarse (cifrado, validación estricta, logs de auditoría añaden latencia).

## 5. Posibles wikilinks internos

**Este bloque (6):**
- [[calidad-006|Diseño para la comprobabilidad]] — observabilidad necesaria para medir rendimiento y detectar problemas de seguridad.
- [[calidad-007|Cobertura y límites de las métricas]] — métricas de cobertura no miden rendimiento ni seguridad.
- [[calidad-009|Revisión de código]] — la revisión puede detectar problemas de seguridad y rendimiento antes de pruebas dinámicas.
- [[calidad-010|Integración continua y calidad automatizada]] — CI ejecuta pruebas de rendimiento y seguridad como gates.
- [[Verificación y validación]] — pruebas no funcionales en fase de sistema/aceptación.
- [[Niveles y tipos de pruebas]] — clasificación de pruebas no funcionales.
- [[Resiliencia y tolerancia a fallos]] — rendimiento y disponibilidad bajo fallo.

**Notas existentes en 02-conocimiento/:**
- [[resiliencia-y-tolerancia-a-fallos|Resiliencia y tolerancia a fallos]]
- [[atributos-de-calidad-y-trade-offs|Atributos de calidad y trade-offs]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[manejo-de-errores|Manejo de errores]]

## 6. Ejemplos prácticos aplicables

**Prueba de rendimiento (carga):**
```text
Escenario: 500 usuarios concurrentes consultando historial de pedidos.
Umbral: p95 de latencia ≤ 300 ms, throughput ≥ 200 req/s, tasa de error ≤ 0.1 %.
Herramienta: k6 / JMeter / Gatling ejecutada en pipeline de staging.
Acción si falla: perfilado de consultas de base de datos, revisión de caché y tamaño de conexión pool.
```

**Prueba de seguridad (inyección SQL):**
```text
Entrada maliciosa en campo de búsqueda: ' OR '1'='1
Resultado esperado: la aplicación rechaza o sanitiza la entrada; no devuelve registros de otros usuarios.
Herramienta: OWASP ZAP / Burp Suite / sqlmap en entorno de pruebas aislado.
Acción si falla: revisar uso de consultas parametrizadas y validación de entradas.
```

**shortcut:** Las pruebas de seguridad no sustituyen el modelado de amenazas ni el diseño seguro; son evidencia de que controles implementados funcionan bajo ataque controlado, no una garantía de ausencia de vulnerabilidades.