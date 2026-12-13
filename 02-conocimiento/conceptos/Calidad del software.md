---
tipo: concept
ambitos: [calidad, fundamentos]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[ISO-IEC 25019-2023 - Modelo de calidad en uso]]"
aliases:
  - "Calidad del software y atributos de calidad"
  - "Métricas de calidad de código"
---


# Calidad del software

La **calidad del software** es el grado en que un sistema, componente o proceso cumple con los requisitos explícitos (estados y acordados) y los requisitos implícitos (necesidades no declaradas pero esperadas por los usuarios y stakeholders). No es una propiedad única ni un número, sino un conjunto de atributos evaluables que deben priorizarse según el contexto.

## Contexto

Todo sistema de software tiene múltiples dimensiones de calidad: rapidez, fiabilidad, seguridad, facilidad de uso, coste de mantenimiento, capacidad de evolución. Los stakeholders (usuarios, operadores, negocio, reguladores) tienen expectativas diferentes y a veces contradictorias sobre cada una. Sin una definición explícita y priorizada de calidad, el equipo toma decisiones implícitas que pueden satisfacer a unos stakeholders y perjudicar a otros, generar deuda técnica invisible y producir sistemas que técnicamente funcionan pero no cumplen su propósito.

## Explicación

### Definición

Según el modelo de calidad de ISO/IEC 25010 (SQuaRE), la calidad de un producto de software se expresa mediante un conjunto de características de calidad y sus subcaracterísticas. La edición 2023 del modelo define nueve características de producto:

1. **Adecuación funcional** — grado en que el producto proporciona funciones que cubren las necesidades declaradas e implícitas.
2. **Eficiencia de desempeño** — desempeño relativo a la cantidad de recursos utilizados.
3. **Compatibilidad** — capacidad de intercambiar información y realizar funciones mientras comparte el mismo entorno con otros productos.
4. **Capacidad de interacción** — capacidad de ser utilizado por usuarios específicos para alcanzar objetivos específicos.
5. **Fiabilidad** — capacidad del producto para mantener sus funciones bajo condiciones y periodos definidos; incluye madurez, disponibilidad, tolerancia a fallos y recuperabilidad.
6. **Seguridad** — capacidad de proteger información y datos frente a accesos no autorizados y de mantener confidencialidad, integridad, autenticidad, responsabilidad y no repudio cuando corresponda.
7. **Mantenibilidad** — facilidad con que el producto puede ser modificado para corregir defectos, mejorar el rendimiento o adaptarse a cambios de entorno.
8. **Flexibilidad** — capacidad de adaptarse a diferentes entornos y especificaciones sin requerir acciones distintas de las previstas.
9. **Seguridad operacional (Safety)** — grado en que el producto no genera riesgos de daño a personas, bienes o el entorno.

Cada característica se descompone en subcaracterísticas que pueden especificarse, medirse y evaluarse. El modelo sirve como referencia para requisitos, objetivos de diseño, objetivos de prueba y criterios de aceptación; no proporciona umbrales universales aplicables a todos los sistemas.

### Calidad de producto y calidad en uso

ISO/IEC 25010:2023 define el modelo de calidad del producto software mediante nueve características. La calidad en uso se trata en un modelo separado, ISO/IEC 25019:2023, que define tres características de calidad en uso: beneficialness, freedom from risk y acceptability, con subcaracterísticas propias para evaluar el producto o sistema en un contexto especificado.

| Modelo | Norma | Qué evalúa |
|--------|-------|-----------|
| **Calidad de producto** | ISO/IEC 25010:2023 | Propiedades del producto software, como adecuación funcional, eficiencia de desempeño, compatibilidad, capacidad de interacción, fiabilidad, seguridad, mantenibilidad, flexibilidad y safety. |
| **Calidad en uso** | ISO/IEC 25019:2023 | Tres características: beneficialness (usabilidad, accesibilidad e idoneidad), freedom from risk (riesgo económico, ambiental y social, de salud y de vida humana) y acceptability (experiencia, confianza y cumplimiento). |

Un producto puede presentar buenas propiedades internas y, aun así, ofrecer una experiencia deficiente o no adaptarse al contexto real. Ambos modelos son complementarios, pero no deben atribuirse a la misma edición de ISO/IEC 25010.

### Calidad como característica socio-técnica

La calidad no depende solo del código. Depende de:

- **Requisitos**: si los requisitos son ambiguos o incompletos, el sistema no puede ser de calidad aunque el código sea impecable.
- **Diseño y arquitectura**: decisiones estructurales condicionan escalabilidad, mantenibilidad y seguridad.
- **Proceso**: prácticas de pruebas, revisión de código, CI/CD y definición de hecho afectan la calidad entregada.
- **Personas**: competencia del equipo, comunicación y claridad de roles influyen directamente en el resultado.
- **Contexto de uso**: un sistema excelente para un usuario puede ser inadecuado para otro.

### Atributo de calidad vs métrica vs objetivo

Estos tres conceptos se confunden con frecuencia:

| Concepto | Definición | Ejemplo |
|----------|-----------|---------|
| **Atributo de calidad** | Propiedad del sistema | Fiabilidad |
| **Métrica** | Medida observable del atributo | MTBF (tiempo medio entre fallos) |
| **Objetivo** | Umbral aceptable para la métrica | MTBF > 1000 horas |

Medir no es lo mismo que definir qué es aceptable. Umbrales sin contexto son meaningless.

## Ejemplo

Una aplicación de banca móvil define sus prioridades de calidad de forma explícita:

1. **Seguridad**: objetivo prioritario. Cifrado en tránsito y en reposo, autenticación multifactor y auditoría de accesos.
2. **Fiabilidad**: disponibilidad > 99.9%, recuperación ante fallos en menos de 5 minutos.
3. **Capacidad de interacción**: interfaz accesible, tiempo de respuesta < 2 segundos en operaciones críticas.
4. **Mantenibilidad**: por ejemplo, una política interna podría fijar objetivos de cobertura de pruebas y complejidad por método; los valores concretos deben justificarse según criticidad, arquitectura y coste de mantenimiento, no son umbrales de ISO/IEC 25010.

El mismo equipo, si desarrollara una aplicación de notas personales, probablemente priorizaría diferente: facilidad de uso y velocidad de desarrollo sobre disponibilidad extrema o cifrado avanzado. La calidad es contextual.

## Límites y confusiones frecuentes

- **Calidad ≠ Ausencia de defectos**: un sistema sin defectos conocidos puede ser de baja calidad si no resuelve la necesidad del usuario.
- **La calidad no se puede evaluar únicamente al final**: se desarrolla y evalúa a lo largo del ciclo de vida mediante requisitos claros, diseño, pruebas y revisión continua.
- **Más calidad no es siempre mejor**: perseguir la máxima calidad en todos los atributos es inviable y costoso. Se prioriza según el contexto y los stakeholders.
- **Calidad de producto ≠ Calidad en uso**: un producto técnicamente impecable puede ser inusable si no se adapta al contexto real.

## Visualización

```mermaid
flowchart TD
    subgraph CalidadProducto[Calidad de producto<br/>ISO/IEC 25010]
        F1[Adecuación funcional]
        F2[Eficiencia de desempeño]
        F3[Compatibilidad]
        F4[Capacidad de interacción]
        F5[Fiabilidad]
        F6[Seguridad]
        F7[Mantenibilidad]
        F8[Flexibilidad]
        F9[Safety]
    end

    subgraph CalidadUso[Calidad en uso<br/>ISO/IEC 25019:2023]
        U1[Beneficialness<br/>usabilidad, accesibilidad, adecuación]
        U2[Freedom from risk<br/>económico, ambiental/social,<br/>salud y vida humana]
        U3[Acceptability<br/>experiencia, confianza verificable y cumplimiento]
    end

    subgraph Contexto[Contexto de uso]
        C1[Usuario]
        C2[Entorno]
        C3[Objetivo]
    end

    CalidadProducto -->|influye en| CalidadUso
    Contexto -->|modera| CalidadUso
    CalidadUso -->|retroalimenta| CalidadProducto

    style CalidadProducto fill:#e3f2fd,stroke:#1565c0
    style CalidadUso fill:#e8f5e9,stroke:#2e7d32
    style Contexto fill:#fff3e0,stroke:#ef6c00
```

## Enlaces

- [[MOC - Calidad y Testing]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[ISO-IEC 25019-2023 - Modelo de calidad en uso]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Atributos de calidad y trade-offs]]
- [[Atributos de calidad y restricciones]]
- [[Verificación y validación]]
- [[Deuda técnica]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Cobertura y límites de las métricas]] — límites de las métricas usadas para evaluar la calidad.
- [[Revisión de código]] — práctica de aseguramiento de calidad anterior a la integración.
- [[Testing, verificación y aseguramiento de calidad]] — versión apoyada por IA de las actividades de aseguramiento de calidad.
