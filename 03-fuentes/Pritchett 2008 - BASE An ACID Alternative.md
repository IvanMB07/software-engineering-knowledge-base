---
tipo: source
ambitos: [datos, distribuidos, arquitectura]
estado: draft
autor: "Dan Pritchett"
titulo: "BASE: An ACID Alternative"
url: https://www.cs.cornell.edu/courses/cs5412/2012sp/papers/p48-pritchett.pdf
anio_publicacion: 2008
fecha_consulta: 2026-12-12
tipo_fuente: article
aliases:
  - "Pritchett 2008"
  - "BASE"
---

# BASE: An ACID Alternative

## Referencia bibliográfica

Pritchett, D. (2008). "BASE: An ACID Alternative". *ACM Queue*, 6(3), mayo/junio de 2008, pp. 48–55.

## Resumen

Artículo que describe el modelo BASE (Basically Available, Soft state, Eventually consistent) como enfoque para diseñar aplicaciones que relajan determinadas garantías de consistencia entre grupos funcionales de datos distribuidos.

## Afirmaciones respaldadas

- BASE describe una estrategia de diseño que acepta estados temporalmente inconsistentes y convergencia eventual.
- La relajación de consistencia exige analizar las invariantes del dominio y las expectativas de los usuarios; no es una propiedad gratuita ni adecuada para todas las operaciones.

## Límites

No debe presentarse BASE como una taxonomía formal equivalente a ACID ni como una propiedad universal de las bases de datos NoSQL. El artículo es de 2008 y sus ejemplos no describen todas las capacidades actuales de los motores.

## Enlaces

- [[Transacciones y consistencia]]
- [[Replicación y particionamiento]]
