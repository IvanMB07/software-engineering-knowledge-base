# SEKB · Grafo de conocimiento

Visualización interactiva de la Base de Conocimiento de Ingeniería del Software.

## Uso

    npm install
    npm run generate-graph      # lee la bóveda y crea public/data/graph.json
    npm run dev                 # desarrollo en http://localhost:5173
    npm run build               # genera ../docs para publicar (GitHub Pages)

Para generar desde otra bóveda: `VAULT=/ruta/a/la/boveda npm run generate-graph`.

## Principios

- La bóveda Markdown es la única fuente de verdad. No hay base de datos ni CMS.
- Solo se dibujan relaciones explícitas: los `[[wikilinks]]` escritos en las notas.
- Los MOCs agrupan las notas que enlazan; el mapa central (hub) no reparte pertenencias.
- Los `[[wikilinks]]` de las notas son enlaces navegables; los que no tienen destino se marcan como pendientes.

## Qué aparece en el grafo

Todo se decide en `graph.config.json` (junto a este README). Tras editarlo, ejecuta `npm run generate-graph`:

- `exclude`: ids de notas que no entran en el grafo (ni en la búsqueda).
- `excludePaths`: carpetas o archivos completos que se excluyen (plantillas, READMEs).
- `hub`: mapa central que va en el centro del grafo.
- `sourcePaths`: notas de fuentes bibliográficas. Se dibujan pequeñas y ocultas por defecto (interruptor "Fuentes").
- `metaPaths`: notas de gobierno del proyecto. Ocultas por defecto (interruptor "Gobierno").

Las posiciones se calculan solas: cada MOC forma un cluster, y añadir o quitar notas reordena el grafo sin tocar el código.
