# Research — proc-006: Documentación técnica

**Run:** run-20261211-block9-001 | **Concepto:** proc-006 | **Título:** Documentación técnica
**Tipo:** practice | **Ámbitos:** gestion, documentacion | **Estado:** researching
**Destino del borrador:** `02-conocimiento/practicas/Documentación técnica.md`
**Fuentes consultadas (trazables):** `03-fuentes/Nygard - Documenting Architecture Decisions.md`, `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`, `03-fuentes/ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura.md`, `03-fuentes/IEEE 1074 - Procesos de ciclo de vida del software.md`, `03-fuentes/IEEE 830 - Especificación de requisitos de software.md`, `03-fuentes/CMMI v2.0 - Marco de madurez.md`, `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`

---

## 1. Qué es el concepto y por qué es importante

**Definición.** La documentación técnica es el conjunto de artefactos escritos que describen el software, su arquitectura, sus decisiones, sus requisitos, su diseño, sus interfaces y su operación: README, guías de instalación y despliegue, especificaciones de requisitos, diagramas de arquitectura, Architecture Decision Records (ADR), documentación de API, runbooks de operaciones y manuales de usuario/mantenimiento.

**Por qué es importante.**
- El código solo explica *cómo* funciona el sistema hoy; la documentación explica *por qué* se tomaron las decisiones, *qué* se prometió entregar y *cómo* se opera y mantiene.
- Sin documentación, el conocimiento reside en las cabezas de pocas personas: alto bus factor, incorporación lenta de nuevos miembros y mantenimiento caro y riesgoso.
- Facilita auditorías, cumplimiento normativo y trazabilidad (requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación).
- Reduce el tiempo de resolución de incidentes (runbooks) y evita repetir debates de diseño ya resueltos (ADR).
- Documentación obsoleta es peor que ninguna: debe mantenerse viva y sincronizada con el código.

---

## 2. Principios clave y mejores prácticas

| Principio / práctica | Qué implica |
|---|---|
| **Documentar lo que importa para el futuro** | Decisiones de arquitectura, requisitos, API, operaciones y despliegue; no documentar cada línea de código (el código documenta su propia implementación). |
| **Docs as Code** | La documentación vive en el mismo repositorio que el código, en Markdown, versionada, revisada por pares (pull requests) y desplegada con CI. |
| **Documentación viva y cerca del código** | Se actualiza en el mismo cambio que el código; la documentación desfasada se elimina o corrige. |
| **ADR (Architecture Decision Records)** | Registro breve y modular de decisiones arquitectónicas significativas: contexto, decisión, consecuencias (Nygard). Solo decisiones relevantes, no todas. |
| **Público objetivo definido** | Desarrollador, operador, usuario final, auditor: cada uno necesita un tipo y nivel de detalle diferente. |
| **Definition of Done incluye documentación** | Una funcionalidad no se da por terminada sin su documentación asociada (API, README, operativa). |
| **Trazabilidad bidireccional** | Requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación (ISO/IEC 12207). |
| **Niveles de abstracción (C4)** | Diagrama de contexto, contenedores, componentes y código, según el lector (Simon Brown). |
| **Tipos de documentación según propósito (Diátaxis)** | Tutoriales, guías "cómo hacer", referencia y explicación, orientados al usuario final. |
| **Cumplimiento normativo** | En sistemas regulados (médico IEC 62304, automovilístico ISO 26262, defensa), la documentación es obligatoria y está sujeta a auditoría. |

---

## 3. Metodologías o frameworks relevantes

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

---

## 4. Ejemplo de aplicación

Un equipo desarrolla una plataforma de reservas de citas médicas.
- **Estructura en el repositorio (`docs/`):** README (instalación y ejecución local), arquitectura C4 (diagramas de contexto y contenedores), ADRs para decisiones clave (base de datos relacional vs NoSQL, proveedor de pagos), especificación OpenAPI/Swagger de la API, runbook de despliegue y respuesta a incidentes, guía de incorporación (*onboarding*) para nuevos desarrolladores.
- **Flujo:** toda documentación en Markdown bajo `docs/`; cambios revisados en pull request junto con el código; Definition of Done exige README actualizado y ADR para decisiones de arquitectura.
- **Resultado:** un desarrollador nuevo se incorpora y entrega su primer cambio en 3 días gracias a los docs; una decisión de diseño tomada 6 meses antes se entiende leyendo su ADR sin necesidad de localizar al autor original (que ya dejó el equipo); un incidente de producción se resuelve más rápido usando el runbook.

---

## 5. Referencias y fuentes trazables

- **Nygard, M. (2011):** *Documenting Architecture Decisions*, Cognitect — origen de los ADR; fuente: `03-fuentes/Nygard - Documenting Architecture Decisions.md`.
- **ISO/IEC 12207:2017:** proceso de soporte Documentación y trazabilidad bidireccional; fuente: `03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md`.
- **ISO/IEC/IEEE 42010:2022:** descripción de arquitectura de sistemas de software; fuente: `03-fuentes/ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura.md`.
- **IEEE 1074:** procesos de ciclo de vida del software y entregables de documentación (SDP); fuente: `03-fuentes/IEEE 1074 - Procesos de ciclo de vida del software.md`.
- **IEEE 830:** especificación de requisitos de software (SRS); fuente: `03-fuentes/IEEE 830 - Especificación de requisitos de software.md`.
- **CMMI v2.0:** KM (Gestión de conocimiento), PPQA; fuente: `03-fuentes/CMMI v2.0 - Marco de madurez.md`.
- **SWEBOK Guide v4.0 (IEEE Computer Society):** documentación en KAs de requisitos, diseño y prueba; fuente: `03-fuentes/SWEBOK Guide v4.0 - IEEE Computer Society.md`.
- **Diátaxis (Daniele Procida):** clasificación de documentación por propósito (tutoriales, cómo-hacer, referencia, explicación).
- **Brown, S.:** modelo C4 para documentación de arquitectura de software.
