---
tipo: architecture
ambitos:
  - arquitectura
  - distribuidos
  - observabilidad
  - devops
fuentes:
  - "[[AWS Well-Architected - Reliability Pillar]]"
  - "[[Microsoft Learn - Microservices architecture]]"
  - "[[Microsoft Learn - Asynchronous messaging options]]"
estado: draft
estilo: resiliencia
---


# Resiliencia y tolerancia a fallos

La **resiliencia** es la capacidad de un sistema para mantener un nivel de servicio aceptable o recuperarse cuando aparecen fallos, interrupciones o cambios de demanda. La **tolerancia a fallos** describe la capacidad de continuar ofreciendo un comportamiento definido pese al fallo de ciertos componentes.

No significan que el sistema nunca falle. Una arquitectura resiliente reconoce que los fallos ocurren, limita su propagación, detecta degradaciones y dispone de mecanismos de recuperación coherentes con el impacto que el negocio puede aceptar.

## Fallo, error e interrupción

- **Fallo (fault)**: causa potencial de un comportamiento incorrecto, como un proceso detenido, una configuración errónea o una dependencia inaccesible.
- **Error**: estado interno que se desvía del comportamiento correcto.
- **Fallo observable (failure)**: el servicio deja de cumplir su contrato externo.

Un fallo de componente no tiene por qué convertirse en una interrupción visible si existe aislamiento, redundancia o una respuesta degradada aceptable. El diseño debe especificar qué funciones pueden continuar y cuáles deben rechazarse.

## Diseñar para fallos parciales

En sistemas distribuidos, una dependencia puede estar lenta, inaccesible o responder de forma ambigua. El sistema debe evitar esperar indefinidamente o multiplicar la carga sobre un componente que ya está degradado.

```mermaid
flowchart TD
    REQ[Solicitud] --> TIMEOUT[Limite de espera]
    TIMEOUT --> OK{Respuesta a tiempo}
    OK -->|Si| RESULT[Resultado normal]
    OK -->|No| RETRY{Reintento seguro}
    RETRY -->|Si| BACKOFF[Espera con backoff]
    BACKOFF --> TIMEOUT
    RETRY -->|No| DEGRADED[Respuesta degradada o error controlado]
```

El diagrama es una simplificación. En una implementación real, el presupuesto total de tiempo, el número de reintentos y la política de degradación deben estar coordinados.

## Mecanismos de resiliencia

| Mecanismo | Propósito | Precaución |
|---|---|---|
| Timeout | Limitar cuánto espera una operación | Debe considerar el presupuesto de latencia y la cancelación real |
| Retry con backoff y jitter | Repetir fallos transitorios sin sincronizar clientes | Reintentar solo operaciones seguras y errores adecuados |
| Circuit breaker | Dejar de invocar temporalmente una dependencia degradada | Definir umbrales, estados y recuperación de prueba |
| Bulkhead | Aislar recursos o concurrencia por dependencia | Reservar capacidad sin desperdiciar recursos |
| Fallback | Ofrecer respuesta alternativa o degradada | No devolver datos engañosos ni ocultar errores críticos |
| Rate limiting | Controlar la tasa de solicitudes | Definir rechazo y comunicación al cliente |
| Load shedding | Rechazar trabajo no prioritario ante saturación | Prioridades y degradación deben ser explícitas |
| Replicación y redundancia | Continuar ante pérdida de una instancia o zona | Gestionar consistencia, failover y recuperación |
| Cola y buffering | Absorber variaciones de carga y desacoplar tiempos | Vigilar backlog, expiración y capacidad |
| Health checks | Detectar estado de instancias y dependencias | Distinguir liveness de readiness cuando aplique |

Los patrones no se añaden todos por defecto. Cada uno tiene costes de complejidad, recursos y posibles modos de fallo.

## Reintentos e idempotencia

Un reintento puede ser peligroso si el primer intento se ejecutó y solo se perdió la respuesta. Por ejemplo, repetir una orden de pago puede duplicar un cargo. Las operaciones que admiten reintentos deben diseñarse con claves de idempotencia, identificadores de operación o deduplicación según el contrato.

El backoff exponencial reduce la frecuencia de intentos cuando un servicio está degradado. Añadir jitter evita que muchos clientes reintenten simultáneamente. Los reintentos deben tener un límite y respetar el presupuesto temporal de la operación; de lo contrario pueden crear tormentas de reintentos y empeorar la interrupción.

## Aislamiento y degradación

El aislamiento evita que un componente consuma todos los recursos compartidos o propague su fallo. Puede aplicarse mediante pools separados, límites de concurrencia, colas independientes, particiones o límites de servicio.

La degradación controlada permite conservar funciones esenciales mientras se desactivan temporalmente capacidades secundarias. Por ejemplo, una tienda puede permitir consultar productos aunque el servicio de recomendaciones no esté disponible. La degradación no debe comprometer invariantes de negocio ni seguridad.

## Recuperación y objetivos

Los objetivos de recuperación deben derivarse del impacto de negocio:
- **RTO (Recovery Time Objective)**: tiempo objetivo para recuperar el servicio tras una interrupción.
- **RPO (Recovery Point Objective)**: pérdida de datos máxima expresada como intervalo temporal que la organización puede aceptar.

La disponibilidad, fiabilidad y recuperabilidad se relacionan con [[Atributos de calidad y trade-offs]]. Las copias de seguridad no son suficientes por sí solas: la restauración debe probarse y su resultado debe verificarse.

## Ejemplo: dependencia de pagos degradada

Si el proveedor de pagos no responde, el servicio de pedidos no debe asumir que el pago ha sido rechazado ni crear otro cargo automáticamente. Puede marcar la operación como pendiente de confirmación, utilizar una clave de idempotencia, consultar el estado más tarde y comunicar al usuario que el resultado aún no se conoce.

El flujo debe definir expiración, conciliación y compensación. La respuesta exacta depende del contrato del proveedor y de las reglas del negocio.

## Verificación operativa

- Define SLI y SLO para las funciones críticas.
- Prueba timeouts, fallos de dependencia y recuperación.
- Comprueba que los límites de recursos evitan propagación.
- Mide duración y éxito de reintentos, profundidad de colas y errores.
- Ejecuta ejercicios de restauración y recuperación.
- Revisa incidentes y actualiza las decisiones cuando cambien los modos de fallo.

La resiliencia no se demuestra únicamente con un diagrama o con la existencia de un circuit breaker: requiere pruebas y evidencias en el entorno relevante.

## Enlaces

- [[MOC - Arquitectura]]
- [[Atributos de calidad y trade-offs]]
- [[Microservicios]]
- [[Monolitos y sistemas distribuidos]]
- [[Comunicación síncrona y asíncrona]]
- [[Eventos y mensajería]]
- [[Manejo de errores]]
- [[Estado y concurrencia]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[Registro seguro y respuesta a incidentes]] — detectar, responder y registrar fallos forma parte de la resiliencia operativa.
- [[Observabilidad logs, métricas y trazas]] — permite saber que un mecanismo de resiliencia se ha activado y con qué efecto.
- [[Pruebas de rendimiento y seguridad]] — las pruebas de carga y de fallo validan los requisitos de resiliencia.
- [[Caché]] — es uno de los mecanismos para mantener servicio cuando el origen se degrada.
