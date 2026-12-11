---
tipo: concept
ambitos:
  - calidad
  - gestion
estado: draft
---

# Guía de auditoría

El script audit.ps1 realiza comprobaciones estáticas sobre la estructura de la bóveda. Detecta determinados incumplimientos de metadatos y errores frecuentes de Markdown/Mermaid.

La auditoría informa de problemas; no certifica la corrección técnica o conceptual de las notas. Tampoco sustituye la previsualización en Obsidian ni un parser completo de Mermaid.

## Uso

Ejecuta desde la raíz de la bóveda:

```powershell
.\07-auditoria\audit.ps1
```

Para indicar una ruta explícita:

```powershell
.\07-auditoria\audit.ps1 -VaultPath "C:\ruta\a\la\boveda"
```

El script admite el parámetro -Fix:

```powershell
.\07-auditoria\audit.ps1 -Fix
```

**Precaución:** -Fix modifica archivos. Utilízalo con el repositorio limpio o después de crear un commit, y revisa siempre el diff antes de aceptar las modificaciones.

## Comprobaciones implementadas

### Metadatos

- Comprueba que el tipo pertenece a los 15 tipos admitidos.
- Comprueba la presencia de ámbitos, salvo las excepciones previstas para plantillas.
- Comprueba que el estado pertenece a inbox, draft, validated o deprecated.
- Comprueba la presencia de fuentes en los tipos versionables definidos por el script.

### Markdown

- Comprueba que el número de delimitadores de bloques cercados sea par.
- Detecta marcadores de callout mal formados que no aparecen en la forma de cita esperada.

### Mermaid

- Comprueba el cierre y delimitación de bloques Mermaid.
- Comprueba que la primera declaración pertenece a la lista de tipos reconocidos por el script.
- Detecta bloques vacíos.
- Comprueba el equilibrio numérico entre declaraciones subgraph y líneas end.
- Detecta determinados paréntesis sin comillas en etiquetas de nodos.
- Detecta un patrón concreto de referencias que parecen omitir guiones bajos en identificadores de subgraphs.

Estas comprobaciones son heurísticas. Pueden no detectar errores válidos de sintaxis o producir falsos positivos en construcciones Mermaid no contempladas.

## Comportamiento de -Fix

El modo de corrección aplica cambios limitados de metadatos:

| Situación | Acción del script |
|---|---|
| Tipo ausente o inválido | Infiere un tipo según la carpeta y actualiza campos básicos |
| Ámbitos ausentes o vacíos | Propone ámbitos según el tipo |
| Estado ausente o inválido | Establece draft |
| Falta fuentes en un tipo versionable | Añade una lista vacía |

Las propuestas de ámbitos requieren revisión. Añadir fuentes: [] no aporta evidencia ni satisface por sí solo la calidad documental exigida para validar una nota.

## Comprobaciones que no implementa actualmente

El script no realiza de forma integral:

- Validación completa del YAML mediante un parser.
- Resolución de todos los enlaces internos de Obsidian.
- Detección semántica de duplicados.
- Detección y evaluación de notas aisladas.
- Verificación de la existencia o calidad de cada fuente.
- Evaluación de evidencia suficiente para notas validated.
- Análisis de obsolescencia.
- Validación completa de Mermaid mediante su parser oficial.
- Evaluación de la corrección conceptual o técnica del contenido.

Estas tareas requieren comprobaciones adicionales o revisión humana. No deben darse por superadas por el mero hecho de que el script termine sin warnings.

## Interpretación del resultado

Un resultado sin incidencias significa únicamente que no se han detectado problemas en las reglas implementadas por esta versión del script.

La calidad del conocimiento se revisa aparte mediante [[05-gobierno/Criterios de validación]] y las reglas de evidencia de [[06-ia/Instrucciones compartidas para IA]].
