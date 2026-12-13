---
tipo: concept
ambitos: [fundamentos, arquitectura]
estado: draft
---

# Modelo de metadatos

El frontmatter identifica, clasifica y mantiene una nota. Usa YAML válido, nombres exactos y solo datos que correspondan.

## Propiedades comunes

| Propiedad | Regla |
|---|---|
| tipo | Obligatoria; exactamente uno de los 15 tipos. |
| ambitos | Obligatoria; lista de 1–4 valores del vocabulario controlado. |
| estado | Obligatoria; inbox, draft, validated o deprecated. |
| fuentes | **Obligatoria** para tipos versionables (technology, tool, standard, configuration, procedure, pattern, architecture, case-study, decision); lista de enlaces a notas source. Opcional para concept, principle, practice, methodology, map, source. |
| revisado | Fecha ISO YYYY-MM-DD de revisión sustantiva; obligatoria al pasar a validated. |

version y propiedades específicas son condicionales. No rellenes propiedades vacías. No uses relacionado_con; usa enlaces Markdown normales.

## Estados

- inbox: entrada pendiente de clasificar o desarrollar.
- draft: contenido en preparación o pendiente de comprobación.
- validated: revisado según los criterios documentados, con evidencia suficiente para su naturaleza.
- deprecated: obsoleto o sustituido; se conserva por trazabilidad.

## Propiedades específicas por tipo

Estas propiedades son candidatas condicionales, no un formulario obligatorio. Añade solo las que ayuden a recuperar, comparar o mantener la nota. No dupliques en metadatos información que pertenece al cuerpo.

| tipo | Propiedades específicas posibles |
|---|---|
| concept | sinonimos, nivel |
| principle | aplicabilidad, trade_offs |
| pattern | problema, contexto, consecuencias, implementaciones |
| practice | objetivo, frecuencia, indicadores |
| methodology | alcance, roles, artefactos, etapas |
| architecture | estilo, contexto, atributos_calidad, restricciones |
| technology | categoria, version, licencia, ecosistema |
| tool | categoria, version, plataformas, licencia |
| standard | organismo, version, alcance, estado_oficial |
| procedure | precondiciones, entradas, salidas, riesgos |
| configuration | tecnologia, version, entorno, archivos_afectados |
| case-study | contexto, problema, solucion, resultado |
| decision | fecha, contexto, alternativas, consecuencias, estado_decision |
| map | alcance, notas_principales |
| source | autor, titulo, url, fecha_publicacion, fecha_consulta, tipo_fuente |

Usa identificadores YAML estables en minúsculas y snake_case cuando tengan varias palabras. Las fechas deben usar YYYY-MM-DD. Las listas son YAML, no texto separado por comas. Para atributos de calidad usa vocabulario legible y consistente.

## version

Registra version cuando una instrucción, API, configuración, comportamiento o afirmación depende de una versión. Indica el producto al que pertenece, mediante version_producto u otra propiedad específica si el contexto no queda claro. No añadas version a conceptos atemporales.

## Ejemplos

Nota general sin fuente externa obligatoria:

```yaml
---
tipo: concept
ambitos:
  - arquitectura
estado: draft
---
```

Nota dependiente de versión, contrastada y validada:

```yaml
---
tipo: configuration
ambitos:
  - herramientas
  - calidad
estado: validated
revisado: 2026-12-08
tecnologia: ESLint
version: "9"
entorno: Node.js
fuentes:
  - "[[ESLint - documentación oficial]]"
---
```

No marques validated por el mero hecho de que los campos estén completos. La evidencia y revisión deben ser apropiadas al contenido.
