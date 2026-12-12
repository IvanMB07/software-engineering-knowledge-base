---
tipo: concept
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISTQB Foundation Level]]"
---


# Niveles y tipos de pruebas

> Los **niveles de pruebas** definen el alcance y la granularidad de lo que se prueba (componente, integración de componentes, sistema, integración de sistemas y aceptación), mientras que los **tipos de pruebas** definen qué propiedad o dimensión se evalúa (funcional, no funcional, de caja negra, de caja blanca/estructural o relacionada con cambios). Enfoques como smoke y exploratorio describen cómo se seleccionan o diseñan las pruebas. Combinar niveles, tipos y enfoques permite cubrir el sistema desde una unidad hasta los flujos entre sistemas.

## Contexto

El software falla de muchas maneras: un componente individual puede tener errores de lógica, dos componentes pueden no comunicarse correctamente, el sistema completo puede comportarse mal ante un usuario real, y un cambio puede romper funcionalidad que antes funcionaba. No existe un único tipo de prueba que detecte todos los defectos. Organizar las pruebas en niveles y tipos permite elegir la técnica adecuada para cada riesgo, equilibrar coste y cobertura, y detectar defectos lo más temprano posible (principio de *shift-left*).

## Explicación

### Niveles de pruebas

Los niveles de pruebas se organizan por granularidad, desde el componente más pequeño hasta el sistema completo:

| Nivel | Qué se prueba | Objetivo | Quién lo ejecuta típicamente |
|-------|--------------|----------|------------------------------|
| **Componente / unidad** | Una unidad o componente aislado | Verificar su comportamiento y estructura | Desarrolladores |
| **Integración de componentes** | Interfaces e interacciones entre componentes | Detectar defectos en contratos e interacción interna | Desarrolladores / QA |
| **Sistema** | El sistema integrado completo | Evaluar requisitos funcionales y no funcionales de extremo a extremo dentro del sistema | QA / analistas de pruebas |
| **Integración de sistemas** | Interacción entre el sistema y otros sistemas o servicios | Verificar interfaces y flujos entre sistemas | QA / equipos de integración |
| **Aceptación** | El sistema desde la perspectiva de usuarios y stakeholders | Evaluar si satisface criterios de aceptación y necesidades de negocio | Usuarios / Product Owner / QA |

ISTQB distingue cinco niveles: componente, integración de componentes, sistema, integración de sistemas y aceptación. Algunos equipos agrupan los dos niveles de integración bajo una única categoría; conviene conservar la distinción cuando existan integraciones entre sistemas o equipos diferentes. Los niveles no son excluyentes y detectan defectos distintos; encontrar un defecto pronto suele reducir el coste de diagnóstico y corrección.

### Tipos de pruebas

Los tipos de pruebas clasifican qué propiedad del sistema se evalúa, independientemente del nivel:

| Tipo | Qué evalúa | Ejemplo |
|------|-----------|---------|
| **Funcional** | Si el comportamiento cumple los requisitos funcionales | "El usuario puede añadir un producto al carrito" |
| **No funcional** | Atributos como rendimiento, seguridad, usabilidad, fiabilidad o compatibilidad | "La API mantiene la latencia objetivo bajo la carga acordada" |
| **Caja negra** | Comportamiento observable frente a entradas, salidas y requisitos, sin depender de la estructura interna | Particiones de equivalencia y valores límite |
| **Caja blanca / estructural** | Estructura interna, flujo de control, ramas o cobertura de código | Pruebas basadas en ramas y condiciones |
| **Relacionado con cambios** | Si una corrección funciona y si el cambio afecta comportamiento existente | Pruebas de confirmación y regresión |

### Enfoques de prueba

Las categorías funcional/no funcional, caja negra/caja blanca y relacionadas con cambios describen dimensiones distintas y pueden solaparse. Algunas etiquetas habituales describen el enfoque o la selección de pruebas, no una categoría equivalente:

- **Smoke testing:** conjunto reducido de comprobaciones para determinar si una build o despliegue permite continuar con pruebas más profundas.
- **Exploratory testing:** diseño, ejecución y aprendizaje ocurren de forma simultánea; el tester adapta la exploración a la evidencia obtenida.
- **Regression testing:** se selecciona según el impacto del cambio y el riesgo; puede abarcar varios niveles y tipos de prueba.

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

| Tipo | Componente | Integración de componentes | Sistema | Integración de sistemas | Aceptación |
|------|------------|--------------------------|---------|-------------------------|------------|
| Funcional | Regla local | Contratos internos | Función completa | Contratos entre sistemas | Criterios de negocio |
| No funcional | Propiedades locales medibles | Rendimiento/seguridad de interfaz | Carga, seguridad y usabilidad | Latencia y resiliencia entre sistemas | Adecuación al contexto |
| Caja negra | Entradas/salidas | Contratos internos | Requisitos del sistema | Contratos entre sistemas | Criterios de aceptación |
| Caja blanca / estructural | Ramas y condiciones | Cobertura de interacción | Estructura de componentes | Según arquitectura y técnica | Según técnica aplicable |
| Relacionado con cambios | Confirmación y regresión | Regresión de interfaces | Regresión del sistema | Regresión de contratos | Regresión de flujos críticos |

## Ejemplo

Una tienda online implementa una funcionalidad de "aplicar cupón de descuento":

- **Prueba unitaria**: verifica que la función `calcularDescuento(precio, codigoCupón)` devuelve el importe correcto para cada tipo de cupón (porcentaje, fijo, vencido, inválido), con dependencias simuladas (dobles de prueba).
- **Prueba de integración**: verifica que el servicio de cupón se comunica correctamente con el servicio de precios y que el carrito refleja el descuento aplicado.
- **Prueba de sistema**: verifica que un usuario puede añadir productos al carrito, aplicar un cupón y ver el total actualizado en la interfaz completa.
- **Prueba de aceptación**: el dueño del negocio confirma que el flujo de cupón cumple con la regla de negocio acordada (por ejemplo, "un cupón por cliente, no acumulable con otras promociones").

Los tipos aplicados en este ejemplo incluyen pruebas funcionales (el cupón se aplica), no funcionales (latencia bajo carga acordada) y relacionadas con cambios (la regresión confirma que el descuento no se aplica dos veces).

## Límites y confusiones frecuentes

- **Nivel ≠ Tipo**: el nivel define el alcance (qué componentes), el tipo define la propiedad evaluada (qué característica). Una prueba de componente puede ser funcional, no funcional o estructural.
- **Más pruebas ≠ mejor calidad**: cientos de pruebas unitarias que no cubren rutas críticas aportan poco valor. La calidad depende de qué se prueba y con qué criterio de aceptación.
- **Pruebas de sistema sustituyen a pruebas unitarias**: falso. Las pruebas de sistema son lentas y frágiles; no detectan errores de lógica interna con la precisión de una prueba unitaria.
- **La pirámide es una regla rígida**: es una guía, no una ley. Algunos sistemas (APIs sin UI, sistemas embebidos) pueden invertir la forma de la pirámide.

## Visualización

```mermaid
flowchart TD
    subgraph Niveles[Niveles de pruebas]
        C[Componente]
        CI[Integración de componentes]
        S[Sistema]
        SI[Integración de sistemas]
        A[Aceptación]
    end

    subgraph Tipos[Tipos de pruebas]
        F[Funcional]
        NF[No funcional]
        BB[Caja negra]
        WB[Caja blanca / estructural]
        CH[Relacionado con cambios]
    end

    subgraph Enfoques[Enfoques]
        SM[Smoke]
        EX[Exploratoria]
    end

    Niveles -->|se combinan con| Tipos
    S --> SM
    SI --> SM
    C --> EX
    CI --> EX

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