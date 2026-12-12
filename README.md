<div align="center">

# Software Engineering Knowledge Base

**An engineered personal knowledge system for learning, understanding and applying Software Engineering.**

[English](README.md) · [Español](README.es.md)

</div>

---

## Overview

Software Engineering Knowledge Base (SEKB) is a personal, structured and AI-assisted knowledge system focused on Software Engineering.

It combines two complementary goals:

- **Personal knowledge management:** a durable space to study, connect and apply Software Engineering knowledge.
- **Knowledge engineering:** an explicit model for classifying, documenting, tracing, reviewing and maintaining that knowledge.

The repository uses portable Markdown as its source format and Obsidian as its primary knowledge-navigation environment. Git provides version history and synchronization. SEKB is designed as a growing library, not a collection of disconnected notes.

## Principles

- **One primary purpose per note.** Each note has one principal knowledge type.
- **Small, connected units.** Notes remain understandable independently and link to related ideas.
- **Explicit classification.** Controlled types, domains and lifecycle states support consistent retrieval.
- **Traceable evidence.** Sources are recorded where they materially support the content.
- **Practical understanding.** Explanations use examples, code, diagrams and trade-offs when useful.
- **Portable by default.** Core knowledge remains readable as ordinary Markdown without requiring Obsidian plugins.
- **Human-governed automation.** AI can research, draft and validate within documented boundaries; structural decisions and publication remain controlled.

## Knowledge architecture

| Directory | Responsibility |
|---|---|
| 00-inicio/ | Entry point, usage guide and work tracking |
| 01-mapas/ | Main map, thematic maps and coverage map |
| 02-conocimiento/ | Knowledge notes grouped by note type |
| 03-fuentes/ | Reusable source records |
| 04-plantillas/ | Templates for the knowledge model |
| 05-gobierno/ | Taxonomy, metadata, writing and validation policies |
| 06-ia/ | Shared AI instructions and creation workflow |
| 07-auditoria/ | Audit guide and PowerShell audit script |

The classification model defines 15 note types: concept, principle, pattern, practice, methodology, architecture, technology, tool, standard, procedure, configuration, case-study, decision, map and source.

Notes also use controlled knowledge domains and one lifecycle state: inbox, draft, validated or deprecated. The authoritative rules are maintained in the [note type guide](05-gobierno/Guia%20de%20tipos%20de%20nota.md), [metadata model](05-gobierno/Modelo%20de%20metadatos.md), [controlled vocabulary](05-gobierno/Vocabulario%20controlado.md) and [validation criteria](05-gobierno/Criterios%20de%20validaci%C3%B3n.md).

## Knowledge areas and progress

The coverage map organizes the planned library into ten core Software Engineering areas and one cross-cutting area for applying AI across the engineering lifecycle:

1. Software Engineering foundations
2. Problems, requirements and product
3. Software design and construction
4. Software architecture
5. Data and persistence
6. Verification, testing and quality
7. Security, privacy and trust
8. Delivery, operation and evolution
9. Processes, teams and management
10. Technologies and tools
11. AI applied to Software Engineering (cross-cutting)

The AI map focuses on practical applications across requirements, design, architecture, development, testing, security, data, operations, management and maintenance. It does not duplicate AI fundamentals or replace the specialist maps; it connects use cases and practices to the engineering areas where they apply.

The first two blocks are complete. Blocks 3 and 4 each have all 10 topics integrated; editorial validation remains pending and their new notes stay in `draft`. Blocks 5-11 have all 58 planned topics documented and integrated. Blocks 5 and 6 (18 notes) have completed editorial and technical review; their notes are marked `validated` with a review date. Blocks 7-11 (40 notes) have completed an initial read-through but still require claim-to-source verification and independent editorial approval, so they remain `draft`. CI checks Markdown frontmatter, repository consistency, and source references; passing CI is not semantic approval. The 58/58 coverage figure indicates document presence, not approval of every block. The [coverage map](01-mapas/Mapa%20de%20cobertura%20de%20Ingenier%C3%ADa%20del%20Software.md) is the detailed source of truth; the [work plan](00-inicio/Plan%20de%20trabajo%20y%20seguimiento.md) summarizes current progress.

## AI-assisted knowledge workflow

SEKB includes shared operating instructions for AI assistants. The documented workflow covers reading existing rules and notes, checking for duplicates, classifying knowledge, researching evidence, drafting complete Markdown notes, updating links and navigation, reviewing quality, and preparing changes for human review.

The repository includes versioned OpenCode agent definitions in `.opencode/agents/` for the orchestrator and researcher, writer, reviewer and auditor roles. The current workflow is designed to store execution data under `.sekb-work/runs/`; this path is operational state, not evidence that every run artifact is committed to Git. The repository therefore confirms the agent configuration and defines a location for run evidence, but does not prove that OpenCode or its model provider is installed, authenticated or runnable on every machine. See the [execution traceability schema](05-gobierno/SEKB-Multi-Agent-Orchestrator/Esquema%20de%20trazabilidad%20de%20ejecuciones.md). The PowerShell orchestrator under `05-gobierno/SEKB-Multi-Agent-Orchestrator/` is a separate implementation and must not be confused with native OpenCode subagent delegation.

## Quality assurance

The PowerShell audit script provides static checks for selected metadata and Markdown structures, including note types, states, domains, required source fields for versionable types, fenced code blocks, callout markers and selected Mermaid patterns.

Run from the vault root:

```powershell
.\07-auditoria\audit.ps1
```

To target another vault path:

```powershell
.\07-auditoria\audit.ps1 -VaultPath "C:\path\to\vault"
```

The optional -Fix mode applies limited metadata repairs. Review its behavior and inspect the resulting diff before using it. It does not validate semantic correctness or fully parse every Markdown/Mermaid construct. See the [audit guide](07-auditoria/Guia%20de%20auditoria.md).

## Getting started

1. Clone or download the repository.
2. Open the repository root as an Obsidian vault.
3. Start at [00-inicio/Inicio.md](00-inicio/Inicio.md).
4. Read [How to use this library](00-inicio/Como%20usar%20esta%20biblioteca.md).
5. Explore the [main Software Engineering map](01-mapas/MOC%20-%20Ingenier%C3%ADa%20del%20Software.md).
6. Consult the governance documents before creating or changing notes.

The knowledge is Markdown-first. Obsidian improves navigation and editing, but the core content remains readable in other Markdown tools.

## Governance and contributions

Before adding or changing knowledge, follow the [library specification](05-gobierno/Especificaci%C3%B3n%20de%20la%20biblioteca.md), [note type guide](05-gobierno/Guia%20de%20tipos%20de%20nota.md), [metadata model](05-gobierno/Modelo%20de%20metadatos.md), [writing guide](05-gobierno/Guia%20de%20redaccion.md), [validation criteria](05-gobierno/Criterios%20de%20validaci%C3%B3n.md), [maintenance policy](05-gobierno/Pol%C3%ADtica%20de%20mantenimiento.md) and [shared AI instructions](06-ia/Instrucciones%20compartidas%20para%20IA.md).

Prefer focused, additive changes. Preserve existing knowledge and links. Do not mark a note validated merely because its metadata is complete.

## Language

Knowledge notes are primarily written in Spanish. This repository overview is available in [English](README.md) and [Spanish](README.es.md).

## License

No license has been declared. Until one is added, treat the repository as an all-rights-reserved project; do not assume permission to redistribute or reuse its contents.
