---
tipo: source
ambitos: [calidad, testing]
estado: draft
autor: "Ham Vocke"
titulo: "The Practical Test Pyramid"
url: https://martinfowler.com/articles/practical-test-pyramid.html
fecha_publicacion: 2018-02-26
fecha_consulta: 2026-12-12
tipo_fuente: articulo
aliases:
  - "The Practical Test Pyramid"
  - "Test Pyramid"
---

# The Practical Test Pyramid

## Alcance

Artículo de Ham Vocke publicado en el sitio de Martin Fowler que desarrolla la metáfora de la pirámide de pruebas y sus implicaciones para pruebas unitarias, de integración, de contrato y de aceptación/E2E.

## Afirmaciones respaldadas

- La pirámide es una heurística para distribuir pruebas por granularidad, coste y velocidad de feedback; no una proporción universal.
- Las pruebas de integración deben validar límites reales con dependencias externas o test doubles fieles.
- Las pruebas E2E suelen ser más lentas, frágiles y costosas de mantener; conviene concentrarlas en recorridos de alto valor.
- La aceptación del comportamiento del usuario es ortogonal a la capa técnica donde se ejecuta la prueba.

## Fuente primaria

- https://martinfowler.com/articles/practical-test-pyramid.html
