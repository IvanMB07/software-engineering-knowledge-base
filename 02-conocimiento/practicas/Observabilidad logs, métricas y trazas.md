---
tipo: practice
ambitos: [devops, calidad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[OpenTelemetry Documentation]]"
  - "[[Prometheus Documentation]]"
  - "[[Google SRE Book - Monitoring]]"
aliases:
  - "Observabilidad: logs, métricas y trazas"
---


# Observabilidad: Logs, Métricas y Trazas

## Objetivo

Entender el estado interno de un sistema examinando sus salidas externas, respondiendo "¿qué explica el comportamiento observado?" a partir de señales y contexto del sistema en ejecución.

## Los Tres Pilares de la Observabilidad

### Logs (Registros)

Eventos discretos con timestamp que registran algo que ocurrió en el sistema.

**Tipos**:
- **Logs de aplicación**: Errores, warnings, eventos de negocio, depuración
- **Logs de acceso**: Requests HTTP, tiempos de respuesta, códigos de estado
- **Logs de sistema**: Eventos del SO, contenedores, orquestador
- **Logs de auditoría**: Accesos de usuarios, cambios administrativos, acciones de seguridad

**Estructura recomendada (JSON estructurado)**:
```json
{
  "timestamp": "2026-12-12T10:30:00.123Z",
  "level": "ERROR",
  "service": "payment-service",
  "correlationId": "req-abc123",
  "message": "Falló el procesamiento del pago",
  "error": { "code": "INSUFFICIENT_FUNDS", "stackTraceRef": "restricted-trace-ref" },
  "userRef": "pseudonymized-user-ref"
}
```

**Principios de logging seguro**: excluir secretos, contraseñas, tokens y datos de pago; minimizar datos personales y utilizar referencias seudonimizadas solo cuando exista una necesidad operativa justificada. La seudonimización no convierte los datos en anónimos.

### Métricas

Datos numéricos agregados a lo largo del tiempo que representan el estado del sistema.

**Tipos de métricas**:
1. **Contadores (Counter)**: Valor que solo aumenta (total de requests, total de errores)
2. **Gauges (medidores)**: valores que pueden subir o bajar (memoria utilizada, conexiones activas).
3. **Histogramas**: Distribución de valores (tiempo de respuesta, tamaño de payload)
4. **Resúmenes**: Percentiles calculados (p50, p95, p99 de latencia)

En Prometheus, suele ser preferible almacenar contadores e histogramas y calcular tasas o percentiles mediante consultas. Mantener la cardinalidad de etiquetas bajo control: no usar identificadores de usuario, pedido o sesión como labels y no incluir datos personales.

**Métricas clave (Four Golden Signals de Google SRE)**:
- Latencia: tiempo de respuesta del sistema.
- Tráfico: demanda sobre el sistema (por ejemplo, solicitudes por segundo).
- Errores: proporción o número de solicitudes fallidas.
- Saturación: presión sobre recursos limitados (CPU, memoria, disco, conexiones).

### Trazas Distribuidas (Distributed Tracing)

Seguimiento de una solicitud a través de múltiples servicios en una arquitectura distribuida.

**Conceptos clave**:
- **Trace**: Conjunto completo de spans para una solicitud end-to-end
- **Span**: Unidad de trabajo dentro de un servicio (inicio, fin, nombre, atributos)
- **Span Context**: Información propagada entre servicios (traceId, spanId, baggage)
- **Propagación**: Pasar el contexto de traza entre servicios mediante headers HTTP

## Implementación de Observabilidad

### Instrumentación de Aplicación

```javascript
// Ejemplo con OpenTelemetry (Node.js)
const { NodeSDK } = require('@opentelemetry/sdk-node');
const { ConsoleSpanExporter } = require('@opentelemetry/sdk-trace-base');
const { trace } = require('@opentelemetry/api');

// Inicializar antes de cargar los módulos de la aplicación.
// Exporter de consola solo para desarrollo; en producción, configurar OTLP.
const sdk = new NodeSDK({ traceExporter: new ConsoleSpanExporter() });
sdk.start();
process.once('SIGTERM', () => {
  // server es el servidor HTTP de la aplicación; detener la entrada de tráfico primero.
  server.close(async () => {
    await sdk.shutdown(); // vacía y cierra los exporters antes de que el proceso termine.
  });
});

const tracer = trace.getTracer('mi-servicio');
const span = tracer.startSpan('procesar-pedido');
span.setAttribute('pedido.ref', 'ref-pseudonimizada');
span.setAttribute('usuario.ref', 'ref-pseudonimizada');
// ... lógica ...
span.end();
```

### Estructuración de Logs

```javascript
// Winston con formato JSON estructurado
const winston = require('winston');
const logger = winston.createLogger({
  level: 'info',
  format: winston.format.combine(
    winston.format.timestamp(),
    winston.format.json()
  ),
  defaultMeta: { service: 'api-service' },
  // En contenedores, escribir a stdout y centralizar la recogida; añadir un
  // destino de archivo solo con rotación, permisos y retención configurados.
  transports: [new winston.transports.Console()]
});

logger.info('Pedido procesado', { pedidoRef: 'ref-pseudonimizada', estado: 'completado' });
```

### Health Checks

Endpoints para que el orquestador y el balanceador de carga conozcan el estado del servicio:
- **Liveness probe**: ¿sigue funcionando el proceso? No debe fallar solo porque una dependencia externa esté temporalmente caída.
- **Readiness probe**: ¿puede atender tráfico ahora? Puede comprobar dependencias necesarias y retirar la instancia del balanceador si no está lista.
- **Startup probe**: ¿terminó de inicializar? Permite retrasar las comprobaciones de liveness/readiness durante el arranque.

## Plataformas de Observabilidad

- **Stack ELK**: Elasticsearch, Logstash, Kibana
- **Prometheus + Grafana**: Almacenamiento de series de tiempo y visualización
- **Datadog**: Observabilidad unificada (logs, métricas, traces)
- **New Relic**: APM y observabilidad
- **Dynatrace**: Observabilidad con IA

## Referencias

- [OpenTelemetry Documentation](https://opentelemetry.io/docs/)
- [Prometheus Documentation](https://prometheus.io/docs/)
- [Google SRE Book - Monitoring](https://sre.google/sre-book/monitoring-distributed-systems/)
- [Jaeger Documentation](https://www.jaegertracing.io/docs/)
- [The Four Golden Signals - SRE](https://sre.google/sre-book/monitoring-distributed-systems/#xmonitoring-the-four-golden-signals)

## Ejemplo de aplicación

Microservicio de pagos con observabilidad completa:

1. **Logs estructurados**: cada request genera un log JSON con `correlationId`, referencia seudonimizada del sujeto cuando sea necesaria, operación, estado y duración; no registrar importes, datos de pago ni identificadores personales directos por defecto.
2. **Métricas Prometheus**: `payments_total`, `payments_errors_total`, `payment_duration_seconds`
3. **Trazas OpenTelemetry**: Cada pago tiene un trace que atraviesa API Gateway → Payment Service → Fraud Service → External Gateway → Database
4. **Dashboards Grafana**: Volumen de pagos, tasa de error, latencia p95
5. **Alertas (umbral ilustrativo)**: si la tasa de error supera el 1 % durante 5 minutos, notificar al equipo de guardia; ajustar umbral, ventana y severidad al SLO y al volumen del servicio.
6. **Health checks**: `/health/live` comprueba el proceso sin depender de servicios externos; `/health/ready` valida las dependencias necesarias para atender tráfico, como BD o pasarela, con timeouts y criterios definidos.

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Contenedores e infraestructura como código]]
- [[Fiabilidad, disponibilidad y recuperación]]
- [[Incidentes y aprendizaje operativo]]