---
tipo: concept
ambitos: [fundamentos, documentacion]
estado: draft
---

# Guía de redacción

## Propósito y profundidad

Cada nota debe resolver una duda, explicar una idea o apoyar una acción concreta. No hay una duración ni una cantidad de palabras obligatoria. La nota debe tener suficiente contexto y explicación para que el lector comprenda y pueda utilizar el conocimiento, sin acumular detalles secundarios que dificulten la lectura.

Antes de cerrar una nota, comprueba ambos extremos: ¿queda algo esencial sin explicar?, ¿hay contenido que no ayuda a comprender, decidir o actuar? Añade lo primero y recorta lo segundo. Si el tema contiene varias ideas autónomas, crea una nota principal que explique el panorama y enlaces a notas especializadas.

## Estructura flexible

Según el tipo y el propósito, puede ser útil incluir:

- resumen o definición inicial;
- contexto y motivación;
- explicación de cómo funciona o por qué importa;
- ejemplo desarrollado, analogía, pasos o código;
- límites, alternativas, errores o trade-offs;
- implicaciones prácticas;
- enlaces a conceptos relacionados.

No son secciones obligatorias. Usa encabezados que expliquen el contenido y elimina los que no aporten.

## Recursos visuales

Usa un recurso visual cuando explique una estructura, flujo, comparación, relación causal o evolución mejor que el texto solo.

- Prioriza Mermaid para diagramas de flujo, secuencias, dependencias y arquitectura sencilla; permanece editable como texto y se integra con Markdown.
- Usa tablas para comparar pocas alternativas o resumir correspondencias.
- Usa imágenes o capturas cuando los detalles visuales sean relevantes y no se representen bien con diagramas.
- Cada visual debe tener un propósito, un título o contexto y una explicación textual breve que lo haga comprensible fuera del gráfico.
- Mantén una alternativa textual útil para accesibilidad y portabilidad.
- Para imágenes externas, conserva fuente, autoría o licencia cuando se conozca. No copies material protegido sin permiso.
- No añadas imágenes decorativas por cumplir una cuota.

## Títulos y terminología

Usa un título específico y fácil de buscar. Incluye siglas o sinónimos en el texto cuando ayuden a encontrar la nota. Explica términos especializados en su primera aparición o enlázalos.

## Convención de nombres de archivo

Para mantener el grafo de Obsidian limpio y predecible:

- **Notas de contenido**: `kebab-case` descriptivo → `software-ingenieria-software.md`, `patron-retry.md`, `config-eslint-node.md`
- **MOCs**: `MOC-<ambito>.md` → `MOC-arquitectura.md`, `MOC-testing.md`
- **Plantillas**: `plantilla-<tipo>.md` → `plantilla-concept.md` (en `04-plantillas/`)
- **Fuentes**: `source-<autor>-<año>-<tema>.md` → `source-ieee-1990-glosario.md`

Evita espacios, acentos, mayúsculas y caracteres especiales en nombres de archivo. El título legible va en el frontmatter y encabezado H1.

## Ejemplos y código

Incluye ejemplos suficientes para hacer comprensible la idea. El código debe indicar lenguaje y supuestos; señala versión si el comportamiento depende de ella. No inventes ejecución ni presentes pseudocódigo como probado.

## Enlaces y fuentes

Enlaza notas existentes con sintaxis Markdown compatible con Obsidian. Prefiere relaciones explicativas a listas arbitrarias. Registra fuentes rastreables y coloca la cita cerca de la afirmación que respalda.

## Notas generadas con IA

La IA entrega la nota completa en estado adecuado, con clasificación, frontmatter, evidencia y enlaces. El usuario no debería tener que completar manualmente la estructura o corregir metadatos previsibles. La incertidumbre factual sí debe quedar visible y mantener la nota en draft.
