---
tipo: concept
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
---

# Verificación y validación

La **verificación** responde "¿estamos construyendo el producto bien?" (conformidad con la especificación) y la **validación** responde "¿estamos construyendo el producto correcto?" (adecuación a las necesidades reales de los usuarios). Ambas son actividades complementarias a lo largo de todo el ciclo de vida del software.

## Contexto

Durante el desarrollo de software, un equipo puede entregar código que cumple técnicamente con lo especificado pero que no resuelve el problema del usuario, o al revés: un producto que gusta a los usuarios pero que falla internamente, es inestable o no cumple requisitos regulatorios. Sin distinguir verificación de validación, los equipos confunden "funciona según el diseño" con "resuelve la necesidad", lo que deriva en defectos escapados a producción, retrabajo costoso y baja satisfacción del stakeholder.

## Explicación

### Verificación

La **verificación** comprueba que los productos de trabajo (requisitos, diseño, código, pruebas) cumplen con sus especificaciones y estándares definidos. Es una actividad de conformidad: dado un artefacto de entrada y una especificación de referencia, se determina si el artefacto se ajusta a ella.

Actividades típicas de verificación:

- Revisiones e inspecciones de requisitos, diseño y código (walkthroughs, inspecciones formales tipo Fagan, peer reviews)
- Análisis estático (linting, análisis de flujo de datos, model checking)
- Pruebas unitarias y de integración contra especificaciones técnicas
- Revisión de trazabilidad entre requisitos, diseño, código y casos de prueba

La verificación se realiza de forma continua en cada fase del ciclo de vida. No espera a que exista un producto ejecutable.

### Validación

La **validación** comprueba que el producto satisface las necesidades reales del usuario y de los stakeholders en su contexto de uso. Responde si el sistema entregado es el adecuado para el propósito previsto. Puede apoyarse en un producto ejecutable, un prototipo, un modelo, una maqueta u otra representación suficiente para evaluar la necesidad y el contexto de uso. El nivel de fidelidad y el entorno dependen de la pregunta de validación.

Actividades típicas de validación:

- Pruebas de aceptación y UAT (User Acceptance Testing)
- Pruebas beta y pruebas operacionales
- Pruebas de usabilidad
- Validación de requisitos mediante prototipos y revisiones con usuarios

### Relación entre ambas

La verificación y la validación son actividades complementarias que pueden solaparse a lo largo del ciclo de vida. No existe una regla general por la que toda validación deba esperar a una verificación completa: prototipos, modelos y productos parciales pueden validarse frente a necesidades y escenarios de uso. Un producto puede cumplir su especificación y no resolver la necesidad real; también puede resultar útil en un contexto de uso aunque presente defectos de conformidad que deban corregirse.

### Niveles de integridad y rigor (IEEE 1012-2024)

IEEE 1012-2024 establece requisitos de proceso de V&V para distintos niveles de integridad y contempla un esquema de cuatro niveles. La asignación debe justificarse mediante el análisis de criticidad y riesgo del sistema o de sus elementos; no equivale a clasificar automáticamente sectores completos ni a aplicar una lista fija de técnicas por nivel. A mayor nivel de integridad, mayor rigor e intensidad de las tareas de V&V.

| Nivel | Interpretación relativa | Aplicación |
|-------|------------------------|------------|
| 1 | Menor rigor relativo dentro del esquema | Tareas y evidencia proporcionadas al riesgo asignado. |
| 2 | Rigor superior al nivel 1 | Mayor profundidad de análisis, revisión y pruebas según las tareas aplicables. |
| 3 | Rigor superior a los niveles 1 y 2 | Evidencia más exigente e independencia cuando lo requiera el proceso. |
| 4 | Mayor rigor dentro del esquema | Máxima intensidad relativa de las tareas de V&V aplicables al elemento. |

La tabla resume la relación ordinal entre niveles; no sustituye los criterios normativos de asignación ni la matriz de tareas del estándar.

## Ejemplo

Un equipo desarrolla un módulo de facturación. **Verificación**: revisan el código contra la especificación de cálculo de impuestos, ejecutan pruebas unitarias que confirman que `calcularImpuesto(monto, tasa)` devuelve el valor esperado, y hacen code review para verificar que no hay vulnerabilidades evidentes. **Validación**: un usuario real prueba el flujo completo de facturación en un entorno de preproducción y confirma que los importes, descuentos y facturas generadas coinciden con lo que espera del negocio. La verificación puede pasar (el código cumple la espec) pero la validación puede fallar (el usuario necesita redondear diferente o mostrar desgloses que la espec no contemplaba).

## Límites y confusiones frecuentes

- **Verificación ≠ pruebas**: la verificación incluye revisiones estáticas, inspecciones y análisis estático, no solo pruebas dinámicas.
- **Validación no se hace solo al final**: aunque la validación del producto completo suele ocurrir cerca del final, la validación de requisitos y prototipos ocurre desde el inicio.
- **Un producto verificado puede no ser válido**: cumplir la especificación no garantiza que resuelva el problema del usuario.
- **V&V no elimina todos los defectos**: reduce el riesgo y la probabilidad de defectos, pero no garantiza ausencia total de errores.

## Visualización

```mermaid
flowchart LR
    subgraph Verif[Verificación - "¿Bien?"]
        R[Requisitos<br/>cumplen SRS]
        D[Diseño<br/>cumple requisitos]
        C[Código<br/>cumple diseño]
        T[Pruebas<br/>cumplen especificación]
    end

    subgraph Valid[Validación - "¿Correcto?"]
        U[Usuario<br/>satisfecho]
        P[Producto<br/>resuelve necesidad]
        A[Acceptance<br/>UAT aprobado]
    end

    R --> D --> C --> T
    U --> P --> A
    R -. "criterios y necesidades" .-> U
    D -. "validación iterativa" .-> P

    style Verif fill:#e3f2fd,stroke:#1565c0
    style Valid fill:#e8f5e9,stroke:#2e7d32
```

**Lectura del diagrama**: ambas líneas representan actividades complementarias que pueden solaparse y retroalimentarse durante el ciclo de vida; no describen una secuencia obligatoria en la que la verificación tenga que terminar antes de validar.

## Enlaces

- [[01-mapas/MOC - Calidad y Testing]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Calidad del software]]
- [[Niveles y tipos de pruebas]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Integración continua y calidad automatizada]]
- [[Validación de requisitos]] — validar frente a necesidades reales empieza en la especificación de requisitos.
- [[Revisión de código]] — verificación estática complementaria a la prueba dinámica.
- [[Testing, verificación y aseguramiento de calidad]] — versión de estas actividades apoyada por IA.
