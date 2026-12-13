---
tipo: practice
ambitos:
  - calidad
  - diseno
estado: draft
fuentes:
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
---


# Manejo de errores

El **manejo de errores** es una práctica transversal de **calidad** y **diseño** que define cómo un sistema detecta, propaga, registra y recupera condiciones anómalas (errores, excepciones, fallos) para preservar la **fiabilidad** (ISO/IEC 25010: tolerancia a fallos, recuperabilidad), la **mantenibilidad** (analizabilidad, modificabilidad) y la **experiencia de usuario**. Una estrategia coherente reduce MTTR, evita cascadas de fallos y permite decisiones de diseño localizadas (ocultamiento de información, Parnas 1972) sin acoplar consumidores a detalles de implementación.

La idea central es que **el software falla** — redes caen, entradas son inválidas, bugs existen, recursos se agotan, dependencias fallan. Sin estrategia unificada, los errores se propagan sin contexto (alto MTTR), las excepciones no controladas rompen flujos críticos, el logging inconsistente fragmenta la observabilidad y el código defensivo disperso viola cohesión y acoplamiento (Yourdon & Constantine).

## Qué es manejo de errores

**Objetivo**: Establecer una **política de manejo de errores** consistente en toda la base de código que:
1. **Clasifique** errores por naturaleza (esperados vs inesperados, recuperables vs fatales, dominio vs infraestructura)
2. **Propague** con contexto suficiente (causa raíz, traza, datos de entrada) sin filtrar detalles internos
3. **Recupere** o degrade controladamente (retry, circuit breaker, fallback, compensación)
4. **Registre** estructuradamente para observabilidad (correlación, alertas, auditoría)
5. **Documente** contratos de error en APIs (códigos, tipos, semántica) para consumidores

## Clasificación de errores (Taxonomía)

| Categoría | Ejemplos | Recuperable | Visible al cliente | Estrategia típica |
|-----------|----------|-------------|-------------------|-------------------|
| **Validación / Dominio** | `InvalidEmail`, `InsufficientFunds`, `EntityNotFound` | Sí (corrección usuario) | Sí (4xx) | Result type / Exception tipada, sin retry |
| **Infraestructura transitoria** | `Timeout`, `ConnectionRefused`, `RateLimited` | Sí (reintento) | No (5xx genérico) | Retry + backoff + jitter, Circuit Breaker |
| **Infraestructura permanente** | `DBMigrationMissing`, `ConfigInvalid` | No (requiere deploy/fix) | No (5xx) | Fail-fast, alerta, no retry |
| **Bugs / Programación** | `NullPointer`, `IndexOutOfBounds`, `ContractViolation` | No (fix código) | No (500) | Crash / fail-fast, logging exhaustivo, alerta |
| **Negocio / Flujo** | `ConcurrencyConflict`, `SagaCompensationFailed` | Parcial (compensación) | Parcial | Compensating transactions, saga orchestrator |

## Mecanismos de propagación

| Mecanismo | Lenguajes típicos | Ventajas | Limitaciones | Cuándo usar |
|-----------|-------------------|----------|--------------|-------------|
| **Exceptions (checked/unchecked)** | Java, C#, Python, Kotlin | Stack trace automático, unwind automático | Control flow oculto, rendimiento, verbosidad (checked) | Errores inesperados/bugs, capas superiores |
| **Result / Either / Option types** | Rust, Go, TypeScript (fp-ts), Kotlin (Arrow), Scala | Explícito en firma, exhaustividad compile-time | Verbosidad, requiere disciplina | Errores de dominio esperados, APIs públicas, librerías |
| **Error codes / tuples** | C, Go (error interface), Node callbacks | Simple, sin runtime overhead, portable | Fácil ignorar, sin contexto rico | Sistemas embebidos, FFI, capas muy bajas |
| **Try/Catch + Error subclasses** | Python, JS/TS, Ruby, PHP | Flexible, jerarquía de errores, catch selectivo | Igual que exceptions | Scripts, prototipos, capas de aplicación |

**Principio de diseño (Parnas 1972)**: La **interfaz** de un módulo debe exponer **qué** errores puede producir (contrato), no **cómo** los genera internamente.

## Error Boundaries / Contención

- **Nivel proceso**: Supervisión externa (systemd, k8s liveness/readiness, watchdog) → reinicio limpio
- **Nivel hilo/request**: Thread pool uncaught handler, middleware global (Express, Spring, FastAPI) → logging + respuesta controlada
- **Nivel componente (UI)**: React Error Boundaries, Vue errorCaptured, Android Fragment recovery → UI degradada, no crash total
- **Nivel transacción**: DB rollback automático, saga compensation, outbox pattern → consistencia eventual

## Logging estructurado (Observabilidad)

| Campo obligatorio | Propósito |
|-------------------|-----------|
| `timestamp` (ISO8601 UTC) | Ordenación, correlación temporal |
| `level` (ERROR/WARN/INFO) | Filtrado, alerting |
| `message` (humano, sin PII) | Lectura rápida |
| `error.code` / `error.type` | Agrupación, dashboards, alertas por tipo |
| `error.stack` (si inesperado) | Diagnóstico root cause |
| `correlation_id` / `trace_id` | Trazabilidad distribuida (W3C trace-context) |
| `context` (request_id, user_id, tenant, params sanitizados) | Contexto de negocio, reproductibilidad |

**Regla**: Log **una vez** en el boundary donde se decide la respuesta. No log en cada capa (ruido, duplicación). Usar *structured logging* (JSON) → [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]].

## Retry con backoff y jitter

```python
# Patrón canónico (exponencial + jitter decorrelacionado)
import random
import asyncio

async def retry_with_backoff(fn, max_attempts=3, base_delay=0.1, max_delay=5.0):
    attempt = 0
    delay = base_delay
    while True:
        try:
            return await fn()
        except TransientError as e:
            attempt += 1
            if attempt >= max_attempts:
                raise
            delay = min(delay * 2, max_delay)
            await asyncio.sleep(random.uniform(0, delay))
```

- **Idempotencia obligatoria** en la operación reintentada (GET, PUT idempotente, POST con idempotency-key)
- **Clasificar** qué errores son *transitorios* (retry) vs *permanentes* (no retry)
- **Budget**: max attempts × max_delay ≤ SLA de latencia

## Circuit Breaker (Patrón de resiliencia)

| Estado | Transición | Acción |
|--------|------------|--------|
| **Closed** (normal) | Fallos ≥ threshold (ej: 50% en 10s) | → Open |
| **Open** (cortocircuito) | Timeout (ej: 30s) | → Half-Open |
| **Half-Open** (prueba) | Éxito → Closed; Fallo → Open | Probe request |

**Implementación**: Librerías probadas (Resilience4j, Polly, go-breaker, Failsafe). Evitar casero.
**Métricas**: `circuit_breaker_state`, `failure_rate`, `rejected_calls` → alertas.

## Fallback / Degradación grácil

- **Cache-aside**: Si downstream falla → servir stale cache + header `Stale-While-Revalidate`
- **Funcionalidad reducida**: Desactivar features no críticas → mantener core
- **Valores por defecto seguros**: `null object`, `empty list`, config defaults
- **Fail-open vs Fail-closed**: Decisión de seguridad (authz → fail-closed; rate-limit → fail-open)

## Dead Letter Queue / Retry diferido

- Mensajes que agotan reintentos → DLQ (Kafka, RabbitMQ, SQS, Azure Service Bus)
- Proceso separado de re-procesamiento (manual o automático tras fix)
- Métrica: `dlq_size`, `dlq_age_max` → alerta si crece

## Indicadores de éxito / Métricas

| Métrica | Objetivo | Fuente |
|---------|----------|--------|
| **MTTR** (Mean Time To Recovery) | < 30 min (crítico), < 4h (standard) | [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software|ISO/IEC 14764]], DORA |
| **Change Failure Rate** | < 15% (elite), < 30% (alto) | DORA / Accelerate |
| **Error rate** (5xx / requests) | < 0.1% (core), < 1% (no crítico) | SLO/SLI |
| **Retry rate** | < 5% de llamadas | Indica inestabilidad downstream |
| **Circuit breaker open events** | 0 en condiciones normales | Alerta si > 0 |
| **DLQ size / age** | 0 / < 1h | Alerta si crece |
| **Log error volume** | Tendencia estable | Observabilidad |

## Trade-offs

| Dimensión | Polo A | Polo B | Decisión recomendada |
|-----------|--------|--------|---------------------|
| **Rendimiento vs Claridad** | Error codes (C/Go) — cero overhead | Exceptions / Result types — legibilidad, safety | **Claridad por defecto**; error codes solo en hot paths medidos |
| **Fail-fast vs Resiliencia** | Crash inmediato en bug/invariante | Retry/fallback/circuit breaker en transitorios | **Fail-fast en bugs**; **Resiliencia en dependencias externas** |
| **Checked vs Unchecked** | Java checked — fuerza manejo | Unchecked — menos verbosidad | **Unchecked para bugs**; **Result types para dominio** |
| **Logging verbose vs ruido** | Log todo | Log solo boundary decisión | **Structured logging en boundary**; DEBUG/TRACE sampled interno |
| **Centralizado vs Distribuido** | Global error handler único | Manejo local por feature | **Global para logging/serialización**; **Local para recuperación semántica** |

## Ejemplos concretos

### Ejemplo 1: Result Type en TypeScript (Dominio - Validación)
```typescript
type Ok<T> = { ok: true; value: T };
type Err<E> = { ok: false; error: E };
type Result<T, E> = Ok<T> | Err<E>;

type TransferError =
  | { type: 'InsufficientFunds'; available: number; requested: number }
  | { type: 'AccountNotFound'; accountId: string }
  | { type: 'CurrencyMismatch'; from: string; to: string };

async function transfer(
  from: AccountId, to: AccountId, amount: Money
): Promise<Result<TransferReceipt, TransferError>> {
  const fromAcc = await accounts.find(from);
  if (!fromAcc) return err({ type: 'AccountNotFound', accountId: from });
  if (fromAcc.balance.lessThan(amount)) {
    return err({ type: 'InsufficientFunds', available: fromAcc.balance, requested: amount });
  }
  return ok(receipt);
}

// Uso — exhaustividad compile-time
const result = await transfer(fromId, toId, money);
if (!result.ok) {
  switch (result.error.type) {
    case 'InsufficientFunds': return res.status(400).json({ error: 'FONDOS_INSUFICIENTES' });
    case 'AccountNotFound': return res.status(404).json({ error: 'CUENTA_NO_EXISTE' });
  }
}
```

### Ejemplo 2: Circuit Breaker + Retry en Java (Spring Boot / Resilience4j)
```java
@Configuration
public class ResilienceConfig {
  @Bean
  public CircuitBreakerRegistry circuitBreakerRegistry() {
    CircuitBreakerConfig config = CircuitBreakerConfig.custom()
        .failureRateThreshold(50)
        .waitDurationInOpenState(Duration.ofSeconds(30))
        .slidingWindowSize(10)
        .recordExceptions(ConnectException.class, SocketTimeoutException.class, HttpServerErrorException.class)
        .build();
    return CircuitBreakerRegistry.of(config);
  }

  @Bean
  public RetryRegistry retryRegistry() {
    RetryConfig config = RetryConfig.custom()
        .maxAttempts(3)
        .waitDuration(Duration.ofMillis(100))
        .exponentialBackoffMultiplier(2.0)
        .jitterFactor(0.5)
        .retryExceptions(ConnectException.class, SocketTimeoutException.class)
        .build();
    return RetryRegistry.of(config);
  }
}

@Component
@RequiredArgsConstructor
public class PaymentClient {
  private final WebClient webClient;
  private final CircuitBreakerRegistry cbRegistry;
  private final RetryRegistry retryRegistry;

  public Mono<PaymentResponse> charge(PaymentRequest req) {
    CircuitBreaker cb = cbRegistry.circuitBreaker("payment-gateway");
    Retry retry = retryRegistry.retry("payment-gateway");

    return webClient.post().uri("/charge").bodyValue(req).retrieve()
        .bodyToMono(PaymentResponse.class)
        .transformDeferred(RetryOperator.of(retry))
        .transformDeferred(CircuitBreakerOperator.of(cb))
        .onErrorResume(ex -> fallback(req, ex));
  }

  private Mono<PaymentResponse> fallback(PaymentRequest req, Throwable ex) {
    log.warn("Payment gateway unavailable", kv("correlationId", req.correlationId()));
    return paymentQueue.enqueueAsync(req).thenReturn(PaymentResponse.pending());
  }
}
```

### Ejemplo 3: Error Boundary en React 18 (Frontend)
```tsx
interface ErrorBoundaryState { hasError: boolean; error: Error | null; errorInfo: React.ErrorInfo | null; }

class ErrorBoundary extends React.Component<{ children: ReactNode; fallback?: ReactNode }, ErrorBoundaryState> {
  state = { hasError: false, error: null, errorInfo: null };

  static getDerivedStateFromError(error: Error) {
    return { hasError: true, error };
  }

  componentDidCatch(error: Error, errorInfo: React.ErrorInfo) {
    this.setState({ errorInfo });
    captureError(error, { componentStack: errorInfo.componentStack, severity: 'error' });
  }

  render() {
    if (this.state.hasError) {
      return this.props.fallback ?? (
        <div role="alert" className="error-fallback">
          <h2>Algo salió mal</h2>
          <button onClick={() => this.setState({ hasError: false, error: null })}>Reintentar</button>
        </div>
      );
    }
    return this.props.children;
  }
}

// Uso granular por feature
<ErrorBoundary fallback={<ChartFallback />}>
  <DashboardCharts />
</ErrorBoundary>
```

### Ejemplo 4: Go — Error wrapping y sentinel errors
```go
var (
  ErrNotFound        = errors.New("not found")
  ErrConflict        = errors.New("conflict")
  ErrUnavailable     = errors.New("service unavailable") // transitorio
)

type ErrorCode string
const (
  CodeNotFound        ErrorCode = "NOT_FOUND"
  CodeConflict        ErrorCode = "CONFLICT"
  CodeUnavailable     ErrorCode = "UNAVAILABLE"
  CodeInternal        ErrorCode = "INTERNAL"
)

type AppError struct {
  Code    ErrorCode
  Message string
  Err     error
  Context map[string]any
}

func (e *AppError) Error() string { return e.Message }
func (e *AppError) Unwrap() error { return e.Err }
func (e *AppError) Is(target error) bool {
  var appErr *AppError
  return errors.As(target, &appErr) && appErr.Code == e.Code
}

func NotFound(msg string, err error, ctx map[string]any) *AppError {
  return &AppError{Code: CodeNotFound, Message: msg, Err: err, Context: ctx}
}

func (h *Handler) GetUser(w http.ResponseWriter, r *http.Request) {
  id := chi.URLParam(r, "id")
  user, err := h.service.GetUser(r.Context(), id)
  if err != nil {
    var appErr *AppError
    if errors.As(err, &appErr) {
      h.respondError(w, r, appErr)
      return
    }
    h.logger.ErrorContext(r.Context(), "unexpected error", "error", err, "trace_id", traceID(r))
    h.respondError(w, r, Internal("internal error"))
    return
  }
  h.respondOK(w, user)
}
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **Manejo de errores = Try/Catch en todas partes** | Try/catch masivo oculta flujo; usar Result types en dominio, boundaries centralizados para logging/serialización |
| **Retry = Solución universal** | Solo para fallos transitorios idempotentes; retry en fallos permanentes agrava el problema |
| **Circuit Breaker = Retry** | Son complementarios: retry reintenta; circuit breaker evita llamar cuando ya se sabe que falla |
| **Log todo = Buena observabilidad** | Log en cada capa = ruido, duplicación. Log una vez en boundary de decisión |
| **Excepciones checked = Robustez** | Checked exceptions fuerzan verbosidad y a menudo se tragan (catch vacío). Result types son más expresivos |

## Idea clave

El manejo de errores no es "atrapar excepciones": es **diseñar para el fallo**. Una política coherente clasifica, propaga con contexto, recupera selectivamente y registra estructuralmente. El principio rector (Parnas): **la interfaz expone qué errores pueden ocurrir, no cómo se generan internamente**. Sin estrategia, los errores son sorpresas; con ella, son casos contemplados.

## Enlaces
- [[Resiliencia y tolerancia a fallos]]
- [[Comunicación síncrona y asíncrona]]
- [[Eventos y mensajería]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Calidad y Testing]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
- [[Cohesión y acoplamiento]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Deuda técnica]]
- [[Observabilidad logs, métricas y trazas]] — los errores se registran y se analizan a través de la telemetría.
