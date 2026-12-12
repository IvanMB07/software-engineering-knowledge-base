---
tipo: source
ambitos: [arquitectura, rendimiento, datos]
estado: draft
autor: "Microsoft"
titulo: "Cache-Aside pattern"
url: https://learn.microsoft.com/en-us/azure/architecture/patterns/cache-aside
fecha_consulta: 2026-12-12
tipo_fuente: documentation
aliases:
  - "Microsoft Learn Cache-Aside"
---

# Cache-Aside pattern

## Referencia bibliográfica

Microsoft. *Azure Architecture Center — Cache-Aside pattern*. Documentación técnica en línea.

## Resumen

Descripción del patrón cache-aside, en el que la aplicación consulta primero la caché y, ante un fallo, obtiene los datos del almacén de origen y actualiza la caché.

## Afirmaciones respaldadas

- El patrón cache-aside deja a la aplicación a cargo de cargar y actualizar entradas de caché.
- La estrategia requiere decidir cómo tratar expiración, invalidación, coherencia y fallos de la caché.

## Límites

La documentación describe un patrón arquitectónico; no determina la configuración óptima para todos los productos ni cargas de trabajo.

## Enlaces

- [[Caché]]
