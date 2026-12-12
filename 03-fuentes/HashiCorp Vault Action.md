---
tipo: source
ambitos: [seguridad, herramientas, devops]
estado: draft
autor: "HashiCorp"
titulo: "HashiCorp Vault Action — GitHub Actions"
url: https://github.com/hashicorp/vault-action
fecha_consulta: 2026-12-12
tipo_fuente: official_documentation
aliases:
  - "vault-action"
---

# HashiCorp Vault Action — GitHub Actions

## Alcance

Acción oficial de HashiCorp para autenticar workflows de GitHub Actions contra Vault y obtener secretos como variables de entorno de los pasos posteriores.

## Afirmaciones respaldadas

- La acción admite métodos de autenticación configurables, incluido JWT.
- El parámetro secrets permite indicar rutas y claves de Vault que se exportan como variables de entorno.
- exportEnv está habilitado por defecto; los secretos se pueden utilizar en pasos posteriores sin copiarlos a archivos del repositorio.
- Para autenticación OIDC/JWT deben configurarse la confianza y el rol en Vault, y concederse id-token: write al job de GitHub Actions.

## Límites

La sintaxis, los parámetros y el comportamiento dependen de la versión de la acción y de la configuración de Vault. Fijar la acción a un SHA completo verificado y revisar su documentación antes de utilizarla.

## Fuente primaria

- https://github.com/hashicorp/vault-action
