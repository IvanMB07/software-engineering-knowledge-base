---
tipo: source
ambitos: [fundamentos, arquitectura, calidad, gestion]
estado: draft
---

# ISO/IEC 25010 - Calidad de sistemas y software

**Referencia completa**: ISO/IEC 25010:2011, *Systems and software engineering — Systems and software Quality Requirements and Evaluation (SQuaRE) — System and software quality models*. (Actualización: ISO/IEC 25010:2023).

**Alcance**: Modelo de calidad de referencia internacional para sistemas y software. Define **8 características de calidad** (producto) y **5 características de calidad en uso**, con sub-características medibles. Base para especificación de requisitos de calidad, evaluación, métricas y certificación.

## Contenido principal

### Modelo de calidad del producto (8 características)

| Característica | Sub-características clave | Pregunta guía |
|---|---|---|
| **1. Adecuación funcional** (Functional Suitability) | Completitud, Corrección, Apropiación | ¿El software hace lo que debe hacer? |
| **2. Eficiencia del rendimiento** (Performance Efficiency) | Comportamiento temporal, Utilización de recursos, Capacidad | ¿Qué tan rápido y con qué recursos? |
| **3. Compatibilidad** (Compatibility) | Coexistencia, Interoperabilidad | ¿Funciona con otros sistemas/entornos? |
| **4. Usabilidad** (Usability) | Reconocibilidad, Aprendibilidad, Operabilidad, Protección contra errores, Estética, Accesibilidad | ¿Qué tan fácil de usar? |
| **5. Fiabilidad** (Reliability) | Madurez, Disponibilidad, Tolerancia a fallos, Recuperabilidad | ¿Funciona sin fallar y se recupera? |
| **6. Seguridad** (Security) | Confidencialidad, Integridad, No repudio, Responsabilidad, Autenticidad | ¿Protege información y acceso? |
| **7. Mantenibilidad** (Maintainability) | Modularidad, Reutilizabilidad, Analizabilidad, Modificabilidad, Probabilidad | ¿Qué tan fácil de cambiar/probar? |
| **8. Portabilidad** (Portability) | Adaptabilidad, Instalabilidad, Reemplazabilidad | ¿Qué tan fácil mover a otro entorno? |

### Modelo de calidad en uso (5 características)

| Característica | Enfoque |
|---|---|
| **Efectividad** | Grado en que usuarios logran objetivos con exactitud |
| **Eficiencia** | Recursos gastados vs. objetivos logrados |
| **Satisfacción** | Grado de aceptación por usuarios (utilidad, confianza, placer) |
| **Liberación de riesgo** | Grado en que mitiga riesgos (económicos, salud, medioambiente) |
| **Cobertura de contexto** | Grado en que cubre necesidades de stakeholders en contextos |

### Mantenibilidad (clave para esta biblioteca) — Desglose

| Sub-característica | Definición | Métricas típicas |
|---|---|---|
| **Modularidad** | Grado en que sistema está compuesto de componentes discretos | Acoplamiento (Ca/Ce), Cohesión (LCOM), Ciclos de dependencia |
| **Reutilizabilidad** | Grado en que un activo puede usarse en más de un sistema | % código reutilizado, *shared kernels*, librerías internas |
| **Analizabilidad** | Facilidad para diagnosticar, identificar impacto de cambios | Complejidad ciclomática, cognitiva, *code churn*, *hotspots* |
| **Modificabilidad** | Facilidad para implementar cambios sin degradar calidad | *Lead time for changes*, *change failure rate*, *MTTR* |
| **Probabilidad** (Testability) | Facilidad para establecer criterios de prueba y ejecutar tests | Cobertura, *mutation score*, *test execution time*, *flakiness* |

### Jerarquía de medición (ISO/IEC 25023)

1. **Modelo de calidad** → 2. **Características** → 3. **Sub-características** → 4. **Métricas** (base, derivada, indicador) → 5. **Valores** → 6. **Evaluación**

### Relación con ISO/IEC 25000 (SQuaRE)

- **ISO/IEC 25000** — Guía general del marco SQuaRE
- **ISO/IEC 25010** — Modelo de calidad (este documento)
- **ISO/IEC 25020** — Modelo de calidad en uso
- **ISO/IEC 25030** — Requisitos de calidad (cómo especificar)
- **ISO/IEC 25040** — Evaluación de calidad (cómo medir)

## Relación con otros estándares

- **SWEBOK KA "Software Quality"** — Mapea directamente a 25010
- **CMMI v2.0** — Áreas *Product Quality*, *Process Quality* alineadas
- **ISO/IEC 12207** — Procesos de *Software Quality Assurance*, *Verification*, *Validation* usan 25010
- **IEEE 1061** — Metodología de métricas de calidad (compatible)
- **OWASP ASVS** — Mapea *Security* de 25010 a requisitos de verificación

## Uso en esta biblioteca

- Base normativa para: *Calidad del software y atributos de calidad*, *Métricas de calidad de código*, *Definition of Done y Quality Gates*, *Cohesión y acoplamiento*, *Complejidad y gestión de la complejidad*, *Deuda técnica*, *Evolución y mantenimiento del software*
- Vocabulario: *adequación funcional*, *eficiencia del rendimiento*, *compatibilidad*, *usabilidad*, *fiabilidad*, *seguridad*, *mantenibilidad*, *portabilidad*, *analizabilidad*, *modificabilidad*, *probabilidad*
- Métricas: Mapeo directo sub-características → métricas en dashboards (CC, LCOM, Ca/Ce, cobertura, DORA)