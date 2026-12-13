---
tipo: concept
ambitos: [arquitectura, documentacion, evolucion]
estado: draft
fuentes:
  - "[[Nygard - Documenting Architecture Decisions]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
---


# Decisiones arquitectónicas y ADR

Una **decisión arquitectónica** selecciona una alternativa que condiciona la estructura, las propiedades o la evolución de un sistema. Un **Architecture Decision Record (ADR)** es un registro breve y versionado que conserva el contexto, la decisión y sus consecuencias.

El objetivo de un ADR no es documentar cada detalle del diseño, sino preservar el razonamiento detrás de decisiones cuyo impacto puede ser difícil de reconstruir después. Los ADR complementan las vistas y descripciones de arquitectura; no las sustituyen.

## Cuándo una decisión merece un ADR

Una decisión suele ser arquitectónica cuando:
- Afecta a varios módulos, servicios, equipos o atributos de calidad.
- Introduce una tecnología o contrato central difícil de reemplazar.
- Define límites, ownership de datos o mecanismos de integración.
- Impone restricciones duraderas a la evolución.
- Tiene alternativas plausibles con consecuencias relevantes.

No toda elección de implementación requiere un ADR. El coste de documentar debe ser proporcional al impacto y a la dificultad de revertir la decisión.

## Estructura mínima

El formato ligero popularizado por Michael Nygard utiliza secciones esenciales:

1. **Título**: identifica el problema y la solución elegida.
2. **Estado**: proposed, accepted, rejected, deprecated o superseded, según la convención del equipo.
3. **Contexto**: problema, fuerzas, requisitos y restricciones que motivan la decisión.
4. **Decisión**: expresa claramente qué se ha elegido.
5. **Consecuencias**: registra efectos positivos, negativos y compromisos.

Para decisiones con alternativas complejas pueden añadirse opciones consideradas, ventajas e inconvenientes, criterios de evaluación, riesgos y referencias.

## Ejemplo ilustrativo

El siguiente ejemplo es hipotético y no representa una decisión adoptada por SEKB ni por un proyecto real.

    # ADR-0001: Mantener un monolito modular para la primera versión

    ## Estado
    Proposed

    ## Contexto
    El dominio todavía está cambiando, el equipo es pequeño y no existe
    una necesidad demostrada de escalar partes de forma independiente.

    ## Decisión
    Se propone desplegar una única aplicación con módulos de dominio
    y contratos internos explícitos.

    ## Consecuencias
    - Positivas: menor carga operativa y transacciones locales sencillas.
    - Negativas: escalado y despliegue de la unidad completa.
    - Revisión: reconsiderar si aparece una necesidad real de aislamiento
      o despliegue independiente.

El estado propuesto evita presentar una alternativa de ejemplo como una decisión aceptada.

## Ciclo de vida de un ADR

```mermaid
flowchart TD
    NEED[Necesidad de decision] --> DRAFT[Borrador con contexto y opciones]
    DRAFT --> REVIEW[Revision por responsables]
    REVIEW -->|Aceptada| ACCEPTED[Accepted]
    REVIEW -->|Rechazada| REJECTED[Rejected]
    ACCEPTED --> CHANGE{El contexto cambia}
    CHANGE -->|No| KEEP[Mantener registro]
    CHANGE -->|Si| NEW[Nuevo ADR que sustituye o complementa]
    NEW --> SUPERSEDED[Superseded]
```

Un ADR aceptado no debe editarse para ocultar el razonamiento histórico. Si la decisión cambia, se crea otro registro y se enlaza el anterior como sustituido o relacionado. Las correcciones editoriales pueden hacerse conservando la trazabilidad.

## Organización y mantenimiento

Una convención habitual es almacenar los ADR cerca del código o de la documentación arquitectónica, en un directorio dedicado, con identificadores secuenciales y un índice navegable. El formato y la ubicación deben ser coherentes dentro del repositorio.

Buenas prácticas:
- Un ADR por decisión significativa.
- Redacción breve, precisa y comprensible para futuros mantenedores.
- Alternativas reales, no opciones ficticias creadas para justificar la elegida.
- Consecuencias positivas y negativas, incluidas las tareas de seguimiento.
- Enlaces a requisitos, atributos de calidad, diagramas, contratos y ADR relacionados.
- Estados claros y actualización mediante nuevos registros cuando cambie el contexto.

## Relación con la descripción de arquitectura

Una descripción de arquitectura presenta vistas y modelos adecuados a los concerns de los stakeholders. Los ADR conservan el razonamiento de decisiones concretas. Un diagrama puede mostrar que existe una cola entre dos servicios; el ADR explica por qué se eligió mensajería asíncrona, qué alternativas se consideraron y qué consecuencias se aceptaron.

La norma [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]] trata requisitos para expresar descripciones de arquitectura. No prescribe ADR como único formato ni reemplaza la deliberación técnica del equipo.

## Límites y confusiones frecuentes

- **ADR no es especificación completa**: no contiene necesariamente todos los componentes, interfaces o detalles de despliegue.
- **ADR no es acta de reunión**: registra una decisión y su razonamiento, no toda la conversación.
- **ADR no debe reescribirse para reflejar el presente**: los cambios se trazan con nuevos registros.
- **ADR no convierte una propuesta en decisión**: el estado debe reflejar aprobación real.
- **ADR no sustituye pruebas**: una decisión puede incluir una hipótesis que luego debe verificarse.

## Enlaces

- [[MOC - Arquitectura]]
- [[Qué es arquitectura y qué decisiones incluye]]
- [[Atributos de calidad y trade-offs]]
- [[Límites, módulos y dependencias]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Monolitos y sistemas distribuidos]]
- [[Microservicios]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[Nygard - Documenting Architecture Decisions]]
- [[Documentación técnica]] — el ADR es un artefacto de documentación con reglas de mantenimiento.
- [[Diseño, modelado y arquitectura asistidos por IA]] — apoyo de IA para redactar y contrastar alternativas de decisión.
