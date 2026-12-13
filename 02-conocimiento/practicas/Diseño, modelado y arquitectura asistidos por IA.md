---
tipo: practice
ambitos: [ia, arquitectura]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[Martin - The Clean Architecture]]"
  - "[[Cockburn - Hexagonal Architecture]]"
  - "[[Nygard - Documenting Architecture Decisions]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Lehman 1985 - Laws of Software Evolution]]"
  - "[[Brooks 1986 - No Silver Bullet]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
---

# Diseño, modelado y arquitectura asistidos por IA

## Objetivo

Apoyar la definición de la estructura de software —componentes, módulos, interfaces, patrones de diseño, flujos de datos, decisiones arquitectónicas (ADR) y diagramas de modelo— aplicando IA (modelos de lenguaje grande, agentes y generación asistida), desde el boceto de arquitectura inicial hasta diagramas UML/C4, modelado de dominio y documentación de decisiones.

El diseño y la arquitectura asistidos por IA son importantes porque las decisiones de diseño son difíciles de revertir y condicionan la mantenibilidad, escalabilidad y seguridad del software a largo plazo. La IA no sustituye al arquitecto ni elimina la necesidad de revisión humana, pero acelera la generación de opciones, el análisis de trade-offs, la detección de riesgos arquitectónicos y la producción de artefactos de modelo que suelen quedar desactualizados por el coste de mantenerlos a mano.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- La arquitectura esté definida una sola vez y la documentación esté obsoleta, y se necesite generar o actualizar diagramas y ADR de forma asistida.
- Sea difícil comparar múltiples opciones de diseño y se quieran generar alternativas con pros, contras y trade-offs.
- Los diagramas UML/C4 sean lentos de dibujar y mantener, y se quiera un borrador a partir de descripciones textuales o de código.
- Haya que detectar tempranamente acoplamiento indebido o falta de cohesión entre módulos.
- El modelado de dominio esté incompleto y se quieran extraer entidades, agregados y reglas de negocio a partir de los requisitos.
- Las decisiones arquitectónicas no tengan registro y se quiera redactar ADR asistido (contexto, decisión, consecuencias).

No aplicar esta práctica para dejar que la IA imponga la arquitectura final, ni para confiar ciegamente en la corrección técnica de los diseños que propone.

## Cómo aplicarla

### Principios clave

1. **El arquitecto mantiene la autoridad (human-in-the-loop):** la IA propone opciones de diseño y diagramas; el arquitecto valida, ajusta y aprueba. Cada decisión asistida por IA tiene un propietario humano y queda registrada como ADR con su razonamiento.
2. **La IA genera candidatos, no decide la arquitectura final:** la selección del estilo (capas, hexagonal, microservicios, eventos, etc.) depende de restricciones de negocio, equipo, dominio y operatividad que la IA no conoce completamente. Usar la IA para explorar opciones, no para imponer una.
3. **Trazabilidad entre requisitos, diseño y código:** cada componente, interfaz o decisión arquitectónica generada con IA debe enlazarse a los requisitos que la motivan y al código que la implementa.
4. **Validar contra el código real:** los diagramas y modelos generados por IA pueden no coincidir con la implementación. Comparar periódicamente el modelo con el código (estructura de paquetes, dependencias, interfaces públicas) y corregir desviaciones.
5. **No confiar ciegamente en la corrección técnica de la IA:** puede proponer patrones inapropiados, tecnologías obsoletas o soluciones que violan restricciones del dominio. Todo diseño generado requiere revisión técnica y, cuando el riesgo lo justifique, prototipado (*spike*) antes de adoptarse.

### Pasos de aplicación (ejemplo: sistema de facturación para PYMEs)

1. **Entrada al modelo:** proporcionar requisitos (RF/RNF), stack tecnológico conocido, tamaño del equipo, restricciones de despliegue y presupuesto.
2. **Generación de alternativas:** pedir a la IA 3 opciones de arquitectura (por ejemplo, monolito modular, hexagonal con API REST, microservicios básicos) con pros, contras y adecuación al equipo.
3. **Selección y ADR:** el arquitecto elige la opción más adecuada y documenta la decisión como ADR, con el razonamiento y los trade-offs aceptados.
4. **Generación de diagramas:** pedir a la IA un borrador C4 (contexto, contenedores y componentes) en Mermaid basado en la arquitectura elegida; validar sintaxis, límites, relaciones y correspondencia con el sistema real.
5. **Modelado de dominio:** extraer entidades (Factura, Cliente, Impuesto, Pago), agregados y reglas de negocio desde los requisitos.
6. **Revisión técnica:** el equipo contrasta el diseño con los requisitos y restricciones identificados, revisa los supuestos y registra las brechas o decisiones pendientes.
7. **Sincronización con código:** al implementar, comparar la estructura de paquetes y módulos contra el diagrama generado y corregir desviaciones.

### Mejores prácticas operativas

- Alimentar al modelo con contexto suficiente: requisitos, restricciones tecnológicas, stack actual, limitaciones del equipo y presupuesto antes de pedir una arquitectura.
- Pedir múltiples alternativas con trade-offs: evitar que la IA dé una única "respuesta correcta"; solicitar 2-3 opciones con pros y contras.
- Pedir citas y justificación: que la IA explique por qué propone cada componente, interfaz o patrón.
- Generar ADR para decisiones irreversibles: cuando la IA sugiera una elección arquitectónica con impacto a largo plazo, documentarla como ADR.
- Mantener el modelo sincronizado: tratar los diagramas asistidos por IA como documentos vivos, revisados en cada hito relevante.

### Formato de salida recomendado de la IA

```
Opción de arquitectura: A — Capas tradicionales
Componentes: API Gateway, Application Layer, Domain Layer, Persistence Layer
Patrones: Repository, DTO, Layered Architecture
Justificación: Simple, fácil de entender para el equipo, adecuado para la complejidad actual.
Trade-offs: + Rapidez de desarrollo; - Acoplamiento entre capas, difícil escalar partes independientemente.
Riesgos: Lógica de negocio puede filtrarse en capas de presentación y persistencia.
Requisitos cubiertos: RF-001, RF-003, RNF-001 (rendimiento), RNF-002 (mantenibilidad).
ADR sugerido: Sí (elección de estilo arquitectónico).
Preguntas abiertas: ...
```

## Señales de que funciona

- Existe una arquitectura documentada con ADR y diagramas C4 actualizados, lista para implementar el primer sprint.
- El equipo dispone de un modelo de dominio inicial con entidades, agregados y reglas de negocio.
- Se reduce el tiempo de diseño manual y hay mayor claridad en las decisiones tomadas.
- Cada decisión arquitectónica relevante está registrada como ADR con su razonamiento y trade-offs aceptados.
- Los diagramas y modelos se mantienen sincronizados con la implementación real (no hay deriva entre modelo y código).

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[Martin - The Clean Architecture]]
- [[Cockburn - Hexagonal Architecture]]
- [[Nygard - Documenting Architecture Decisions]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Lehman 1985 - Laws of Software Evolution]]
- [[Brooks 1986 - No Silver Bullet]]
- [[Modelado y diseño de software]] — fundamentos del modelado que esta práctica asiste.
- [[Decisiones arquitectónicas y ADR]] — las decisiones se registran como ADR.
- [[Patrones de diseño]] — los patrones son una de las salidas de diseño que la IA propone.
