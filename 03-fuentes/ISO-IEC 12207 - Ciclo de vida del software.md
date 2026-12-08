---
tipo: source
ambitos:
  - fundamentos
  - metodologias
estado: draft
---

# ISO/IEC 12207 - Ciclo de vida del software

**Referencia completa**: ISO/IEC 12207:2017 *Systems and software engineering — Software life cycle processes*

**Organismo**: ISO/IEC JTC 1/SC 7

**Versión**: 2017 (revisión de 2008)

**Alcance**: Estándar internacional que define los procesos del ciclo de vida del software, aplicables a cualquier organización y proyecto, independientemente de su tamaño, tipo de sistema o modelo de ciclo de vida utilizado.

## Contenido principal

La norma estructura 43 procesos en 8 grupos:

1. **Procesos de acuerdo** (2): Adquisición, Suministro
2. **Procesos organizacionales** (7): Gestión del ciclo de vida, Infraestructura, Gestión de cartera, Gestión de recursos humanos, Gestión de calidad, Gestión de riesgos, Mejora de procesos
3. **Procesos de proyecto** (7): Planificación, Evaluación y control, Gestión de requisitos, Gestión de configuración, Gestión de problemas, Gestión de cambio, Gestión de datos
4. **Procesos técnicos** (11): Análisis de requisitos del sistema, Definición de arquitectura, Diseño, Implementación, Integración, Verificación, Transición, Validación, Operación, Mantenimiento, Eliminación
5. **Procesos de implementación de software** (7): Análisis de requisitos, Diseño arquitectónico, Diseño detallado, Codificación y pruebas, Integración, Calificación, Instalación
6. **Procesos de apoyo** (8): Documentación, Gestión de configuración, Aseguramiento de calidad, Verificación, Validación, Auditoría, Resolución de problemas, Gestión de cambios
7. **Procesos de reutilización** (2): Gestión de dominio, Gestión de activos reutilizables
8. **Procesos de mejora** (2): Evaluación de procesos, Mejora de procesos

## Principios clave

- **Independencia del modelo de ciclo de vida**: La norma no prescribe cascada, ágil, espiral, etc. Define *qué* procesos deben existir, no *cómo* secuenciarlos.
- **Tailoring (adaptación)**: Cada organización debe seleccionar, adaptar y documentar los procesos aplicables a su contexto.
- **Enfoque basado en riesgo**: La profundidad de aplicación de cada proceso es proporcional al riesgo del proyecto.
- **Trazabilidad bidireccional**: Requisitos ↔ Diseño ↔ Código ↔ Pruebas ↔ Operación.

## Relación con otros estándares

- **ISO/IEC 15288**: Gemelo para ingeniería de sistemas (procesos de ciclo de vida del sistema)
- **ISO/IEC 15504 (SPICE)**: Marco de evaluación de la capacidad/madurez de los procesos definidos en 12207
- **IEEE 1074**: Mapea directamente a los procesos de 12207 con mayor detalle en actividades, entradas/salidas
- **CMMI**: Áreas de proceso mapeables a procesos de 12207 (ej: REQM ↔ Gestión de requisitos, PP ↔ Planificación de proyecto)

## Uso en la práctica

- Base contractual para adquisiciones públicas y defensa (OTAN, UE, gobiernos)
- Marco de referencia para *assessments* CMMI y SPICE
- Guía para definir el *Software Development Plan (SDP)* y *Software Quality Assurance Plan (SQAP)*
- Base para *Definition of Done* y *Quality Gates* en entornos ágiles (mapeo: Sprint Review ↔ Verificación, Definition of Done ↔ Criterios de salida de procesos)

## Enlaces

- [[Ciclo de vida y proceso de desarrollo]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[CMMI v2.0 - Marco de madurez]]