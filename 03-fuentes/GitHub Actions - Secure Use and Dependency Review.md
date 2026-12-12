---
tipo: source
ambitos: [seguridad, herramientas, devops]
estado: draft
autor: "GitHub"
titulo: "GitHub Actions Documentation — Secure Use and Dependency Review"
url: https://docs.github.com/en/actions/reference/security/secure-use
fecha_consulta: 2026-12-12
tipo_fuente: official_documentation
---

# GitHub Actions — Secure Use and Dependency Review

## Alcance

Documentación oficial de GitHub sobre la protección de workflows, permisos del token, dependencias de acciones y análisis de cambios de dependencias en pull requests.

## Afirmaciones respaldadas

- Para repositorios sin un lockfile de dependencias de workflows, GitHub recomienda fijar las acciones de terceros a un SHA completo y verificar que procede del repositorio de origen.
- Deben declararse permisos mínimos para GITHUB_TOKEN mediante la clave permissions.
- Dependency Review Action puede detectar vulnerabilidades introducidas por cambios de dependencias en pull requests y aplicar umbrales de severidad configurados.
- La Dependency Review Action requiere que el repositorio tenga habilitado el grafo de dependencias para disponer de los datos correspondientes.

## Fuentes primarias

- https://docs.github.com/en/actions/reference/security/secure-use
- https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/manage-your-dependency-security/configure-dependency-review-action
