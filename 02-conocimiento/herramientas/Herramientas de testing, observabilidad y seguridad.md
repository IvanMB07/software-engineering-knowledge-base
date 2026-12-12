---
tipo: tool
ambitos: [herramientas, calidad, seguridad, devops]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[OWASP ZAP Documentation]]"
  - "[[OpenTelemetry Documentation]]"
  - "[[Prometheus Documentation]]"
  - "[[Grafana Documentation]]"
  - "[[Jest Documentation]]"
  - "[[Playwright Documentation]]"
  - "[[HashiCorp Vault Documentation]]"
  - "[[Snyk Documentation]]"
---


# Herramientas de testing, observabilidad y seguridad

## Propósito

Este concepto agrupa tres familias de herramientas que ayudan a evaluar la corrección, comprender el comportamiento en ejecución y gestionar riesgos de seguridad a lo largo del ciclo de vida:

1. **Herramientas de testing:** verifican que el software cumple sus requisitos y funciona correctamente (pruebas unitarias, de integración, de extremo a extremo, de rendimiento, de seguridad).
2. **Herramientas de observabilidad:** permiten entender el estado interno de un sistema en ejecución a partir de los datos que genera (logs, métricas, trazas) para detectar, diagnosticar y resolver problemas en producción.
3. **Herramientas de seguridad:** identifican, previenen y responden a amenazas y vulnerabilidades en el código, las dependencias, la infraestructura y el runtime.

Son importantes porque:

- Feedback de calidad: las pruebas automatizadas pueden detectar regresiones antes de que lleguen al usuario, según su alcance, datos y oráculos.
- Operabilidad: sin observabilidad, un fallo en producción es una caja negra; con métricas, logs y trazas, el equipo puede diagnosticar y actuar rápidamente.
- Seguridad proactiva: detectar vulnerabilidades durante el desarrollo suele facilitar una corrección más temprana; el coste real depende de la exposición, el impacto y el momento de detección.
- Cumplimiento: determinadas normas y regulaciones exigen controles y evidencias concretos (por ejemplo, registros, cifrado o gestión de accesos); las obligaciones dependen del sector, la jurisdicción y el alcance del sistema.

### Observabilidad vs monitorización

| Aspecto | Monitorización | Observabilidad |
|---------|---------------|----------------|
| Enfoque | Detectar condiciones conocidas mediante señales y alertas definidas | Investigar el estado interno, incluidos comportamientos no anticipados |
| Datos | Puede utilizar métricas, logs, trazas y eventos | Utiliza señales instrumentadas y contexto correlacionable; logs, métricas y trazas son pilares habituales |
| Pregunta | ¿Se ha activado una condición de alerta? | ¿Qué explica el comportamiento observado? |

No son conceptos excluyentes: la monitorización puede formar parte de una estrategia de observabilidad.

La observabilidad requiere instrumentación y contexto suficiente para investigar el comportamiento. Logs (eventos discretos), métricas (medidas numéricas agregadas) y trazas (recorrido de una operación) son pilares habituales; perfiles y eventos pueden aportar señales adicionales.

## Uso habitual

### Testing

- Ejecutar pruebas unitarias y de integración en cada cambio (CI).
- Ejecutar pruebas de extremo a extremo (E2E) contra entornos efímeros de staging.
- Ejecutar pruebas de carga y rendimiento (k6, JMeter, Gatling, Locust).
- Simular APIs externas con dobles de prueba (WireMock, MockServer) y contract testing (Pact).

### Observabilidad

- Emitir logs estructurados en JSON con campos como `timestamp`, `level`, `service`, `traceId`, `mensaje`.
- Emitir métricas con dimensiones de cardinalidad controlada (por ejemplo, entorno, región y versión). Evitar etiquetas de alta cardinalidad como identificadores de usuario, pedido o sesión y no incluir datos personales.
- Emitir trazas distribuidas con propagación de contexto (trace ID, span ID) en arquitecturas de microservicios.
- Visualizar métricas y logs en dashboards (Grafana, Kibana).
- Definir alertas basadas en SLO, no solo en errores técnicos.

### Seguridad

- Ejecutar SAST en CI (CodeQL, SonarQube, Semgrep, Bandit). Linters como ESLint, con reglas de seguridad, complementan estos controles, pero no sustituyen por sí solos a SAST.
- Escanear dependencias en busca de vulnerabilidades conocidas (SCA: Snyk, Dependabot, OWASP Dependency-Check, npm audit, pip-audit, cargo audit).
- Escanear imágenes de contenedor (Trivy, Grype, Clair).
- Analizar infraestructura como código (Trivy config, Checkov). tfsec se integró en Trivy; comprobar el estado de mantenimiento de herramientas antes de adoptarlas.
- Gestionar secretos de forma centralizada (HashiCorp Vault, AWS Secrets Manager, Azure Key Vault, Google Secret Manager, SOPS).
- Ejecutar pruebas de seguridad dinámica (DAST: OWASP ZAP, Burp Suite).

## Configuración

### 1. Testing en CI (GitHub Actions)

```yaml
# .github/workflows/test.yml
name: Test

on: [push, pull_request]

permissions:
  contents: read

jobs:
  test:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - uses: actions/setup-node@<SHA_COMPLETO_VERIFICADO>
        with:
          node-version: '24'
          cache: 'npm'
      - run: npm ci
      - run: npm run lint
      - run: npm test -- --coverage
      - run: npm run e2e  # Playwright contra entorno de staging efímero
```

### 2. Seguridad en CI (SAST + SCA)

```yaml
# .github/workflows/security.yml
name: Security

on: [push, pull_request]

permissions:
  contents: read

jobs:
  sast:
    runs-on: ubuntu-24.04
    permissions:
      actions: read
      contents: read
      security-events: write
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - uses: github/codeql-action/init@<SHA_COMPLETO_VERIFICADO>
        with: { languages: javascript-typescript }
      - uses: github/codeql-action/analyze@<SHA_COMPLETO_VERIFICADO>
  sca:
    runs-on: ubuntu-24.04
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      # Requiere Snyk CLI fijada en devDependencies y package-lock.json versionado.
      - name: SCA with Snyk
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        run: ./node_modules/.bin/snyk test --all-projects --severity-threshold=high
```

### 3. Observabilidad en producción

La aplicación se instrumenta con **OpenTelemetry**:

- Emite **métricas** (request duration, error rate, throughput) a **Prometheus**.
- Emite **logs estructurados en JSON** a **Loki**.
- Emite **trazas distribuidas** a **Jaeger**.

Los dashboards en **Grafana** muestran:
- Tasa de error por endpoint (métrica de Prometheus).
- Latencia p95 por servicio (métrica).
- Trazas de una solicitud fallida que atraviesa API Gateway → Servicio de autenticación → Servicio de pagos (Jaeger).
- Logs de error con `traceId` para correlacionar con la traza (Loki).

### 4. Seguridad de la cadena de suministro

- `npm audit` puede ejecutarse en cada build; los umbrales de bloqueo deben definirse por política, severidad, explotabilidad y contexto.
- `trivy` escanea la imagen Docker antes de subirla al registro.
- Los secretos de conexión a la base de datos se almacenan en **HashiCorp Vault** e inyectan en Kubernetes mediante el Vault Agent injector.

### Principios clave

**Testing:**
1. Pirámide de pruebas: mayoría de pruebas unitarias, menos de integración, muy pocas E2E.
2. Pruebas automatizadas en CI en cada cambio.
3. Pruebas deterministas: mismo resultado dadas las mismas entradas.
4. Aislamiento: pruebas unitarias sin depender de bases de datos reales ni APIs externas (dobles de prueba).
5. Probar un comportamiento, no una implementación.
6. Shift-left testing: desplazar pruebas temprano en el ciclo de vida.

**Observabilidad:**
1. Instrumentación consistente: los servicios críticos emiten las señales necesarias (logs, métricas y trazas) con contexto de propagación, según sus objetivos de observabilidad.
2. Logs estructurados: evitar texto libre difícil de parsear.
3. Métricas con dimensiones: incluir etiquetas para segmentar y filtrar.
4. Alertas basadas en SLO.
5. Trazas distribuidas: esenciales en microservicios.
6. Retención y muestreo: definir políticas para controlar costes de almacenamiento.

**Seguridad:**
1. Seguridad shift-left: escanear vulnerabilidades en desarrollo y CI.
2. Gestión de secretos: nunca almacenar credenciales en el código.
3. Validación de entradas: tratar toda entrada de usuario como no confiable.
4. Principio de mínimo privilegio.
5. Cifrado adecuado al riesgo y a la clasificación: cifrado en reposo y TLS para datos en tránsito, con gestión y rotación de claves.
6. Actualización continua: parchear vulnerabilidades conocidas.

## Limitaciones

- Sobrecosto de instrumentación y almacenamiento de logs, métricas y trazas.
- Complejidad de correlacionar datos entre múltiples herramientas de observabilidad.
- Falsos positivos en análisis estático y SCA que requieren revisión manual.
- Necesidad de mantener actualizadas las reglas de seguridad y los escáneres.
- Complejidad de gestionar secretos en entornos distribuidos y multicloud.
- Las pruebas E2E pueden ser más lentas y costosas; la pirámide de pruebas es una heurística para equilibrar feedback y coste, no una proporción obligatoria para todos los sistemas.

## Alternativas

- **Pruebas manuales como único mecanismo:** pueden ser útiles para exploración, usabilidad y aceptación; por sí solas ofrecen poca repetibilidad para regresiones y deben complementarse según el riesgo con automatización.
- **Monitorización básica sin observabilidad:** alertas predefinidas sin capacidad de investigación de causa raíz.
- **Plataformas comerciales de observabilidad unificada (Datadog, New Relic, Dynatrace):** menor esfuerzo de integración, pero costo de licencia y vendor lock-in.
- **Servicios gestionados de cloud (AWS CloudWatch, Azure Monitor, Google Cloud Operations):** integración nativa con el proveedor, menor portabilidad.

## Enlaces

- [[MOC - Herramientas y Tecnologías]]
- [[MOC - Operaciones y DevOps]]
- [[MOC - Calidad y Testing]]
- [[MOC - Seguridad]]
- [[Sistemas de build y CI-CD]]
- [[Herramientas de desarrollo]]
- [[Observabilidad logs, métricas y trazas]]
