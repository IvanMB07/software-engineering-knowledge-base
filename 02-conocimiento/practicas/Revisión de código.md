---
tipo: practice
ambitos: [calidad, diseno]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[Google Engineering Practices - Code Review]]"
---


# Revisión de código

## Objetivo

Establecer una revisión sistemática de cambios antes de integrarlos, para evaluar su adecuación a los estándares de calidad, legibilidad, seguridad y diseño del equipo. La revisión de código (*code review*, *pull request review*) ayuda a detectar defectos, compartir conocimiento, mantener coherencia y reducir el riesgo de regresiones y deuda técnica.

## Cuándo aplicarla

En los cambios que se integran en una rama compartida, con profundidad proporcional al riesgo y a la política del repositorio. Los cambios de alto impacto requieren revisión más rigurosa; los cambios mecánicos o documentales pueden seguir un flujo más ligero y explícito. También es aplicable en revisiones de código legado antes de refactorizaciones importantes y como mecanismo de aprendizaje del código base.

Es especialmente crítica cuando el cambio toca módulos de negocio complejos, código de seguridad (autenticación, autorización, criptografía), integraciones externas o rutas de rendimiento crítico.

## Cómo aplicarla

1. **Definir criterios de revisión del PR:** establecer qué se revisa (funcionalidad, pruebas, legibilidad, seguridad, documentación y rendimiento) y qué evidencia se considera suficiente para el tipo de cambio.
2. **Mantener los PR pequeños y enfocados:** dividir cambios independientes y facilitar que el revisor comprenda el propósito, el diseño y los riesgos. No existe un límite universal de líneas que determine la calidad de una revisión; la complejidad, el contexto y la capacidad de inspección importan más que un umbral aislado.
3. **Asignar revisores adecuados:** definir el número y la especialización según la política del repositorio y el riesgo; los cambios críticos pueden requerir revisión independiente adicional.
4. **Usar una plantilla de PR:** descripción del cambio, motivo, pruebas realizadas, capturas o enlaces relevantes, y lista de verificación (*checklist*) de revisión.
5. **Revisar por capas:** diseño y arquitectura, lógica de negocio, pruebas (unitarias, integración, e2e), seguridad, legibilidad y mantenibilidad, documentación y comentarios.
6. **Comentar de forma constructiva:** enfocarse en el código y en los objetivos del producto, no en la persona; usar tono respetuoso y ofrecer alternativas concretas.
7. **Verificar la evidencia de pruebas:** los cambios de comportamiento deben incluir pruebas relevantes y considerar casos límite; para cambios sin comportamiento ejecutable, justificar qué validación corresponde.
8. **Aprobar o solicitar cambios:** el autor debe resolver los comentarios antes del *merge*; los cambios solicitados deben revisarse nuevamente si afectan la lógica.
9. **Fusionar según la política del repositorio:** exigir las aprobaciones y comprobaciones configuradas para el nivel de riesgo; no presentar un número fijo de revisores como regla universal.

## Señales de que funciona

- La revisión contribuye a detectar defectos antes de la integración y complementa las pruebas automatizadas y el análisis estático; no sustituye a estos controles ni elimina la posibilidad de defectos posteriores.
- El conocimiento del código se distribuye entre varios miembros del equipo (no hay "solo una persona entiende ese módulo").
- El estilo y los estándares de diseño son consistentes en todo el código base.
- Los cambios pequeños se revisan y aprueban rápidamente; los cambios grandes se dividen en PRs más pequeños.
- Los comentarios de revisión son constructivos y se resuelven antes del *merge*.
- La revisión mantiene un tiempo de respuesta razonable sin sacrificar profundidad ni calidad; los cambios urgentes siguen un procedimiento explícito de excepción.

## Enlaces

- [[MOC - Calidad y Testing]]
- [[MOC - Diseño y Construcción]]
- [[Diseño para la comprobabilidad]]
- [[Legibilidad y mantenibilidad del código]]
- [[Principios de diseño]]
- [[Manejo de errores]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Cobertura y límites de las métricas]]
- [[Integración continua y calidad automatizada]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
