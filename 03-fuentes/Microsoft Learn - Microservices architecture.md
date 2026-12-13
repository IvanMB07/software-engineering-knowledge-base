---
tipo: source
ambitos:
  - arquitectura
  - distribuidos
  - cloud
estado: draft
autor: Microsoft
titulo: Microservices Architecture Style
url: https://learn.microsoft.com/en-us/azure/architecture/guide/architecture-styles/microservices
fecha_consulta: 2026-12-11
tipo_fuente: official_documentation
---

# Microsoft Learn — Microservices Architecture Style

## Referencia

Microsoft Learn, Azure Architecture Center, *Microservices Architecture Style*.

## Resumen

Guía sobre la descomposición de sistemas en servicios autónomos organizados alrededor de capacidades de negocio o contextos delimitados. Trata límites, ownership de datos, APIs, despliegue, observabilidad y resiliencia.

## Afirmaciones respaldadas

- Los límites de servicio deben reflejar capacidades de negocio y bounded contexts, no únicamente entidades técnicas.
- Compartir esquemas de base de datos o acoplar contratos internos aumenta el acoplamiento entre servicios.
- La granularidad excesiva y la comunicación demasiado frecuente entre servicios pueden reducir rendimiento y autonomía.
- La operación de microservicios requiere automatización, monitorización y aislamiento de fallos.

## Límites

La guía describe recomendaciones de diseño y operación; no demuestra que microservicios sean superiores a un monolito modular ni proporciona una granularidad universal.

## Enlaces

- [[Microservicios]]
- [[Monolitos y sistemas distribuidos|Monolitos y sistemas distribuidos]]
- [[Comunicación síncrona y asíncrona|Comunicación síncrona y asíncrona]]
- [[Resiliencia y tolerancia a fallos|Resiliencia y tolerancia a fallos]]
