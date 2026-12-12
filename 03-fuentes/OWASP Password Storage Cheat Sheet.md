---
tipo: source
ambitos: [seguridad, tecnologias]
estado: draft
autor: "OWASP Foundation"
titulo: "OWASP Password Storage Cheat Sheet"
url: https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html
fecha_consulta: 2026-12-12
tipo_fuente: guide
---

# OWASP Password Storage Cheat Sheet

## Alcance

Guía práctica para almacenar verificadores de contraseñas mediante funciones de derivación adaptativas, sales únicas y parámetros de coste ajustados a la capacidad del sistema.

## Afirmaciones respaldadas

- No almacenar contraseñas en texto plano ni mediante hashes rápidos de propósito general.
- Preferir Argon2id para nuevos sistemas cuando esté disponible; considerar scrypt o bcrypt para escenarios compatibles y PBKDF2 cuando existan requisitos FIPS.
- La selección y los parámetros deben probarse en el entorno objetivo y revisarse con la evolución de hardware y recomendaciones.

## Límites

Los parámetros de coste son recomendaciones sujetas a cambios y deben contrastarse con la versión vigente de la guía y la capacidad del sistema.

## Fuente primaria

- https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html
