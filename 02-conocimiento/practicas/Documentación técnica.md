---
tipo: practice
ambitos: ["gestion"]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Nygard - Documenting Architecture Decisions]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[ISO-IEC-IEEE 29148-2018]]"
  - "[[CMMI v3.0 - Marco de madurez]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---


# Documentación técnica

## Objetivo

Mantener un conjunto de artefactos escritos que describan el software, su arquitectura, sus decisiones, sus requisitos, su diseño, sus interfaces y su operación (README, guías de instalación y despliegue, especificaciones de requisitos, diagramas de arquitectura, Architecture Decision Records, documentación de API, runbooks de operaciones y manuales de usuario/mantenimiento), de modo que el conocimiento no resida solo en unas pocas cabezas, se pueda incorporar gente nueva, operar y mantener el sistema con seguridad, y evitar repetir debates de diseño ya resueltos.

## Cuándo aplicarla

- Cuando el software lo construya o mantenga un equipo, y el conocimiento compartido, la operación o la evolución requieran documentación; el alcance debe ser proporcional al tamaño y al riesgo.
- Cuando se necesite incorporar nuevos miembros rápidamente y reducir el coste y el riesgo del mantenimiento.
- Cuando se requiera facilitar auditorías, cumplimiento normativo y trazabilidad (requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación).
- Cuando se quiera reducir el tiempo de resolución de incidentes mediante runbooks.
- En sistemas regulados (por ejemplo, determinados productos sanitarios o automovilísticos), cuando las normas aplicables al producto y su clasificación exijan artefactos, registros y evidencias documentales.
- Siempre que se tomen decisiones de arquitectura significativas que queden registradas en ADR para no repetir debates.

## Cómo aplicarla

1. **Documenta lo que importa para el futuro.** Decisiones de arquitectura, requisitos, contratos de API, operaciones y despliegue. El código muestra la implementación, pero no sustituye la explicación del propósito, las decisiones, los contratos externos ni los procedimientos operativos.
2. **Aplica Docs as Code.** La documentación vive en el mismo repositorio que el código, en Markdown, versionada, revisada por pares (pull requests) y desplegada con CI.
3. **Mantén la documentación vigente y cerca del código.** Actualízala cuando cambien las interfaces, decisiones o procedimientos; identifica y corrige la documentación desfasada, porque puede inducir a errores.
4. **Usa ADR (Architecture Decision Records).** Registro breve y modular de decisiones arquitectónicas significativas: contexto, decisión, consecuencias (Nygard). Solo decisiones relevantes, no todas.
5. **Define el público objetivo.** Desarrollador, operador, usuario final, auditor: cada uno necesita un tipo y nivel de detalle diferente.
6. **Incluye la documentación relevante en la Definition of Done.** Cuando un cambio afecte API, arquitectura, instalación u operación, actualiza los artefactos correspondientes antes de darlo por terminado.
7. **Mantén trazabilidad proporcional al riesgo.** Relaciona requisitos, diseño, código, pruebas y operación cuando el contrato, la criticidad o la norma aplicable lo requieran (ISO/IEC/IEEE 12207:2026).
8. **Usa niveles de abstracción (C4).** Contexto, contenedores, componentes y, cuando aporte valor, código; no todos los sistemas necesitan los cuatro niveles (Simon Brown).
9. **Clasifica por propósito (Diátaxis).** Tutoriales, guías "cómo hacer", referencia y explicación, orientados al usuario final.
10. **Cumple la normativa aplicable.** En sistemas regulados, documenta los artefactos, registros y evidencias que exijan la jurisdicción, la norma y la clasificación del producto.

### Frameworks y metodologías relevantes

- **Docs as Code:** documentación tratada como código (Markdown en repositorio, revisión por pares, CI/CD, versionado con releases).
- **ADR — Architecture Decision Records (Nygard, 2011):** formato estándar para registrar decisiones arquitectónicas; fuente: `03-fuentes/Nygard - Documenting Architecture Decisions.md`.
- **Modelo C4 (Simon Brown):** niveles de diagrama de arquitectura de software (contexto, contenedores, componentes, código) para documentación de arquitectura.
- **ISO/IEC/IEEE 12207:2026:** proceso de soporte Documentación — define qué documentar, plan de documentación y responsabilidades; fuente: `03-fuentes/ISO-IEC-IEEE 12207-2026.md`.
- **ISO/IEC/IEEE 42010:2022:** descripción de arquitectura de sistemas de software (partes interesadas, preocupaciones, puntos de vista, razonamiento de decisiones); fuente: `03-fuentes/ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura.md`.
- **IEEE 1074:** procesos de ciclo de vida del software, con documentación asociada a cada proceso y entregables del plan de desarrollo de software (SDP); fuente: `03-fuentes/IEEE 1074 - Procesos de ciclo de vida del software.md`.
- **ISO/IEC/IEEE 29148:2018:** ingeniería de requisitos y contenido de la información de requisitos; es la referencia posterior para especificación de requisitos. IEEE 830 se conserva como antecedente histórico, no como guía actual principal; fuente: `03-fuentes/ISO-IEC-IEEE 29148-2018.md`.
- **Diátaxis (Daniele Procida):** framework de tipos de documentación orientada al usuario (tutoriales, cómo-hacer, referencia, explicación).
- **CMMI:** el modelo puede incluir prácticas relacionadas con gestión y aseguramiento; indicar siempre la versión utilizada y no atribuir requisitos documentales genéricos sin comprobar el área de práctica. Fuente: `03-fuentes/CMMI v3.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE):** KAs de requisitos, diseño, prueba e ingeniería de software — documentación asociada a cada área; fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.

### Ejemplo de aplicación

Un equipo desarrolla una plataforma de reservas de citas médicas.

- **Estructura en el repositorio (`docs/`):** README (instalación y ejecución local), arquitectura C4 (diagramas de contexto y contenedores), ADRs para decisiones clave (base de datos relacional vs NoSQL, proveedor de pagos), especificación OpenAPI/Swagger de la API, runbook de despliegue y respuesta a incidentes, guía de incorporación (*onboarding*) para nuevos desarrolladores.
- **Flujo:** toda documentación en Markdown bajo `docs/`; cambios revisados en pull request junto con el código; Definition of Done exige README actualizado y ADR para decisiones de arquitectura.
- **Resultado ilustrativo:** se espera reducir el tiempo de incorporación, conservar el razonamiento de decisiones y facilitar la respuesta operativa. Los plazos y mejoras deben medirse en el contexto del equipo; no son resultados empíricos ni objetivos universales.

## Señales de que funciona

- El conocimiento no reside solo en unas pocas personas (bus factor bajo); nuevos miembros se incorporan rápidamente.
- Las decisiones de arquitectura quedan registradas en ADR y no se repiten debates ya resueltos.
- La documentación afectada se actualiza junto con el cambio de código; los desajustes detectados se registran y corrigen según su impacto.
- Cada funcionalidad terminada cumple la Definition of Done con su documentación asociada (API, README, operativa).
- Existe trazabilidad bidireccional entre requisitos, diseño, código, pruebas y operación.
- Los runbooks reducen el tiempo de resolución de incidentes en producción.
- En sistemas regulados, los artefactos y evidencias exigidos están disponibles y pueden verificarse durante las auditorías aplicables.

## Enlaces

- [[MOC - Gestión y Procesos]]
- [[Gestión de riesgos]]
- [[Nygard - Documenting Architecture Decisions]]
- [[ISO-IEC-IEEE 12207-2026]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[ISO-IEC-IEEE 29148-2018]]
- [[CMMI v3.0 - Marco de madurez]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
