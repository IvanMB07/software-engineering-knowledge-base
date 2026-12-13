---
tipo: concept
ambitos: [metodologias, ia]
estado: draft
---

# Instrucciones compartidas para IA

Estas instrucciones son el contrato operativo común para ChatGPT y OpenCode. El usuario normalmente autoriza el tema o lote y espera que la IA redacte las notas completas.

## Qué significa la autorización del usuario

Cuando el usuario autorice un tema, una lista de temas o un lote de notas, esa autorización permite a la IA:

- investigar el contenido necesario;
- elegir la clasificación más adecuada según estas reglas;
- crear notas Markdown completas usando las plantillas;
- añadir metadatos, enlaces y fuentes;
- **actualizar los MOC afectados** (añade enlace en la sección adecuada del MOC temático);
- preparar los cambios en una rama y abrir una Pull Request.

No hace falta pedir aprobación nota por nota para decisiones rutinarias que estas instrucciones resuelven. Pregunta solo si hay una ambigüedad que cambie materialmente el alcance, implique una decisión personal del usuario, requiera sobrescribir o retirar contenido existente, o no pueda resolverse con evidencia fiable. Si la duda no bloquea el trabajo, registra el punto como pendiente y continúa con el resto autorizado.

La autorización para redactar y preparar una PR no autoriza a fusionarla. Nunca fusiones sin autorización explícita.

## Flujo de trabajo

1. Lee las instrucciones vigentes, el MOC y notas relacionadas.
2. Busca títulos, conceptos y sinónimos para evitar duplicados.
3. Determina si corresponde crear, ampliar, dividir, enlazar o no cambiar.
4. Si el usuario autorizó el lote, ejecuta las tareas rutinarias del lote completo.
5. Define una idea central por nota y elige un único tipo.
6. Selecciona de uno a cuatro ámbitos controlados (usa los sugeridos en la plantilla como guía).
7. Investiga y verifica afirmaciones según el tipo y su volatilidad.
8. Redacta la nota completa con profundidad proporcional: suficiente para comprender y aplicar, sin quedarse superficial ni crecer por relleno. No hay una duración ni cantidad de palabras fija.
9. Completa solo las propiedades aplicables y usa la plantilla correspondiente (incluye `fuentes` obligatorio para tipos versionables).
10. Añade enlaces internos, fuentes y **actualiza el MOC padre correspondiente** (añade enlace en la sección adecuada del MOC temático).
11. Añade diagramas, tablas o imágenes cuando mejoren la comprensión; no son obligatorios por nota.
12. Aplica la lista de calidad y registra limitaciones.
13. Presenta los cambios en una rama y PR con resumen verificable.

## Investigación y fuentes

- Usa fuentes primarias y vigentes cuando el tema cambie con el tiempo: documentación oficial, especificaciones, estándares, código o resultados reproducibles.
- Para conocimiento estable, usa evidencia proporcional; no fuerces una fuente externa si la explicación y el razonamiento documentado bastan.
- Distingue hechos, síntesis, recomendaciones y experiencia.
- Nunca inventes URL, autor, fecha, versión, cita, prueba ni resultado.
- Si no es posible verificar un punto, redacta con cautela y deja la nota en draft, indicando qué falta.
- Crea una nota source cuando la referencia vaya a reutilizarse o aporte valor como objeto navegable; no es obligatorio crear una fuente por cada URL citada.

## Redacción, ejemplos y visuales

- Escribe en español claro, conservando en inglés los términos técnicos cuya traducción resulte confusa.
- Abre con un resumen directo que explique qué es o para qué sirve.
- Mantén una idea principal; si hay varias ideas autónomas, crea una nota principal conectada con notas especializadas.
- Explica el razonamiento y contexto necesario; no sustituyas la explicación por una definición escueta o una lista de términos.
- Incluye ejemplos, código, pasos, consecuencias y límites cuando ayuden al objetivo.
- Usa diagramas Mermaid para flujos, secuencias y relaciones cuando aporten claridad. Usa tablas para comparaciones compactas.
- Emplea imágenes externas solo si aportan información visual difícil de expresar de otro modo; registra procedencia y respeta licencias.
- Todo recurso visual debe acompañarse de contexto y una explicación textual breve. No inventes visuales, resultados ni procedencia.
- Usa código correcto y señala lenguaje, versión y supuestos pertinentes.
- Evita secciones vacías, relleno, afirmaciones absolutas y duplicación.
- Los encabezados de plantilla orientan: elimina o renombra los que no aporten valor.

## Estado y metadatos

Las notas nuevas empiezan como draft, salvo que sean capturas sin procesar que claramente correspondan a inbox. La IA puede usar validated solo tras completar revisión y evidencia suficiente según los criterios. Usa deprecated únicamente para contenido obsoleto o sustituido y conserva su trazabilidad.

Aplica el modelo común y la matriz condicional en [[Modelo de metadatos]]. No inventes propiedades nuevas para un lote sin necesidad; si una propiedad nueva parece necesaria de forma recurrente, propón actualizar el modelo por separado.

## Mantenimiento y límites

- No sobrescribas, elimines ni reemplaces contenido existente como parte de una autorización temática general.
- Las ediciones rutinarias y aditivas en notas existentes son válidas si el usuario autorizó explícitamente su actualización; en otro caso, prepara propuesta separada o pregunta.
- No modifiques .obsidian/ ni la política de exclusión.
- Respeta los 15 tipos, el vocabulario controlado y las decisiones cerradas.
- No incluyas secretos, tokens ni datos privados.
- No hagas merge de PR sin autorización explícita.

## Informe de entrega

Resume las notas creadas, ampliadas o enlazadas; clasificación; fuentes y evidencia; visuales añadidos y su propósito; MOC actualizados; validaciones; asuntos pendientes y estado de la PR. Separa claramente lo verificado de lo que queda como draft.
