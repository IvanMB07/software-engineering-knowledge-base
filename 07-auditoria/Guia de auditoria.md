---
tipo: concept
ambitos: [calidad, gestion]
estado: draft
---

# Guía de auditoría

Detectar YAML, tipos, estados y ámbitos inválidos; enlaces rotos; duplicados; notas validadas sin evidencia; obsolescencia y notas aisladas. La auditoría informa y no modifica automáticamente.

## Uso

```powershell
# Solo informe
.\audit.ps1

# Informe + correcciones automáticas seguras
.\audit.ps1 -Fix

# En ruta específica
.\audit.ps1 -VaultPath "C:\ruta\vault" -Fix
```

## Qué corrige `-Fix`

| Problema | Corrección |
|----------|------------|
| Falta `tipo` | Infiere desde carpeta (01-mapas→map, 03-fuentes→source, 04-plantillas→source, resto→concept) |
| `ambitos: []` vacío | Sugiere ámbitos según `tipo` (comentado para revisión) |
| Falta propiedad `ambitos` | Añade `ambitos: []` con comentario |
| `estado` inválido/faltante | Establece `estado: draft` |
| Falta `fuentes` en tipos versionables | Añade `fuentes: []` |

> Las correcciones son conservadoras: añaden estructura mínima con comentarios para revisión humana. No inventan contenido.