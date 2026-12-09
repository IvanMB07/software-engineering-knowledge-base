# Review: API y contratos

## Puntuación global: 92/100
## Resultado: APROBADO

## Desglose por criterio

| Criterio | Peso | Score | Evidencia |
|----------|------|-------|-----------|
| Corrección técnica | 25 | 25 | Conceptos precisos (Parnas 1972, IEEE 1471), distinción API/contrato/interfaz correcta, estilos de API bien caracterizados, versionado/compatibilidad técnicamente exactos, patrones de diseño con trade-offs reales, seguridad completa (Zero Trust, OWASP API Top 10). Sin errores factuales. |
| Fundamentación y fuentes | 20 | 18 | 5 fuentes primarias citadas en frontmatter (IEEE 1471, SWEBOK, ISO/IEC 25010, Yourdon/Constantine, Parnas 1972). Atribución inline en prosa (líneas 17, 29, 101, 146). Distinción hecho/síntesis/recomendación clara. **Penalización**: Fuente `ISO/IEC 25010` en frontmatter usa slash (`ISO/IEC`) pero archivo real usa guión (`ISO-IEC`) — puede fallar resolución de wikilink. |
| Completitud | 15 | 15 | Cubre idea central sin gaps: definición, estilos, formatos, versionado, diseño, gobernanza, seguridad, ejemplos (4 completos: OpenAPI, AsyncAPI, Pact, Protobuf), confusiones frecuentes, idea clave, enlaces. Secciones temáticas completas. |
| Claridad | 15 | 15 | Resumen directo en intro (2 párrafos, no blockquote). Términos explicados/enlazados. Estructura lógica progresiva. Tablas comparativas claras. Código YAML/TypeScript/Protobuf bien formateado con comentarios explicativos. |
| Ejemplos prácticos | 10 | 10 | 4 ejemplos desarrollados y relevantes: OpenAPI 3.1 completo (Orders API), AsyncAPI 3.0 (eventos Kafka), Pact TypeScript/Jest (CDC), Protobuf/gRPC (Payments). Lenguaje/versión/supuestos indicados. No pseudocódigo. |
| Coherencia SEKB | 10 | 8 | Tipo `concept` correcto. Ámbitos válidos (diseño, arquitectura). Frontmatter `ambitos` en bloque (correcto). Frontmatter `fuentes` como wikilinks (correcto). **Penalización**: Enlace interno `[[Microservicios]]` no resuelve (archivo no existe). Enlace `[[ISO/IEC 25010...]]` usa slash vs guión en archivo real. Terminología consistente. |
| Calidad documental | 5 | 5 | YAML válido. Markdown portable. Mermaid no usado (no aplica). kebab-case en nombre archivo. Sin secciones vacías. Intro en prosa (no blockquote). Secciones con nombres temáticos (no "Contexto/Explicación"). Atribución inline en prosa (no footnotes). Sección "## Confusiones frecuentes" correcta. Sección "## Idea clave" antes de "## Enlaces". |

## Defectos críticos
- Ninguno

## Correcciones requeridas (si score < 85 o defectos no críticos)

1. **Fundamentación y fuentes (Menor)**: En frontmatter `fuentes`, cambiar `[[ISO/IEC 25010 - Calidad de sistemas y software]]` por `[[ISO-IEC 25010 - Calidad de sistemas y software]]` para coincidir con nombre real de archivo en `03-fuentes/`. Esto asegura resolución de wikilink.

2. **Coherencia SEKB (Menor)**: Eliminar o corregir enlace `[[Microservicios]]` en sección "## Enlaces" (línea 701) — no existe nota correspondiente en `02-conocimiento/`. O crear la nota si es concepto relevante, o reemplazar por enlace existente (ej. `[[Patrones de arquitectura]]` si existe, o remover).

## Fortalezas
- Nota excepcionalmente completa y bien estructurada, cubriendo teoría, práctica, tooling y gobernanza.
- 4 ejemplos concretos, reales y variados (REST, Event-driven, CDC, RPC) que demuestran aplicabilidad inmediata.
- Tablas comparativas de alta utilidad (estilos, formatos, versionado, patrones, seguridad, gobernanza).
- Distinción conceptual precisa API/Contrato/Interfaz fundamentada en Parnas 1972 e IEEE 1471.
- Cobertura de seguridad integral (AuthN/AuthZ, Rate Limiting, WAF, Zero Trust, OWASP API Top 10).
- Modelo de madurez de gobernanza accionable (5 niveles).
- Sección "Confusiones frecuentes" de alto valor pedagógico.
- Cumple checks de estilo SEKB casi en su totalidad.

## Observaciones adicionales
- La nota está lista para publicación tras las dos correcciones menores arriba.
- El enlace `[[Manejo de errores]]` resuelve a `02-conocimiento/practicas/manejo-de-errores.md` (nombre kebab-case) — el wikilink usa espacios, lo cual es correcto en SEKB.
- Los enlaces a MOCs (`[[MOC - Arquitectura]]`, `[[MOC - Diseño y Construcción]]`, `[[MOC - Seguridad]]`) resuelven correctamente.
- Se sugiere considerar añadir referencia a `[[Patrones de arquitectura]]` o similar en lugar de `[[Microservicios]]` roto.
- La nota supera holgadamente el umbral de 85/100. Calidad editorial y técnica de nivel de referencia.