---
tipo: source
ambitos: [fundamentos, arquitectura, diseño]
estado: draft
---

# Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules

**Referencia completa**: Parnas, D. L. (1972). *On the Criteria To Be Used in Decomposing Systems into Modules*. Communications of the ACM, 15(12), 1053–1058.

**Autor**: David L. Parnas (pionero en arquitectura de software, ocultamiento de información, ingeniería de requisitos).

**Año**: 1972.

**Alcance**: Artículo fundacional que establece los criterios para la descomposición modular de sistemas de software. Introduce el **principio de ocultamiento de información (information hiding)** como criterio principal de modularidad.

## Contenido principal

### Tesis central

> *"La descomposición de un sistema en módulos no debe basarse en el flujo de datos o el diagrama de flujo, sino en las **decisiones de diseño que es probable que cambien independientemente**. Cada módulo debe ocultar una decisión de diseño difícil o propensa a cambio."*

### Dos enfoques de descomposición comparados

| Criterio | Descomposición por flujo (tradicional) | Descomposición por ocultamiento (Parnas) |
|---|---|---|
| **Base** | Pasos del algoritmo / flujo de datos | Decisiones de diseño que pueden cambiar |
| **Módulos** | Etapas del procesamiento | Encapsulamiento de secretos de diseño |
| **Interfaz** | Estructuras de datos compartidas | Operaciones abstractas (contratos) |
| **Cambio** | Propaga a módulos adyacentes | Aislado dentro del módulo |
| **Ejemplo (KWIC)** | *Input → Circular Shift → Alphabetize → Output* | *Line Storage, Circular Shifter, Alphabetizer, Input, Output, Master Control* |

### Criterios de Parnas para identificar módulos

1. **Cambio predecible**: ¿Qué decisiones son propensas a cambiar? (formato de datos, algoritmo de ordenación, política de E/S, representación interna)
2. **Ocultamiento**: Cada módulo debe **ocultar** sus decisiones de diseño (estructuras de datos, algoritmos) detrás de una interfaz estable
3. **Independencia**: Los módulos deben poder desarrollarse, probarse y modificarse independientemente
4. **Interfaz mínima**: Exponer solo lo necesario para que otros módulos usen el servicio

### Legado e impacto

- **Base teórica** de: *Encapsulamiento*, *Programación a interfaces*, *Dependency Inversion*, *Clean Architecture*, *Hexagonal Architecture*, *Microservicios (bounded contexts)*
- **Influencia directa** en: Yourdon & Constantine (1979), Meyer (Eiffel, Design by Contract), Gamma et al. (GoF Patterns), Martin (SOLID), DDD (Evans)
- **Cita clave**: *"The fundamental problem is to decompose a system into modules in such a way that the modules are as independent as possible."*

## Relación con otros estándares

- **Yourdon & Constantine (1979)** — Formalizan *cohesión* y *acoplamiento* basándose en Parnas
- **ISO/IEC 12207** — Procesos de arquitectura y diseño referencian criterios de modularidad
- **SWEBOK KA "Software Design"** — Módulo *Software Design Strategies* cita a Parnas como fundacional

## Uso en esta biblioteca

- Base conceptual para: *Abstracción, modularidad y separación de responsabilidades*, *Cohesión y acoplamiento*, *Sistemas, componentes e interfaces*, *Patrones de arquitectura modular*
- Vocabulario: *ocultamiento de información*, *decisión de diseño*, *secreto de módulo*, *interfaz estable*, *cambio predecible*