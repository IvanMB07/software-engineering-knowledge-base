---
tipo: source
ambitos: [fundamentos, arquitectura]
estado: draft
---

# IEEE 1471 - Arquitectura de sistemas

**Referencia completa**: IEEE Std 1471-2000, *Recommended Practice for Architectural Description of Software-Intensive Systems*. IEEE Computer Society, 2000. Su línea de evolución dio lugar a ISO/IEC/IEEE 42010:2011, edición que figura como retirada y fue sustituida por ISO/IEC/IEEE 42010:2022.

**Referencia vigente**: [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]].

**Alcance**: Estándar para la descripción de arquitectura de sistemas intensivos en software. Define conceptos fundamentales: *stakeholders*, *concerns*, *views*, *viewpoints*, *architecture description*, *architecture framework*, *architecture rationale*.

## Contenido principal

### Conceptos clave

| Concepto | Definición |
|---|---|
| **Stakeholder** | Individuo, equipo u organización con intereses en el sistema |
| **Concern** | Interés de un stakeholder respecto al sistema (rendimiento, seguridad, coste, evolución) |
| **View** | Representación del sistema desde la perspectiva de un conjunto de concerns |
| **Viewpoint** | Plantilla/convenio para construir una view (ej: vista lógica, vista de despliegue) |
| **Architecture Description** | Conjunto de views que documentan la arquitectura |
| **Architecture Rationale** | Justificación de decisiones arquitectónicas |

### Vistas mínimas recomendadas

1. **Vista lógica** — Estructura estática (componentes, relaciones, interfaces)
2. **Vista de procesos** — Concurrencia, hilos, comunicación, sincronización
3. **Vista de despliegue** — Mapeo a hardware, red, topología física
4. **Vista de implementación** — Organización de código, módulos, dependencias de compilación
5. **Vista de datos** — Modelos de datos, migración, persistencia
6. **Escenarios / Casos de uso** — Ilustran cómo las vistas satisfacen concerns clave

### Principios

- **Separación de concerns**: Cada vista atiende concerns específicos de stakeholders específicos
- **Trazabilidad**: Decisiones ↔ concerns ↔ views ↔ stakeholders
- **Consistencia**: Reglas de correspondencia entre vistas (ej: componente en vista lógica ↔ módulo en vista de implementación)
- **Completitud**: Todos los concerns significativos deben estar cubiertos

## Relación con otros estándares

- **ISO/IEC/IEEE 42010:2022** — Segunda edición vigente; consultar la fuente actual enlazada arriba.
- **TOGAF** — Usa IEEE 1471/42010 como base para *Architecture Content Framework*
- **SWEBOK KA "Software Architecture"** — Alinea terminología y procesos

## Uso en esta biblioteca

- Base conceptual para notas: *Sistemas, componentes e interfaces*, *Abstracción, modularidad y separación de responsabilidades*, *Arquitecturas en capas, hexagonal y limpia*, *Decisiones arquitectónicas y ADR*
- Vocabulario: *stakeholder*, *concern*, *view*, *viewpoint*, *architecture description*