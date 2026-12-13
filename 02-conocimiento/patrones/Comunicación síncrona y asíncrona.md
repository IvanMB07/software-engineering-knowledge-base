---
tipo: pattern
ambitos: [arquitectura, integracion, distribuidos]
fuentes:
  - "[[RFC 9110 - HTTP Semantics]]"
  - "[[Microsoft Learn - Asynchronous messaging options]]"
  - "[[Microsoft Learn - Microservices architecture]]"
estado: draft
problema: "Coordinar componentes sin introducir más acoplamiento temporal del necesario."
contexto: "Sistemas con componentes que necesitan intercambiar solicitudes, respuestas o trabajo pendiente."
---


# Comunicación síncrona y asíncrona

La comunicación **síncrona** hace que el emisor espere una respuesta o resultado de la interacción antes de continuar con esa parte del flujo. La comunicación **asíncrona** permite que el emisor continúe sin esperar a que el receptor complete el procesamiento; el resultado puede llegar mediante otro mensaje, una notificación o una consulta posterior.

Son modelos de interacción, no protocolos concretos. HTTP suele utilizar request/response, pero puede emplearse con operaciones de larga duración; una cola o un broker suele facilitar mensajería asíncrona, aunque el sistema también puede ofrecer confirmaciones inmediatas de recepción.

## Request/response síncrono

El cliente envía una solicitud a un servidor y espera una respuesta correlacionada. RFC 9110 define la semántica HTTP de solicitudes y respuestas, pero el patrón request/response también puede implementarse con otros protocolos.

```mermaid
sequenceDiagram
    participant C as Cliente
    participant S as Servicio
    C->>S: Solicitud
    S->>S: Procesa operacion
    S-->>C: Respuesta
    C->>C: Continua flujo
```

**Ventajas**
- Modelo fácil de entender para consultas y operaciones que necesitan respuesta inmediata.
- El resultado puede comunicarse en la misma interacción.
- La secuencia de control es explícita.

**Costes**
- El emisor depende temporalmente de la disponibilidad y latencia del receptor.
- Las llamadas encadenadas acumulan latencia y puntos de fallo.
- Los timeouts crean incertidumbre: la operación remota podría haberse completado aunque el emisor no recibiera la respuesta.

## Mensajería asíncrona

El emisor publica o envía un mensaje a un canal, cola o broker. El receptor lo procesa cuando está disponible y puede emitir una respuesta o un evento posterior.

```mermaid
sequenceDiagram
    participant P as Productor
    participant B as Broker
    participant C as Consumidor
    P->>B: Publica mensaje
    B-->>P: Aceptacion segun contrato
    Note over B,C: El consumidor puede procesarlo despues
    C->>B: Obtiene mensaje
    C->>C: Procesa trabajo
    C->>B: Confirma procesamiento
```

La confirmación del broker puede significar que el mensaje se ha aceptado o persistido, no que la operación de negocio haya terminado. El contrato debe distinguir aceptación, procesamiento y resultado.

**Ventajas**
- Desacoplamiento temporal entre productor y consumidor.
- Posibilidad de absorber picos mediante colas y procesar trabajo en segundo plano.
- Integración de consumidores que evolucionan de forma independiente.

**Costes**
- Mayor complejidad para correlacionar operaciones y conocer su estado.
- Posibles duplicados, reordenación y retrasos.
- Necesidad de gestionar reintentos, idempotencia, expiración y mensajes no procesables.

## Comparación

| Dimensión | Síncrona | Asíncrona |
|---|---|---|
| Continuación del emisor | Espera respuesta | Continúa tras la aceptación definida |
| Acoplamiento temporal | Alto | Menor |
| Latencia percibida | Incluye el tiempo de respuesta | Puede devolver aceptación rápida |
| Disponibilidad del receptor | Necesaria durante la interacción | Puede procesar más tarde si el canal conserva el mensaje |
| Complejidad | Menor en flujos simples | Mayor en estado, correlación y entrega |
| Consistencia | Puede devolver resultado inmediato | Suele requerir consistencia eventual o confirmación posterior |
| Casos típicos | Consultas y validaciones inmediatas | Notificaciones, trabajos largos, integración y eventos |

## Criterios de elección

Usa request/response cuando el consumidor necesita el resultado para continuar y la latencia esperada es compatible con la experiencia o contrato. Usa mensajería asíncrona cuando el trabajo puede completarse después, se necesita desacoplar disponibilidad o conviene absorber variaciones de carga.

Una solución híbrida puede responder con un identificador de operación y procesar el trabajo en segundo plano. El cliente consulta el estado o recibe una notificación posterior. Debe quedar claro qué significa cada respuesta y qué garantías existen.

## Consideraciones operativas

- **Timeouts**: establece límites explícitos. Un timeout no cancela necesariamente el trabajo remoto.
- **Reintentos**: aplica solo cuando repetir la operación sea seguro o exista una clave de idempotencia.
- **Idempotencia**: procesar dos veces el mismo mensaje no debe duplicar efectos de negocio no deseados.
- **Backpressure**: controla la velocidad de envío o consumo cuando la capacidad receptora es menor.
- **Correlación**: utiliza identificadores que permitan seguir una operación entre servicios.
- **Orden**: define si importa y qué mecanismo lo conserva; no presupongas orden global.
- **Errores**: distingue fallo temporal, rechazo de negocio y resultado desconocido.

## Ejemplo: solicitud de generación de informe

Si generar un informe tarda pocos milisegundos y el usuario necesita descargarlo inmediatamente, una llamada síncrona puede ser suficiente. Si tarda varios minutos, el sistema puede aceptar una solicitud, devolver un identificador y procesarla mediante una cola. La interfaz consulta el estado y ofrece el resultado cuando esté disponible.

## Límites y confusiones frecuentes

- Asíncrono no significa automáticamente más rápido; puede añadir espera total aunque reduzca el bloqueo del emisor.
- Síncrono no significa necesariamente un único hilo; describe la dependencia de respuesta en el contrato de interacción.
- Un broker no garantiza por sí solo procesamiento exactamente una vez ni orden global.
- La mensajería no elimina el acoplamiento: los esquemas, semántica y expectativas de los mensajes siguen siendo contratos.

## Enlaces

- [[MOC - Arquitectura]]
- [[API y contratos]]
- [[Estado y concurrencia]]
- [[Manejo de errores]]
- [[Eventos y mensajería]]
- [[Microservicios]]
- [[Resiliencia y tolerancia a fallos]]
- [[RFC 9110 - HTTP Semantics]]
- [[Observabilidad logs, métricas y trazas]] — seguir un flujo asíncrono exige correlación de mensajes y trazas.
- [[Transacciones y consistencia]] — la comunicación asíncrona introduce consistencia eventual.
- [[Atributos de calidad y trade-offs]] — latencia, acoplamiento y disponibilidad se equilibran al elegir el estilo.
