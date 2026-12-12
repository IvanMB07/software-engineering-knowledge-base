---
tipo: source
ambitos: [datos, distribuidos, arquitectura]
estado: draft
autor: "Giuseppe DeCandia et al."
titulo: "Dynamo: Amazon's Highly Available Key-value Store"
url: https://www.amazon.science/publications/dynamo-amazons-highly-available-key-value-store
anio_publicacion: 2007
fecha_consulta: 2026-12-12
tipo_fuente: conference-paper
aliases:
  - "Amazon Dynamo 2007"
  - "Dynamo paper"
---

# Dynamo: Amazon's Highly Available Key-value Store

## Referencia bibliográfica

DeCandia, G. et al. (2007). "Dynamo: Amazon's Highly Available Key-value Store". *Proceedings of the 21st ACM Symposium on Operating Systems Principles (SOSP)*.

## Resumen

Artículo que describe el diseño de Dynamo, un almacén clave-valor distribuido orientado a alta disponibilidad, con particionamiento, replicación, versionado de objetos y resolución de conflictos asistida por la aplicación.

## Afirmaciones respaldadas

- Dynamo combina particionamiento y replicación para distribuir datos y soportar fallos.
- El diseño acepta conflictos y utiliza mecanismos de versionado y resolución para gestionar determinadas situaciones de concurrencia y fallo.

## Límites

Dynamo es un diseño concreto de Amazon y no debe generalizarse a todas las bases de datos NoSQL ni confundirse con Amazon DynamoDB, un servicio posterior con características propias.

## Enlaces

- [[Replicación y particionamiento]]
- [[Bases de datos relacionales y no relacionales]]
