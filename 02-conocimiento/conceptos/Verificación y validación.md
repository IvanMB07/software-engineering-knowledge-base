---
tipo: concept
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
---

# Verificación y validación

> La **verificación** responde "¿estamos construyendo el producto bien?" (conformidad con la especificación) y la **validación** responde "¿estamos construyendo el producto correcto?" (adecuación a las necesidades reales de los usuarios). Ambas son actividades complementarias a lo largo de todo el ciclo de vida del software.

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

La **validación** comprueba que el producto satisface las necesidades reales del usuario y de los stakeholders en su contexto de uso. Responde si el sistema entregado es el adecuado para el propósito previsto. Requiere un producto ejecutable (o prototipo) y un entorno cercano al real.

Actividades típicas de validación:

- Pruebas de aceptación y UAT (User Acceptance Testing)
- Pruebas beta y pruebas operacionales
- Pruebas de usabilidad
- Validación de requisitos mediante prototipos y revisiones con usuarios

### Relación entre ambas

La verificación y la validación son actividades complementarias que pueden solaparse a lo largo del ciclo de vida. No existe una regla general por la que toda validación deba esperar a una verificación completa: prototipos, modelos y productos parciales pueden validarse frente a necesidades y escenarios de uso. Un producto puede cumplir su especificación y no resolver la necesidad real; también puede resultar útil en un contexto de uso aunque presente defectos de conformidad que deban corregirse.

### Niveles de rigor (IEEE 1012)

El estándar IEEE 1012 define cuatro niveles de integridad según la consecuencia del fallo, que determinan la profundidad de las actividades V&V:

| Nivel | Consecuencia de fallo | Ejemplos | Rigor V&V |
|-------|----------------------|----------|-----------|
| 1. Mínimo | Molestia, sin impacto seguridad/negocio | Herramientas internas, scripts | Revisiones informales, pruebas básicas |
| 2. Bajo | Impacto operativo menor, coste limitado | Apps departamentales, reporting | Inspecciones + pruebas funcionales |
| 3. Medio | Impacto negocio significativo, posible daño | Sistemas bancarios, e-commerce, salud no crítico | Inspecciones formales, cobertura alta, pruebas sistema |
| 4. Alto | Pérdida de vida, daño ambiental, catástrofe financiera | Aeroespacial, médico, nuclear, automotriz | Análisis formal, model checking, pruebas exhaustivas, evidencia de auditoría |

## Ejemplo

Un equipo desarrolla un módulo de facturación. **Verificación**: revisan el código contra la especificación de cálculo de impuestos, ejecutan pruebas unitarias que confirman que `calcularImpuesto(monto, tasa)` devuelve el valor esperado, y hacen code review para verificar que no hay vulnerabilidades evidentes. **Validación**: un usuario real prueba el flujo completo de facturación en un entorno de preproducción y confirma que los importes, descuentos y facturas generadas coinciden con lo que espera del negocio. La verificación puede pasar (el código cumple la espec) pero la validación puede fallar (el usuario necesita redondear diferente o mostrar desgloses que la espec no contemplaba).

## Límites y confusiones frecuentes

- **Verificación â‰  Pruebas**: la verificación incluye revisiones estáticas, inspecciones y análisis estático, no solo pruebas dinámicas.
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

    Verif -->|habilita| Valid
    R --> D --> C --> T
    U --> P --> A

    style Verif fill:#e3f2fd,stroke:#1565c0
    style Valid fill:#e8f5e9,stroke:#2e7d32
```

**Flujo**: la verificación avanza de requisitos a pruebas, y su resultado habilita la validación, que confirma utilidad real.

## Enlaces

- [[01-mapas/MOC - Calidad y Testing]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Calidad del software]]
- [[Niveles y tipos de pruebas]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Integración continua y calidad automatizada]]
