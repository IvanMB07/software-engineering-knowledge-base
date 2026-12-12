---
tipo: source
ambitos: [seguridad, tecnologias]
estado: draft
autor: "OWASP Foundation"
titulo: "Password Storage Cheat Sheet"
url: https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html
fecha_consulta: 2026-12-12
tipo_fuente: guia
aliases:
  - "OWASP Password Storage Cheat Sheet"
---

# OWASP Password Storage Cheat Sheet

## Alcance

Guía de OWASP para almacenar contraseñas de forma segura mediante funciones de derivación diseñadas para dificultar ataques offline.

## Afirmaciones respaldadas

- No almacenar contraseñas en texto claro ni cifrarlas de forma reversible para autenticación ordinaria.
- Preferir Argon2id para nuevos sistemas; considerar scrypt, bcrypt o PBKDF2 según compatibilidad y requisitos de cumplimiento.
- Utilizar sal única por contraseña y parámetros de coste ajustados al entorno.
- No utilizar hashes rápidos genéricos como SHA-256 sin una construcción de almacenamiento de contraseñas adecuada.

## Fuente primaria

- https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html
