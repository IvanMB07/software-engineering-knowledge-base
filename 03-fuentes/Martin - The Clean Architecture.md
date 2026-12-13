---
tipo: source
ambitos:
  - arquitectura
  - diseno
estado: draft
autor: Robert C. Martin
titulo: The Clean Architecture
url: https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html
fecha_publicacion: 2012-08-13
fecha_consulta: 2026-12-11
tipo_fuente: primary_article
aliases:
  - "Martin, R. C. - Clean Architecture / Agile Software Development"
---

# Robert C. Martin — The Clean Architecture

## Referencia bibliográfica

Martin, R. C. (2012). *The Clean Architecture*. The Clean Coder Blog.

## Resumen

El artículo presenta una arquitectura organizada alrededor de políticas y reglas de negocio, con mecanismos externos situados en capas exteriores. Su regla central establece que las dependencias del código deben apuntar hacia dentro, hacia políticas de mayor nivel.

## Afirmaciones respaldadas

- Las capas interiores no deben depender de nombres o detalles definidos en las capas exteriores.
- Las fronteras se cruzan mediante abstracciones y mecanismos como inversión de dependencias.
- Las capas y círculos del diagrama son esquemáticos; no existe obligación de utilizar exactamente cuatro círculos.

## Límites

Es una propuesta arquitectónica, no una norma ni una receta que deba aplicarse a todos los sistemas. La separación puede añadir mapeos, interfaces y complejidad que deben justificarse por las necesidades del dominio.

## Enlaces

- [[Arquitecturas en capas, hexagonal y limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[Límites, módulos y dependencias|Límites, módulos y dependencias]]
- [[Abstracción, modularidad y separación de responsabilidades]]
