---
tipo: source
ambitos: [seguridad, tecnologias]
estado: draft
autor: "OpenID Foundation"
titulo: "OpenID Connect Core 1.0"
url: https://openid.net/specs/openid-connect-core-1_0.html
fecha_consulta: 2026-12-12
tipo_fuente: especificacion
aliases:
  - "OpenID Connect"
  - "OIDC Core 1.0"
---

# OpenID Connect Core 1.0

## Alcance

Especificación de la capa de identidad construida sobre OAuth 2.0. Define autenticación de usuarios finales, ID Tokens y mecanismos de obtención de información de identidad.

## Afirmaciones respaldadas

- OIDC añade una capa de autenticación e identidad sobre OAuth 2.0.
- El ID Token comunica afirmaciones de autenticación e identidad al cliente; no debe confundirse con un access token.
- La validación del ID Token debe comprobar emisor, audiencia, firma, expiración y los parámetros del flujo aplicable.

## Fuente primaria

- https://openid.net/specs/openid-connect-core-1_0.html
