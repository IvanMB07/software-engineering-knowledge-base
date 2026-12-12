<div align="center">

# Software Engineering Knowledge Base

**Un sistema personal de conocimiento diseñado para aprender, comprender y aplicar la Ingeniería del Software.**

[English](README.md) · [Español](README.es.md)

</div>

---

## Visión general

Software Engineering Knowledge Base (SEKB) es un sistema personal, estructurado y asistido por IA, centrado en la Ingeniería del Software.

Combina dos objetivos complementarios:

- **Gestión personal del conocimiento:** un espacio duradero para estudiar, conectar y aplicar conocimientos de Ingeniería del Software.
- **Ingeniería del conocimiento:** un modelo explícito para clasificar, documentar, relacionar, revisar y mantener ese conocimiento.

El repositorio utiliza Markdown portable como formato de origen y Obsidian como entorno principal de navegación. Git aporta historial de versiones y sincronización. SEKB está concebido como una biblioteca evolutiva, no como una colección de apuntes aislados.

## Principios

- **Un propósito principal por nota.** Cada nota tiene un único tipo principal.
- **Unidades pequeñas y conectadas.** Las notas se entienden de forma autónoma y enlazan con ideas relacionadas.
- **Clasificación explícita.** Los tipos, ámbitos y estados controlados facilitan una recuperación coherente.
- **Evidencia trazable.** Las fuentes se registran cuando respaldan materialmente el contenido.
- **Comprensión práctica.** Se utilizan ejemplos, código, diagramas y trade-offs cuando aportan valor.
- **Portabilidad por defecto.** El conocimiento esencial sigue siendo Markdown legible sin depender de plugins.
- **Automatización gobernada por personas.** La IA puede investigar, redactar y validar dentro de límites documentados; las decisiones estructurales y la publicación permanecen bajo control humano.

## Arquitectura del conocimiento

| Directorio | Responsabilidad |
|---|---|
| 00-inicio/ | Punto de entrada, guía de uso y seguimiento |
| 01-mapas/ | Mapa principal, mapas temáticos y mapa de cobertura |
| 02-conocimiento/ | Notas agrupadas por tipo |
| 03-fuentes/ | Registros reutilizables de fuentes |
| 04-plantillas/ | Plantillas del modelo de conocimiento |
| 05-gobierno/ | Taxonomía, metadatos y políticas |
| 06-ia/ | Instrucciones compartidas y flujo de creación |
| 07-auditoria/ | Guía y script de auditoría en PowerShell |

El modelo define 15 tipos: concept, principle, pattern, practice, methodology, architecture, technology, tool, standard, procedure, configuration, case-study, decision, map y source.

Las notas utilizan ámbitos controlados y uno de estos estados: inbox, draft, validated o deprecated. Las reglas de referencia están en la [guía de tipos](05-gobierno/Guia%20de%20tipos%20de%20nota.md), el [modelo de metadatos](05-gobierno/Modelo%20de%20metadatos.md), el [vocabulario controlado](05-gobierno/Vocabulario%20controlado.md) y los [criterios de validación](05-gobierno/Criterios%20de%20validaci%C3%B3n.md).

## Áreas de conocimiento y progreso

El mapa de cobertura organiza la biblioteca prevista en diez áreas centrales de Ingeniería del Software y un área transversal dedicada a aplicar la IA a lo largo del ciclo de vida:

1. Fundamentos de Ingeniería del Software
2. Problemas, requisitos y producto
3. Diseño y construcción de software
4. Arquitectura de software
5. Datos y persistencia
6. Verificación, pruebas y calidad
7. Seguridad, privacidad y confianza
8. Entrega, operación y evolución
9. Procesos, equipos y gestión
10. Tecnologías y herramientas
11. IA aplicada a la Ingeniería del Software (área transversal)

El MOC de IA recoge aplicaciones prácticas en requisitos, diseño, arquitectura, desarrollo, pruebas, seguridad, datos, operaciones, gestión y mantenimiento. No duplica los fundamentos de la IA ni sustituye los mapas especializados: conecta casos de uso y prácticas con las áreas de ingeniería en las que se aplican.

Los dos primeros bloques están completados. Los bloques 3 y 4 tienen integrados sus 10 subtemas cada uno; la validación editorial de ambos sigue pendiente y sus notas nuevas permanecen en `draft`. Los bloques 5-11 tienen sus 58 subtemas documentados e integrados. Los bloques 5-10 (49 notas) han completado la revisión editorial y técnica; sus notas están en `validated` y tienen fecha de revisión. El bloque 11 (9 notas) ha pasado una primera lectura, pero todavía requiere contraste afirmación-fuente y aprobación editorial independiente, por lo que sus notas permanecen en `draft`. La CI comprueba frontmatter, consistencia del repositorio y referencias bibliográficas; superar CI no equivale a aprobación semántica. La cobertura 58/58 indica presencia documental, no validación de todos los bloques. El [mapa de cobertura](01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) es la fuente detallada de estado; el [plan de trabajo](00-inicio/Plan%20de%20trabajo%20y%20seguimiento.md) resume el progreso.

## Flujo de conocimiento asistido por IA

SEKB incluye instrucciones operativas compartidas para asistentes de IA. El flujo contempla leer las reglas y notas existentes, detectar duplicados, clasificar el conocimiento, investigar evidencias, redactar notas Markdown completas, actualizar enlaces y navegación, revisar la calidad y preparar los cambios para revisión humana.

El repositorio incluye configuraciones versionadas de agentes OpenCode en `.opencode/agents/` para los roles de orquestador, investigador, redactor, revisor y auditor. El flujo actual contempla guardar los datos operativos de cada ejecución bajo `.sekb-work/runs/`; esa ruta no implica que todos los artefactos de ejecución se incorporen a Git. Por tanto, el repositorio acredita la configuración de agentes y define dónde conservar la evidencia de cada ejecución, pero no demuestra que OpenCode o el proveedor del modelo estén instalados, autenticados o puedan ejecutarse en cualquier equipo. Consulta el [esquema de trazabilidad de ejecuciones](05-gobierno/SEKB-Multi-Agent-Orchestrator/Esquema%20de%20trazabilidad%20de%20ejecuciones.md). El orquestador PowerShell de `05-gobierno/SEKB-Multi-Agent-Orchestrator/` es una implementación separada y no debe confundirse con la delegación nativa de subagentes de OpenCode.

## Control de calidad

El script de auditoría en PowerShell realiza comprobaciones estáticas sobre determinados metadatos y estructuras Markdown: tipos, estados, ámbitos, campos de fuentes obligatorios para determinados tipos, bloques de código, marcadores de callout y algunos patrones Mermaid.

Ejecuta desde la raíz de la bóveda:

```powershell
.\07-auditoria\audit.ps1
```

Para indicar otra ruta:

```powershell
.\07-auditoria\audit.ps1 -VaultPath "C:\ruta\a\la\boveda"
```

El modo opcional -Fix aplica reparaciones limitadas de metadatos. Revisa su comportamiento y examina el diff antes de utilizarlo. El script no valida la corrección semántica del conocimiento ni analiza completamente todas las construcciones Markdown/Mermaid. Consulta la [guía de auditoría](07-auditoria/Guia%20de%20auditoria.md).

## Primeros pasos

1. Clona o descarga el repositorio.
2. Abre la raíz como bóveda de Obsidian.
3. Empieza por [00-inicio/Inicio.md](00-inicio/Inicio.md).
4. Lee [Cómo usar esta biblioteca](00-inicio/Como%20usar%20esta%20biblioteca.md).
5. Explora el [mapa principal de Ingeniería del Software](01-mapas/MOC%20-%20Ingenier%C3%ADa%20del%20Software.md).
6. Consulta los documentos de gobierno antes de crear o modificar notas.

El conocimiento está basado en Markdown. Obsidian mejora la navegación y edición, pero el contenido esencial puede leerse con otras herramientas.

## Gobernanza y contribuciones

Antes de añadir o modificar conocimiento, sigue la [especificación](05-gobierno/Especificaci%C3%B3n%20de%20la%20biblioteca.md), la [guía de tipos](05-gobierno/Guia%20de%20tipos%20de%20nota.md), el [modelo de metadatos](05-gobierno/Modelo%20de%20metadatos.md), la [guía de redacción](05-gobierno/Guia%20de%20redaccion.md), los [criterios de validación](05-gobierno/Criterios%20de%20validaci%C3%B3n.md), la [política de mantenimiento](05-gobierno/Pol%C3%ADtica%20de%20mantenimiento.md) y las [instrucciones compartidas para IA](06-ia/Instrucciones%20compartidas%20para%20IA.md).

Prioriza cambios acotados y aditivos. Conserva el conocimiento existente y sus enlaces. No marques una nota como validated únicamente porque sus metadatos estén completos.

## Idioma

Las notas de conocimiento están redactadas principalmente en español. Esta presentación está disponible en [inglés](README.md) y [español](README.es.md).

## Licencia

El repositorio no declara una licencia. Hasta que se añada una, debe tratarse como un proyecto con todos los derechos reservados; no debe asumirse permiso para redistribuir o reutilizar su contenido.
