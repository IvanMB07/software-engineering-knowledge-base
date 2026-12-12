---
tipo: tool
ambitos: [herramientas, calidad]
estado: draft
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

- Calidad predecible: las pruebas automatizadas detectan regresiones antes de que lleguen al usuario.
- Operabilidad: sin observabilidad, un fallo en producción es una caja negra; con métricas, logs y trazas, el equipo puede diagnosticar y actuar rápidamente.
- Seguridad proactiva: detectar vulnerabilidades temprano (en código, dependencias o configuración) cuesta órdenes de magnitud menos que corregirlas tras una brecha.
- Cumplimiento: muchas regulaciones exigen registros de auditoría, cifrado y controles de acceso verificables.

### Observabilidad vs monitorización

| Aspecto | Monitorización | Observabilidad |
|---------|---------------|----------------|
| Enfoque | ¿El sistema está funcionando? | ¿Por qué está fallando? |
| Datos | Métricas y alertas predefinidas | Logs, métricas y trazas explorables |
| Pregunta | Señal de alarma | Investigación de causa raíz |

La observabilidad requiere que el sistema sea **instrumentado** para emitir los tres pilares: **logs** (eventos discretos), **métricas** (valores numéricos agregados en el tiempo) y **trazas** (trayectoria de una solicitud a través de servicios).

## Uso habitual

### Testing

- Ejecutar pruebas unitarias y de integración en cada cambio (CI).
- Ejecutar pruebas de extremo a extremo (E2E) contra entornos efímeros de staging.
- Ejecutar pruebas de carga y rendimiento (k6, JMeter, Gatling, Locust).
- Simular APIs externas con dobles de prueba (WireMock, MockServer) y contract testing (Pact).

### Observabilidad

- Emitir logs estructurados en JSON con campos como `timestamp`, `level`, `service`, `traceId`, `mensaje`.
- Emitir métricas con dimensiones (entorno, región, versión, endpoint).
- Emitir trazas distribuidas con propagación de contexto (trace ID, span ID) en arquitecturas de microservicios.
- Visualizar métricas y logs en dashboards (Grafana, Kibana).
- Definir alertas basadas en SLO, no solo en errores técnicos.

### Seguridad

- Ejecutar análisis estático de código (SAST) en CI (SonarQube, CodeQL, ESLint, Bandit).
- Escanear dependencias en busca de vulnerabilidades conocidas (SCA: Snyk, Dependabot, OWASP Dependency-Check, npm audit, pip-audit, cargo audit).
- Escanear imágenes de contenedor (Trivy, Grype, Clair).
- Analizar infraestructura como código (tfsec, Checkov).
- Gestionar secretos de forma centralizada (HashiCorp Vault, AWS Secrets Manager, Azure Key Vault, Google Secret Manager, SOPS).
- Ejecutar pruebas de seguridad dinámica (DAST: OWASP ZAP, Burp Suite).

## Configuración

### 1. Testing en CI (GitHub Actions)

```yaml
# .github/workflows/test.yml
name: Test

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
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

jobs:
  sast:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: github/codeql-action/init@v3
        with: { languages: javascript-typescript }
      - uses: github/codeql-action/analyze@v3
  sca:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      # Integrar la CLI o acción oficial de Snyk fijada a una versión verificada o SHA completo.
      # Inyectar SNYK_TOKEN desde el gestor de secretos del entorno.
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
5. Cifrado por defecto: datos en reposo y en tránsito (TLS).
6. Actualización continua: parchear vulnerabilidades conocidas.

## Limitaciones

- Sobrecosto de instrumentación y almacenamiento de logs, métricas y trazas.
- Complejidad de correlacionar datos entre múltiples herramientas de observabilidad.
- Falsos positivos en análisis estático y SCA que requieren revisión manual.
- Necesidad de mantener actualizadas las reglas de seguridad y los escáneres.
- Complejidad de gestionar secretos en entornos distribuidos y multicloud.
- Las pruebas E2E son lentas y costosas; deben usarse con moderación (pirámide de pruebas).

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
