---
tipo: practice
ambitos: [devops, calidad]
estado: draft
fuentes:
  - "[[OpenTelemetry Documentation]]"
  - "[[Prometheus Documentation]]"
  - "[[Google SRE Book - Monitoring]]"
  - "[[Google SRE Book - Monitoring]]"
aliases:
  - "Observabilidad: logs, métricas y trazas"
---


# Observabilidad: Logs, Métricas y Trazas

## Objetivo

Entender el estado interno de un sistema examinando sus salidas externas, respondiendo "¿por qué está fallando?" basándose en datos recopilados del sistema en ejecución.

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
  "timestamp": "2024-01-15T10:30:00.123Z",
  "level": "ERROR",
  "service": "payment-service",
  "correlationId": "req-abc123",
  "message": "Payment processing failed",
  "error": { "code": "INSUFFICIENT_FUNDS", "stack": "..." },
  "userId": "user-456"
}
```

**Principios de logging seguro**: excluir secretos, contraseñas, tokens y datos de pago; minimizar los datos personales y seudonimizar identificadores cuando exista una necesidad operativa justificada.

### Métricas

Datos numéricos agregados a lo largo del tiempo que representan el estado del sistema.

**Tipos de métricas**:
1. **Contadores (Counter)**: Valor que solo aumenta (total de requests, total de errores)
2. **Jauges (Gauge)**: Valor que puede subir o bajar (memoria usada, conexiones activas)
3. **Histogramas**: Distribución de valores (tiempo de respuesta, tamaño de payload)
4. **Resúmenes**: Percentiles calculados (p50, p95, p99 de latencia)

**Métricas clave (Los Cuatro Pilares de DORA)**:
- Latencia: Tiempo de respuesta del sistema
- Tráfico: Demanda sobre el sistema (requests por segundo)
- Errores: Tasa de fallos (errores 5xx, excepciones no capturadas)
- Saturación: Qué tan lleno está el sistema (CPU, memoria, disco, conexiones DB)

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
const { NodeTracerProvider } = require('@opentelemetry/sdk-trace-node');
const { ConsoleSpanExporter } = require('@opentelemetry/sdk-trace-base');
const { SimpleSpanProcessor } = require('@opentelemetry/sdk-trace-base');

const provider = new NodeTracerProvider();
provider.addSpanProcessor(new SimpleSpanProcessor(new ConsoleSpanExporter()));
provider.register();

const tracer = provider.getTracer('mi-servicio');
const span = tracer.startSpan('procesar-pedido');
span.setAttribute('pedido.id', '123');
span.setAttribute('usuario.id', '456');
// ... lógica ...
span.end();
```

### Estructuración de Logs

```javascript
// Winston con formato JSON estructurado
const logger = winston.createLogger({
  level: 'info',
  format: winston.format.combine(
    winston.format.timestamp(),
    winston.format.errors({ stack: true }),
    winston.format.json()
  ),
  defaultMeta: { service: 'api-service' },
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({ filename: 'app.log' })
  ]
});

logger.info('Pedido procesado', { pedidoId: '123', monto: 99.99, usuarioId: '456' });
```

### Health Checks

Endpoints para que el orquestador y el balanceador de carga conozcan el estado del servicio:
- **Liveness probe**: ¿Está vivo el contenedor? (reiniciar si no responde)
- **Readiness probe**: ¿Está listo para recibir tráfico? (quitar del balanceador si no)
- **Startup probe**: ¿Terminó de inicializar? (evitar tráfico durante arranque)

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

1. **Logs estructurados**: Cada request genera log JSON con `correlationId`, `userId`, `paymentId`, `monto`, `estado`
2. **Métricas Prometheus**: `payments_total`, `payments_errors_total`, `payment_duration_seconds`
3. **Trazas OpenTelemetry**: Cada pago tiene un trace que atraviesa API Gateway → Payment Service → Fraud Service → External Gateway → Database
4. **Dashboards Grafana**: Volumen de pagos, tasa de error, latencia p95
5. **Alertas**: Si tasa de error > 1% por 5 minutos, notificar al equipo de guardia
6. **Health check**: Endpoint `/health` que verifica conectividad con BD y pasarela de pagos

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Contenedores e infraestructura como código]]
- [[Fiabilidad, disponibilidad y recuperación]]
- [[Incidentes y aprendizaje operativo]]