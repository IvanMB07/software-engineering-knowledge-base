---
tipo: source
ambitos: [datos, bases-de-datos, distribuidos]
estado: draft
autor: "PostgreSQL Global Development Group"
titulo: "PostgreSQL Documentation — Transaction Isolation"
url: https://www.postgresql.org/docs/current/transaction-iso.html
fecha_consulta: 2026-12-12
tipo_fuente: documentation
aliases:
  - "PostgreSQL transaction isolation"
---

# PostgreSQL Documentation — Transaction Isolation

## Referencia bibliográfica

PostgreSQL Global Development Group. *PostgreSQL Documentation*, capítulo 13.2, Transaction Isolation, versión documentada en la rama current.

## Afirmaciones respaldadas

- PostgreSQL implementa READ UNCOMMITTED con el comportamiento de READ COMMITTED.
- En PostgreSQL, REPEATABLE READ evita lecturas fantasma mediante su aislamiento basado en snapshots.
- SERIALIZABLE detecta determinados conflictos de serialización y puede abortar una transacción con serialization_failure; la aplicación debe estar preparada para reintentar la transacción completa.

## Límites

Estas garantías describen PostgreSQL y no deben extrapolarse a otros motores SQL ni a todas sus versiones sin contrastar su documentación.

## Fuente primaria

- https://www.postgresql.org/docs/current/transaction-iso.html
