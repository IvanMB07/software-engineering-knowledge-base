---
tipo: concept
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - VerificaciÃ³n y validaciÃ³n de software]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
---

# VerificaciÃ³n y validaciÃ³n

> La **verificaciÃ³n** responde "Â¿estamos construyendo el producto bien?" (conformidad con la especificaciÃ³n) y la **validaciÃ³n** responde "Â¿estamos construyendo el producto correcto?" (adecuaciÃ³n a las necesidades reales de los usuarios). Ambas son actividades complementarias a lo largo de todo el ciclo de vida del software.

## Contexto

Durante el desarrollo de software, un equipo puede entregar cÃ³digo que cumple tÃ©cnicamente con lo especificado pero que no resuelve el problema del usuario, o al revÃ©s: un producto que gusta a los usuarios pero que falla internamente, es inestable o no cumple requisitos regulatorios. Sin distinguir verificaciÃ³n de validaciÃ³n, los equipos confunden "funciona segÃºn el diseÃ±o" con "resuelve la necesidad", lo que deriva en defectos escapados a producciÃ³n, retrabajo costoso y baja satisfacciÃ³n del stakeholder.

## ExplicaciÃ³n

### VerificaciÃ³n

La **verificaciÃ³n** comprueba que los productos de trabajo (requisitos, diseÃ±o, cÃ³digo, pruebas) cumplen con sus especificaciones y estÃ¡ndares definidos. Es una actividad de conformidad: dado un artefacto de entrada y una especificaciÃ³n de referencia, se determina si el artefacto se ajusta a ella.

Actividades tÃ­picas de verificaciÃ³n:

- Revisiones e inspecciones de requisitos, diseÃ±o y cÃ³digo (walkthroughs, inspecciones formales tipo Fagan, peer reviews)
- AnÃ¡lisis estÃ¡tico (linting, anÃ¡lisis de flujo de datos, model checking)
- Pruebas unitarias y de integraciÃ³n contra especificaciones tÃ©cnicas
- RevisiÃ³n de trazabilidad entre requisitos, diseÃ±o, cÃ³digo y casos de prueba

La verificaciÃ³n se realiza de forma continua en cada fase del ciclo de vida. No espera a que exista un producto ejecutable.

### ValidaciÃ³n

La **validaciÃ³n** comprueba que el producto satisface las necesidades reales del usuario y de los stakeholders en su contexto de uso. Responde si el sistema entregado es el adecuado para el propÃ³sito previsto. Requiere un producto ejecutable (o prototipo) y un entorno cercano al real.

Actividades tÃ­picas de validaciÃ³n:

- Pruebas de aceptaciÃ³n y UAT (User Acceptance Testing)
- Pruebas beta y pruebas operacionales
- Pruebas de usabilidad
- ValidaciÃ³n de requisitos mediante prototipos y revisiones con usuarios

### RelaciÃ³n entre ambas

La verificaciÃ³n precede y habilita a la validaciÃ³n: no se puede validar un producto que no se ha verificado. Un producto puede estar verificado (cumple la especificaciÃ³n) pero no validado (no resuelve la necesidad), y viceversa. Ambas actividades se aplican en todas las fases del ciclo de vida, no solo al final.

### Niveles de rigor (IEEE 1012)

El estÃ¡ndar IEEE 1012 define cuatro niveles de integridad segÃºn la consecuencia del fallo, que determinan la profundidad de las actividades V&V:

| Nivel | Consecuencia de fallo | Ejemplos | Rigor V&V |
|-------|----------------------|----------|-----------|
| 1. MÃ­nimo | Molestia, sin impacto seguridad/negocio | Herramientas internas, scripts | Revisiones informales, pruebas bÃ¡sicas |
| 2. Bajo | Impacto operativo menor, coste limitado | Apps departamentales, reporting | Inspecciones + pruebas funcionales |
| 3. Medio | Impacto negocio significativo, posible daÃ±o | Sistemas bancarios, e-commerce, salud no crÃ­tico | Inspecciones formales, cobertura alta, pruebas sistema |
| 4. Alto | PÃ©rdida de vida, daÃ±o ambiental, catÃ¡strofe financiera | Aeroespacial, mÃ©dico, nuclear, automotriz | AnÃ¡lisis formal, model checking, pruebas exhaustivas, evidencia de auditorÃ­a |

## Ejemplo

Un equipo desarrolla un mÃ³dulo de facturaciÃ³n. **VerificaciÃ³n**: revisan el cÃ³digo contra la especificaciÃ³n de cÃ¡lculo de impuestos, ejecutan pruebas unitarias que confirman que `calcularImpuesto(monto, tasa)` devuelve el valor esperado, y hacen code review para verificar que no hay vulnerabilidades evidentes. **ValidaciÃ³n**: un usuario real prueba el flujo completo de facturaciÃ³n en un entorno de preproducciÃ³n y confirma que los importes, descuentos y facturas generadas coinciden con lo que espera del negocio. La verificaciÃ³n puede pasar (el cÃ³digo cumple la espec) pero la validaciÃ³n puede fallar (el usuario necesita redondear diferente o mostrar desgloses que la espec no contemplaba).

## LÃ­mites y confusiones frecuentes

- **VerificaciÃ³n â‰  Pruebas**: la verificaciÃ³n incluye revisiones estÃ¡ticas, inspecciones y anÃ¡lisis estÃ¡tico, no solo pruebas dinÃ¡micas.
- **ValidaciÃ³n no se hace solo al final**: aunque la validaciÃ³n del producto completo suele ocurrir cerca del final, la validaciÃ³n de requisitos y prototipos ocurre desde el inicio.
- **Un producto verificado puede no ser vÃ¡lido**: cumplir la especificaciÃ³n no garantiza que resuelva el problema del usuario.
- **V&V no elimina todos los defectos**: reduce el riesgo y la probabilidad de defectos, pero no garantiza ausencia total de errores.

## VisualizaciÃ³n

```mermaid
flowchart LR
    subgraph Verif[VerificaciÃ³n - "Â¿Bien?"]
        R[Requisitos<br/>cumplen SRS]
        D[DiseÃ±o<br/>cumple requisitos]
        C[CÃ³digo<br/>cumple diseÃ±o]
        T[Pruebas<br/>cumplen especificaciÃ³n]
    end

    subgraph Valid[ValidaciÃ³n - "Â¿Correcto?"]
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

**Flujo**: la verificaciÃ³n avanza de requisitos a pruebas, y su resultado habilita la validaciÃ³n, que confirma utilidad real.

## Enlaces

- [[01-mapas/MOC - Calidad y Testing]]
- [[IEEE 1012 - VerificaciÃ³n y validaciÃ³n de software]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Calidad del software]]
- [[Niveles y tipos de pruebas]]
- [[Pruebas unitarias, integraciÃ³n y extremo a extremo]]
- [[IntegraciÃ³n continua y calidad automatizada]]
