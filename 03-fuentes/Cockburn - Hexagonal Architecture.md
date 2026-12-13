---
tipo: source
ambitos:
  - arquitectura
  - diseno
  - testing
estado: draft
autor: Alistair Cockburn
titulo: The Hexagonal (Ports and Adapters) Architecture
url: https://alistair.cockburn.us/hexagonal-architecture/
fecha_publicacion: 2005-09-04
fecha_consulta: 2026-12-11
tipo_fuente: primary_article
---

# Alistair Cockburn — The Hexagonal (Ports and Adapters) Architecture

## Referencia bibliográfica

Cockburn, A. (2005). *The Hexagonal (Ports and Adapters) Architecture*. Humans and Technology Technical Report 2005.02.

## Resumen

El artículo original presenta Ports and Adapters, también denominada arquitectura hexagonal. Propone aislar el interior de la aplicación de tecnologías externas mediante puertos que expresan conversaciones con propósito y adaptadores que traducen los protocolos o mecanismos concretos.

## Afirmaciones respaldadas

- La aplicación puede ser conducida por distintos actores o mecanismos a través de puertos.
- Los adaptadores traducen entre los protocolos externos y las interfaces de la aplicación.
- El hexágono es una representación visual de múltiples lados de interacción; el número seis no constituye una regla estructural.

## Notas derivadas

La arquitectura hexagonal ayuda a aislar lógica de aplicación de interfaces, persistencia y servicios externos. No exige una cantidad fija de puertos ni una jerarquía literal de seis componentes.

## Enlaces

- [[Arquitecturas en capas, hexagonal y limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[Límites, módulos y dependencias|Límites, módulos y dependencias]]
- [[API y contratos|API y contratos]]
- [[Patrones de diseño|Patrones de diseño]]
