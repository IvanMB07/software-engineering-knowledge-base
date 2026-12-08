# Modelo de metadatos

El frontmatter describe la identidad, clasificación y estado de una nota. Debe ser breve, válido y coherente con el contenido.

## Propiedades comunes

| Propiedad | Obligatoria | Regla |
|---|---:|---|
| tipo | Sí | Exactamente uno de los 15 tipos permitidos. |
| ambitos | Sí | Lista de uno a cuatro ámbitos controlados. |
| estado | Sí | inbox, draft, validated o deprecated. |
| fuentes | Según contenido | Lista de enlaces a notas source. Puede ser vacía. |
| revisado | Desde validated | Fecha ISO de la última revisión. |

No uses propiedades vacías que no correspondan. version solo aparece cuando una afirmación depende de una versión concreta.

## Estados

- inbox: idea sin clasificar o pendiente de procesamiento.
- draft: nota estructurada pero todavía no revisada.
- validated: revisada por contenido, clasificación, enlaces y evidencia.
- deprecated: conservada por trazabilidad, pero ya no recomendada.

## Reglas de validación

Una nota validated debe tener:

1. tipo correcto;
2. ámbitos válidos;
3. alcance delimitado;
4. contenido comprensible sin contexto privado;
5. evidencia apropiada;
6. enlaces comprobables;
7. versión registrada si resulta relevante.

## Ejemplo mínimo

```yaml
---
tipo: concept
ambitos:
  - arquitectura
estado: draft
fuentes: []
revisado: 2026-12-08
---
```
