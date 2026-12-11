---
tipo: procedure
ambitos: [gestion, calidad, ia]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---

# Trazabilidad de ejecuciones del orquestador SEKB

## Propósito

Definir la evidencia mínima que debe conservar cada ejecución para poder reconstruir qué se investigó, redactó, auditó, revisó, corrigió e integró. Este contrato se aplica al flujo actual de delegación nativa de OpenCode. No convierte automáticamente ejecuciones históricas incompletas en ejecuciones verificadas.

## Estructura por ejecución

Cada ejecución debe utilizar un directorio independiente:

```text
.sekb-work/
└── runs/
    └── {run_id}/
        ├── manifest.json
        ├── tasks/
        │   └── {concept_id}/
        │       ├── research.md
        │       ├── draft.md
        │       ├── audit.md
        │       ├── review.md
        │       ├── corrections.md
        │       └── final-audit.md
        ├── staging/
        ├── state/
        └── report.md
```

Los nombres concretos de los artefactos pueden adaptarse si el manifiesto registra su ruta real. No se debe declarar una fase completada cuando su evidencia no existe.

## Contenido mínimo del manifiesto

manifest.json debe registrar:

- Identificador, fecha de inicio, bloque y objetivo de la ejecución.
- Estado global y estado por concepto.
- Identificador y tipo de cada concepto, ámbitos y dependencias.
- Estado de cada fase: research, write, audit, review, correction, final audit e integration.
- Agente responsable, marcas temporales de inicio y fin, resultado y ruta de evidencia.
- Resultado de revisión, puntuación cuando aplique, defectos críticos y ciclos de corrección.
- Estado de integración, archivos finales afectados y commit asociado cuando exista.
- Errores, interrupciones, reintentos y decisiones de recuperación.

Los estados operativos del manifiesto no deben confundirse con el estado documental de las notas (inbox, draft, validated, deprecated).

## Condiciones para cerrar una ejecución

Una ejecución solo puede marcarse como completada cuando:

1. Cada concepto integrado tiene investigación, borrador, auditoría, revisión y auditoría final trazables.
2. La revisión está aprobada y no quedan defectos críticos abiertos.
3. Las correcciones solicitadas están registradas o se indica explícitamente que no fueron necesarias.
4. La integración identifica las rutas de destino y los cambios realizados en MOCs y mapa de cobertura.
5. Se genera report.md con resumen, resultados, incidencias y referencias a los artefactos.
6. Las fases no ejecutadas o sin evidencia permanecen como pendientes/no verificadas; no se infieren como aprobadas.

## Ejecuciones históricas

Los directorios históricos deben conservarse tal como fueron generados. Si falta un informe, una auditoría o una revisión, se debe registrar la ausencia como limitación de trazabilidad; no reconstruir resultados ni inventar puntuaciones retrospectivas.

## Relación con la implementación PowerShell

La implementación PowerShell antigua dispone de sus propios módulos y formatos. Su manifiesto persistente es JSON (manifest.json), de acuerdo con StateManager.psm1. No se debe utilizar la documentación histórica de esa implementación como especificación del flujo nativo de subagentes de OpenCode.

## Validación

Antes de cerrar una ejecución, comprobar:

- [ ] El manifiesto es JSON válido y contiene todos los conceptos.
- [ ] Cada fase completada apunta a un artefacto existente.
- [ ] Los estados del manifiesto coinciden con los resultados y artefactos.
- [ ] Las notas integradas existen en sus rutas de destino.
- [ ] MOCs y mapa de cobertura reflejan la integración.
- [ ] Existe report.md y distingue resultados verificados de limitaciones.
