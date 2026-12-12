---
tipo: concept
ambitos: [calidad, testing]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISTQB Foundation Level]]"
---


# Niveles y tipos de pruebas

> Los **niveles de pruebas** definen el alcance y la granularidad de lo que se prueba (unidad, integración, sistema, aceptación), mientras que los **tipos de pruebas** clasifican el objetivo o la dimensión que se evalúa (funcional, no funcional, regresión, rendimiento, seguridad, entre otros). Combinar niveles y tipos permite cubrir el sistema desde la unidad más pequeña hasta el flujo completo de usuario.

## Contexto

El software falla de muchas maneras: un componente individual puede tener errores de lógica, dos componentes pueden no comunicarse correctamente, el sistema completo puede comportarse mal ante un usuario real, y un cambio puede romper funcionalidad que antes funcionaba. No existe un único tipo de prueba que detecte todos los defectos. Organizar las pruebas en niveles y tipos permite elegir la técnica adecuada para cada riesgo, equilibrar coste y cobertura, y detectar defectos lo más temprano posible (principio de *shift-left*).

## Explicación

### Niveles de pruebas

Los niveles de pruebas se organizan por granularidad, desde el componente más pequeño hasta el sistema completo:

| Nivel | Qué se prueba | Objetivo | Quién lo ejecuta típicamente |
|-------|--------------|----------|------------------------------|
| **Pruebas unitarias** | Unidades individuales (funciones, métodos, clases) aisladas de sus dependencias | Verificar que cada unidad funciona correctamente de forma aislada | Desarrolladores |
| **Pruebas de integración** | Interacciones entre dos o más componentes, módulos o servicios | Verificar que los componentes colaboran correctamente y que las interfaces funcionan | Desarrolladores / QA |
| **Pruebas de sistema** | El sistema completo e integrado | Verificar que el sistema cumple los requisitos funcionales y no funcionales | QA / Analistas de pruebas |
| **Pruebas de aceptación** | El sistema desde la perspectiva del usuario/stakeholder | Verificar que el sistema cumple las necesidades del negocio y está listo para entregar | Usuarios / Product Owner / QA |

Los niveles no son excluyentes: un mismo sistema puede requerir pruebas en todos los niveles. Cada nivel detecta defectos distintos y a diferente coste: detectar un defecto en una fase temprana suele reducir el coste de diagnóstico y corrección frente a descubrirlo en aceptación o producción; el efecto depende del tipo de defecto y del sistema.

### Tipos de pruebas

Los tipos de pruebas clasifican el objetivo o la dimensión que se evalúa, independientemente del nivel:

| Tipo | Qué evalúa | Ejemplo |
|------|-----------|---------|
| **Funcional** | Qué hace el sistema (requisitos funcionales) | "El usuario puede añadir un producto al carrito" |
| **No funcional** | Cómo lo hace (rendimiento, seguridad, usabilidad, fiabilidad) | "La página carga en menos de 2 segundos" |
| **Regresión** | Comprobar que un cambio no altera comportamientos existentes de forma no deseada | Ejecutar pruebas relevantes tras cambios y en los puntos del pipeline definidos por el riesgo |
| **Humo (smoke)** | Funcionalidad crítica tras un nuevo build | "El sistema arranca y el login funciona" |
| **Rendimiento** | Comportamiento bajo carga | "El sistema soporta 1000 usuarios concurrentes" |
| **Seguridad** | Protección frente a amenazas y vulnerabilidades | "No es posible acceder a datos de otro usuario" |
| **Usabilidad** | Facilidad de uso para el usuario final | "Un usuario nuevo completa la compra en menos de 3 minutos" |
| **Compatibilidad** | Comportamiento en diferentes entornos | "La aplicación funciona en Chrome, Firefox y Safari" |

### Enfoques de prueba

La **prueba exploratoria** es un enfoque en el que aprendizaje, diseño y ejecución de pruebas se realizan de forma simultánea. No equivale a navegar sin objetivo: conviene delimitar una misión o *charter*, registrar observaciones y hallazgos, y adaptar las siguientes pruebas a la evidencia obtenida.

### Pirámide de pruebas

La pirámide de pruebas es una heurística que orienta la distribución relativa de pruebas según velocidad de ejecución, coste de mantenimiento y confianza; la proporción adecuada depende de arquitectura, riesgos y contexto:

```
        /\
       /  \    E2E (pocas, lentas, de alto nivel)
      /====\
     /      \   Integración (medianas)
    /--------\ 
   /          \ Unidad (muchas, rápidas, baratas)
  /____________\
```

- **Base (pruebas unitarias)**: suelen ser numerosas, rápidas y baratas; se ejecutan con alta frecuencia, a menudo en cada commit o conjunto de cambios.
- **Medio (pruebas de integración)**: menos que las unitarias, verifican colaboración entre componentes.
- **Cima (pruebas E2E / de extremo a extremo)**: pocas, lentas, costosas, validan flujos críticos de usuario.

### Relación entre niveles y tipos

Un mismo tipo de prueba puede aplicarse en varios niveles. Por ejemplo:

| Tipo | Nivel unitario | Nivel integración | Nivel sistema | Nivel aceptación |
|------|---------------|-------------------|---------------|------------------|
| Funcional | ✅ Lógica de una función | ✅ Flujo entre servicios | ✅ Característica completa | ✅ Historia de usuario |
| No funcional | ⚠️ Limitado | ✅ Rendimiento de API | ✅ Carga del sistema | ✅ UX real |
| Regresión | ✅ Suite unitaria | ✅ Suite de integración | ✅ Smoke test | ⚠️ Subconjunto crítico |

## Ejemplo

Una tienda online implementa una funcionalidad de "aplicar cupón de descuento":

- **Prueba unitaria**: verifica que la función `calcularDescuento(precio, codigoCupón)` devuelve el importe correcto para cada tipo de cupón (porcentaje, fijo, vencido, inválido), con dependencias simuladas (dobles de prueba).
- **Prueba de integración**: verifica que el servicio de cupón se comunica correctamente con el servicio de precios y que el carrito refleja el descuento aplicado.
- **Prueba de sistema**: verifica que un usuario puede añadir productos al carrito, aplicar un cupón y ver el total actualizado en la interfaz completa.
- **Prueba de aceptación**: el dueño del negocio confirma que el flujo de cupón cumple con la regla de negocio acordada (por ejemplo, "un cupón por cliente, no acumulable con otras promociones").

Los tipos aplicados en este ejemplo incluyen funcional (el cupón se aplica), no funcional (respuesta en menos de 200 ms) y regresión (el descuento no se aplica dos veces al repetir la acción).

## Límites y confusiones frecuentes

- **Nivel ≠ Tipo**: el nivel define el alcance (qué componentes), el tipo define la propiedad evaluada (qué característica). Una prueba unitaria puede ser funcional o no funcional.
- **Más pruebas ≠ mejor calidad**: cientos de pruebas unitarias que no cubren rutas críticas aportan poco valor. La calidad depende de qué se prueba y con qué criterio de aceptación.
- **Pruebas de sistema sustituyen a pruebas unitarias**: falso. Las pruebas de sistema verifican el comportamiento integrado, pero no aíslan unidades y pueden dificultar la localización de defectos internos de una función o componente.
- **La pirámide es una regla rígida**: es una guía, no una ley. Algunos sistemas (APIs sin UI, sistemas embebidos) pueden invertir la forma de la pirámide.

## Visualización

```mermaid
flowchart TD
    subgraph Niveles[Niveles de pruebas]
        U[Unitaria]
        I[Integración]
        S[Sistema]
        A[Aceptación]
    end

    subgraph Tipos[Tipos de pruebas]
        F[Funcional]
        NF[No funcional]
        R[Regresión]
        H[Humo]
        P[Rendimiento]
        Seg[Seguridad]
    end

    Niveles -->|aplican| Tipos

    U --> F
    U --> R
    I --> F
    I --> NF
    I --> R
    S --> F
    S --> NF
    S --> P
    S --> Seg
    A --> F
    A --> H

    style U fill:#e3f2fd,stroke:#1565c0
    style I fill:#e3f2fd,stroke:#1565c0
    style S fill:#e3f2fd,stroke:#1565c0
    style A fill:#e3f2fd,stroke:#1565c0
```

## Enlaces

- [[MOC - Calidad y Testing]]
- [[Verificación y validación]]
- [[Calidad del software]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Dobles de prueba]]
- [[Diseño para la comprobabilidad]]
- [[Cobertura y límites de las métricas]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]