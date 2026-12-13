---
tipo: pattern
ambitos: [arquitectura, integracion, distribuidos]
fuentes:
  - "[[Microsoft Learn - Asynchronous messaging options]]"
  - "[[Microsoft Learn - Microservices architecture]]"
estado: draft
problema: "Difundir hechos o coordinar trabajo entre componentes sin acoplar directamente a productores y consumidores."
contexto: "Sistemas con procesos independientes, consumidores múltiples o trabajo diferido."
---


# Eventos y mensajería

Un **evento** representa un hecho que ya ha ocurrido y que otros componentes pueden necesitar conocer. La **mensajería** transporta información entre productores y consumidores mediante mensajes, colas, topics o brokers. Un evento puede transportarse como mensaje, pero no todo mensaje es un evento: un comando solicita una acción, mientras que un evento comunica un hecho.

La arquitectura dirigida por eventos (*Event-Driven Architecture*, EDA) utiliza eventos para conectar componentes que reaccionan a cambios. Su valor está en desacoplar productores y consumidores, no en convertir cualquier llamada entre módulos en un evento.

## Mensajes, comandos y eventos

| Tipo | Intención | Ejemplo |
|---|---|---|
| Comando | Solicitar que un receptor realice una acción | CapturarPago |
| Evento | Informar de un hecho ocurrido | PagoCapturado |
| Consulta | Solicitar información sin pedir un cambio | ConsultarEstadoPedido |

Los nombres de eventos suelen expresarse en pasado porque describen algo ocurrido. Un evento no debería imponer a sus consumidores qué acción concreta deben ejecutar.

## Componentes de una solución de mensajería

- **Productor**: crea y publica mensajes.
- **Canal**: medio lógico por el que circula la información.
- **Broker**: intermediario que puede almacenar, enrutar y distribuir mensajes.
- **Consumidor**: recibe y procesa mensajes.
- **Contrato de mensaje**: define esquema, semántica, versión y metadatos.
- **Suscripción**: representa el interés de un consumidor en un flujo o topic.

```mermaid
flowchart LR
    P[Productor] --> T[Topic o canal]
    T --> B[Broker]
    B --> S1[Suscripcion pedidos]
    B --> S2[Suscripcion analitica]
    S1 --> C1[Consumidor de pedidos]
    S2 --> C2[Consumidor de analitica]
```

El broker puede distribuir el evento a varios suscriptores. En una cola de trabajo con consumidores competidores, en cambio, cada mensaje suele ser procesado por una instancia del grupo, según las garantías del sistema.

## Patrones habituales

### Publish/subscribe

Un productor publica un evento sin conocer a los consumidores. El broker o canal lo distribuye a las suscripciones interesadas. Es adecuado cuando varios componentes reaccionan de manera independiente al mismo hecho.

### Queue-based load leveling

Una cola almacena temporalmente trabajo para que los consumidores lo procesen al ritmo que pueden soportar. La cola amortigua picos, pero requiere límites de capacidad, políticas de expiración y observación de profundidad y antigüedad de mensajes.

### Competing consumers

Varias instancias consumen de una cola compartida para repartir el trabajo. Deben considerarse la concurrencia, el orden, la entrega duplicada y la idempotencia.

### Event notification y event-carried state transfer

Una notificación puede contener solo el identificador de un hecho y obligar al consumidor a consultar al productor. Un evento con estado transportado incluye los datos que el consumidor necesita. La primera opción reduce duplicación de datos, pero añade llamadas; la segunda reduce consultas, pero exige gestionar versiones y datos potencialmente desactualizados.

## Garantías y problemas que deben diseñarse

| Aspecto | Pregunta de diseño |
|---|---|
| Entrega | ¿At-most-once, at-least-once u otra garantía documentada? |
| Duplicados | ¿Cómo se reconoce y procesa idempotentemente un mensaje repetido? |
| Orden | ¿Importa el orden por entidad, clave o flujo? |
| Durabilidad | ¿Qué ocurre si el consumidor o broker se reinicia? |
| Reintentos | ¿Cuántas veces, con qué intervalo y qué errores son reintentables? |
| Mensajes venenosos | ¿Cómo se aíslan mensajes que fallan repetidamente? |
| Evolución de esquema | ¿Cómo conviven productores y consumidores de versiones distintas? |
| Trazabilidad | ¿Cómo se correlacionan eventos y operaciones de negocio? |

La entrega al menos una vez puede generar duplicados. Los consumidores deben ser idempotentes o utilizar mecanismos de deduplicación apropiados. La entrega exactamente una vez depende del alcance y de las garantías concretas de la plataforma; no debe inferirse que todos los efectos externos quedan incluidos en una transacción del broker.

## Ejemplo: pedido confirmado

Cuando se confirma un pedido, el servicio de pedidos puede publicar PedidoConfirmado. Los consumidores de facturación, notificaciones y analítica reaccionan de forma independiente. El productor no necesita conocer cuántos consumidores existen.

El evento debe incluir un identificador estable, fecha, versión de esquema y datos suficientes para su propósito. Si facturación necesita datos completos del pedido, el diseño debe decidir entre incluir una instantánea o consultar una API. La decisión afecta a acoplamiento, latencia y consistencia.

## Riesgos y límites

- **Eventos como sustituto de todo contrato**: dificulta conocer quién responde y qué garantía existe.
- **Coreografía opaca**: muchos consumidores pueden generar flujos difíciles de comprender y depurar.
- **Acoplamiento por esquema**: cambios incompatibles rompen consumidores aunque no haya llamadas directas.
- **Duplicados y reordenación**: pueden alterar saldos, estados o procesos si no se diseñan.
- **Acumulación**: una cola sin consumo suficiente puede aumentar latencia y coste.
- **Eventos internos expuestos como contrato público**: filtran detalles de implementación y dificultan evolución.

## Enlaces

- [[MOC - Arquitectura]]
- [[Comunicación síncrona y asíncrona]]
- [[Microservicios]]
- [[Monolitos y sistemas distribuidos]]
- [[Resiliencia y tolerancia a fallos]]
- [[API y contratos]]
- [[Manejo de errores]]
- [[Estado y concurrencia]]
- [[Transacciones y consistencia]] — mantener coherentes la base de datos y los eventos requiere patrones específicos.
- [[Observabilidad logs, métricas y trazas]] — el seguimiento de mensajes y colas depende de la telemetría.
