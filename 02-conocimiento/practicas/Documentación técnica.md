---
tipo: practice
ambitos: ["gestion"]
estado: draft
fuentes:
  - "[[Nygard - Documenting Architecture Decisions]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[IEEE 830 - EspecificaciÃ³n de requisitos de software]]"
  - "[[CMMI v2.0 - Marco de madurez]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---


# Documentación técnica

## Objetivo

Mantener un conjunto de artefactos escritos que describan el software, su arquitectura, sus decisiones, sus requisitos, su diseño, sus interfaces y su operación (README, guías de instalación y despliegue, especificaciones de requisitos, diagramas de arquitectura, Architecture Decision Records, documentación de API, runbooks de operaciones y manuales de usuario/mantenimiento), de modo que el conocimiento no resida solo en unas pocas cabezas, se pueda incorporar gente nueva, operar y mantener el sistema con seguridad, y evitar repetir debates de diseño ya resueltos.

## Cuándo aplicarla

- Siempre que el software lo construya o mantenga un equipo de más de una persona, para evitar silos de conocimiento y reducir el *bus factor*.
- Cuando se necesite incorporar nuevos miembros rápidamente y reducir el coste y el riesgo del mantenimiento.
- Cuando se requiera facilitar auditorías, cumplimiento normativo y trazabilidad (requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación).
- Cuando se quiera reducir el tiempo de resolución de incidentes mediante runbooks.
- En sistemas regulados (médico IEC 62304, automovilístico ISO 26262, defensa), donde la documentación es obligatoria y está sujeta a auditoría.
- Siempre que se tomen decisiones de arquitectura significativas que queden registradas en ADR para no repetir debates.

## Cómo aplicarla

1. **Documenta lo que importa para el futuro.** Decisiones de arquitectura, requisitos, API, operaciones y despliegue; no documentes cada línea de código (el código documenta su propia implementación).
2. **Aplica Docs as Code.** La documentación vive en el mismo repositorio que el código, en Markdown, versionada, revisada por pares (pull requests) y desplegada con CI.
3. **Mantén la documentación viva y cerca del código.** Actualízala en el mismo cambio que el código; elimina o corrige la documentación desfasada. La documentación obsoleta es peor que ninguna.
4. **Usa ADR (Architecture Decision Records).** Registro breve y modular de decisiones arquitectónicas significativas: contexto, decisión, consecuencias (Nygard). Solo decisiones relevantes, no todas.
5. **Define el público objetivo.** Desarrollador, operador, usuario final, auditor: cada uno necesita un tipo y nivel de detalle diferente.
6. **Incluye la documentación en la Definition of Done.** Una funcionalidad no se da por terminada sin su documentación asociada (API, README, operativa).
7. **Garantiza trazabilidad bidireccional.** Requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación (ISO/IEC 12207).
8. **Usa niveles de abstracción (C4).** Diagrama de contexto, contenedores, componentes y código, según el lector (Simon Brown).
9. **Clasifica por propósito (Diátaxis).** Tutoriales, guías "cómo hacer", referencia y explicación, orientados al usuario final.
10. **Cumple la normativa aplicable.** En sistemas regulados, la documentación es obligatoria y está sujeta a auditoría.

### Frameworks y metodologías relevantes

- **Docs as Code:** documentación tratada como código (Markdown en repositorio, revisión por pares, CI/CD, versionado con releases).
- **ADR — Architecture Decision Records (Nygard, 2011):** formato estándar para registrar decisiones arquitectónicas; fuente: `03-fuentes/Nygard - Documenting Architecture Decisions.md`.
- **Modelo C4 (Simon Brown):** niveles de diagrama de arquitectura de software (contexto, contenedores, componentes, código) para documentación de arquitectura.
- **ISO/IEC 12207:2017:** proceso de soporte Documentación — define qué documentar, plan de documentación y responsabilidades; fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **ISO/IEC/IEEE 42010:2022:** descripción de arquitectura de sistemas de software (partes interesadas, preocupaciones, puntos de vista, razonamiento de decisiones); fuente: `03-fuentes/ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura.md`.
- **IEEE 1074:** procesos de ciclo de vida del software, con documentación asociada a cada proceso y entregables del plan de desarrollo de software (SDP); fuente: `03-fuentes/IEEE 1074 - Procesos de ciclo de vida del software.md`.
- **IEEE 830:** especificación de requisitos de software (SRS) — estructura y contenido de la documentación de requisitos; fuente: `03-fuentes/IEEE 830 - Especificación de requisitos de software.md`.
- **Diátaxis (Daniele Procida):** framework de tipos de documentación orientada al usuario (tutoriales, cómo-hacer, referencia, explicación).
- **CMMI v2.0:** áreas de práctica KM (Gestión de conocimiento) y PPQA (aseguramiento de calidad) que cubren disponibilidad y corrección de la documentación; fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE):** KAs de requisitos, diseño, prueba e ingeniería de software — documentación asociada a cada área; fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.

### Ejemplo de aplicación

Un equipo desarrolla una plataforma de reservas de citas médicas.

- **Estructura en el repositorio (`docs/`):** README (instalación y ejecución local), arquitectura C4 (diagramas de contexto y contenedores), ADRs para decisiones clave (base de datos relacional vs NoSQL, proveedor de pagos), especificación OpenAPI/Swagger de la API, runbook de despliegue y respuesta a incidentes, guía de incorporación (*onboarding*) para nuevos desarrolladores.
- **Flujo:** toda documentación en Markdown bajo `docs/`; cambios revisados en pull request junto con el código; Definition of Done exige README actualizado y ADR para decisiones de arquitectura.
- **Resultado:** un desarrollador nuevo se incorpora y entrega su primer cambio en 3 días gracias a los docs; una decisión de diseño tomada 6 meses antes se entiende leyendo su ADR sin necesidad de localizar al autor original (que ya dejó el equipo); un incidente de producción se resuelve más rápido usando el runbook.

## Señales de que funciona

- El conocimiento no reside solo en unas pocas personas (bus factor bajo); nuevos miembros se incorporan rápidamente.
- Las decisiones de arquitectura quedan registradas en ADR y no se repiten debates ya resueltos.
- La documentación se actualiza en el mismo cambio que el código; no hay documentación desfasada.
- Cada funcionalidad terminada cumple la Definition of Done con su documentación asociada (API, README, operativa).
- Existe trazabilidad bidireccional entre requisitos, diseño, código, pruebas y operación.
- Los runbooks reducen el tiempo de resolución de incidentes en producción.
- En sistemas regulados, la documentación supera auditorías de cumplimiento.

## Enlaces

- [[MOC - Procesos, equipo y gestión]]
- [[Gestión de riesgos]]
- [[Nygard - Documenting Architecture Decisions]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[CMMI v2.0 - Marco de madurez]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
