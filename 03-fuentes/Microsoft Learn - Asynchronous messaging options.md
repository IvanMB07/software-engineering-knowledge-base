---
tipo: source
ambitos:
  - arquitectura
  - integracion
  - distribuidos
estado: draft
autor: Microsoft
titulo: Asynchronous Messaging Options
url: https://learn.microsoft.com/en-us/azure/architecture/guide/technology-choices/messaging
fecha_consulta: 2026-12-11
tipo_fuente: official_documentation
---

# Microsoft Learn — Asynchronous Messaging Options

## Referencia

Microsoft Learn, Azure Architecture Center, *Asynchronous Messaging Options*.

## Resumen

Guía sobre mensajería asíncrona, productores, consumidores, brokers, colas, topics y subscriptions. Distingue comandos —que solicitan una acción— de eventos —que notifican que algo ha ocurrido—.

## Afirmaciones respaldadas

- Un broker puede desacoplar temporalmente productores y consumidores.
- Las colas y los mecanismos publish/subscribe responden a necesidades distintas.
- La entrega al menos una vez puede producir duplicados; los consumidores deben considerar idempotencia.
- La durabilidad, orden, expiración, reintentos y dead-letter queues dependen de las garantías y configuración del sistema de mensajería.

## Límites

Las garantías concretas varían entre brokers y configuraciones. No deben atribuirse a toda tecnología de mensajería las propiedades de un producto específico.

## Enlaces

- [[Comunicación síncrona y asíncrona|Comunicación síncrona y asíncrona]]
- [[Eventos y mensajería|Eventos y mensajería]]
- [[Microservicios]]
- [[Resiliencia y tolerancia a fallos|Resiliencia y tolerancia a fallos]]
