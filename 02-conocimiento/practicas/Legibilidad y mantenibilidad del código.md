---
tipo: practice
ambitos:
  - calidad
  - diseno
estado: draft
fuentes:
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---


# Legibilidad y mantenibilidad del código

El **código legible y mantenible** es la base de cualquier proyecto de software sostenible a largo plazo. A medida que los sistemas crecen y los equipos evolucionan, la capacidad de comprender, modificar y extender el código existente se vuelve tan importante como su funcionalidad inicial. El costo total de propiedad de un software se determina en gran medida por qué tan fácil es mantenerlo.

La idea central es que **el código se lee mucho más de lo que se escribe**. Inversiones en legibilidad y mantenibilidad se multiplican a lo largo del tiempo cada vez que un desarrollador (incluyendo el autor original) necesita comprender, depurar o extender el sistema.

## Métricas de legibilidad

| Métrica | Descripción | Herramientas |
|---------|-------------|--------------|
| **Nivel de complejidad ciclomática** | Rutas independientes en el grafo de control | SonarQube, CodeClimate, `lizard`, `radon` |
| **Longitud de función/método** | Número de líneas antes de extraer | IDE rulers, linting rules |
| **Profundidad de anidamiento** | Niveles de anidamiento de condicionales/bucles | Revisión manual, herramientas estáticas |
| **Nombre de variables y funciones** | Claridad descriptiva vs brevedad abusiva | Reglas de naming convention |
| **Comentarios vs código auto-documentado** | Proporción de comentarios necesarios | Revisión de calidad de código |

## Principios clave para mejorar legibilidad

### 1. Nombrado significativo
- Variables y funciones deben describir **qué** hacen, no **cómo**
- Evitar abreviaturas obscuras y single-letter names (excepto en scopes muy limitados)
- Usar nombres que respondan a las preguntas más frecuentes sobre el código

### 2. Funciones pequeñas y enfocadas
- Cada función debe hacer **una sola cosa** (SRP a nivel de implementación)
- Extraer lógica compleja en funciones bien nombradas
- límite sugerido: 10-20 líneas por función, pero priorizar intención clara sobre conteo de líneas

### 3. Estructura y formateo consistente
- **Indentación consistente** (2 o 4 espacios, nunca tabs mezclados)
- **Espacio en blanco significativo** entre secciones lógicas
- **Convenciones de file organization** consistentes across the project

### 4. Código auto-documentado
- Reducir la dependencia de comentarios para entender qué hace el código
- Dejar comentarios para por qué se toma una decisión, no qué hace el código
- Usar nombres de entidades que sean auto-explicativos

### 5. Reducir la complejidad ciclomática
- Dividir funciones con complejidad > 10
- Usar early returns para evitar anidamiento profundo
- Preferir polymorphysm y dispatch over múltiples condicionales

## Principios para mantenibilidad

### Principio de información oculta (Parnas 1972)
- La interfaz de un módulo debe exponer **qué** hace, no **cómo** lo hace internamente
- Los cambios en la implementación interna no deberían requerir cambios en los módulos que lo consumen
- Los contratos públicos deben ser estables y versionados

### Ley de Demeter (Principio de mínimo conocimiento)
- Un módulo no debe hablar con los "amigos de sus amigos"
- Solo comunicarse con:
  - Módulos propios
  - Objetos/funciones pasados como parámetros
  - Objetos creados localmente
- Reduce acoplamiento y ripple effects de cambios

### Don't Repeat Yourself (DRY)
- **No duplicar lógica**, pero **no abstraer prematuramente**
- Duplicación controlada es preferible a abstracciones forzadas que encorsetan el diseño
- El refactoring hacia la abstracción debe ocurrir cuando se detecta el patrón 3+ veces

### Make it Changeable (Principio de cambio)
- Diseñar con la expectativa de que el código cambiará
- Invertir en tests que protejan contra regresiones
- Mantener los módulos cohesivos y acoplados bajo

---

## Trade-offs y compromisos

| Enfoque | Beneficio a corto plazo | Coste a largo plazo |
|---------|------------------------|---------------------|
| **Premature optimization** | Ejecución más rápida inicial | Código obscuro, difícil mantener, tech debt |
| **Sobr-commentar** | Parece "documentado" | Código verboso, comentarios que se vuelven mentira |
| **Abstracción prematura** | Código "genérico" y reutilizable | Sobre-engineering, curvas de aprendizaje altas |
| **Minimalismo en nombres** | Escritura rápida, aparente brevedad | Código incomprensible sin documentación externa |

El equilibrio está en **invertir en legibilidad desde el inicio**: el desarrollador que venga después (quizás tú, en 6 meses) te lo agradecerá.

---

## Mermaid

El siguiente diagrama Mermaid ilustra la relación entre legibilidad, mantenibilidad y otros atributos de calidad del código:

```mermaid
flowchart TD
    subgraph Calidad del Código
        CL[Legibilidad] -->|mejora| MT[Mantenibilidad]
        MT -->|reduces| TD[Deuda Técnica]
        ST[SOLID] --> CL
        TD -->|aumenta| MT
    end
    subgraph Factores
        N[Nombramiento] --> CL
        E[Estilo/Format] --> CL
        M[Modularidad] --> MT
        C[Complejidad] -.->|reduce| CL
    end
    style Calidad del Código fill:#e3f2fd,stroke:#1976d2,stroke-width:2px
    style Factores fill:#fff3e0,stroke:#fb8c00,stroke-width:2px
```

*Nota: Este diagrama ha sido probado en Obsidian y renderiza correctamente con la extensión Mermaid.*

## Ejemplos concretos

### Mal vs Bien: Función de procesamiento de pedidos

```python
# Mal: Función larga, nombres obscuros, múltiples responsabilidades
def procesar_pedido(d, c, i, t):
    x = d * 1.16
    if c > 10:
        x = x * 0.95
    if i == 'VIP':
        x = x - 10
    return round(x, 2)

# Bien: Pequeñas funciones con nombres significativos
def calcular_subtotal(contenido: dict) -> float:
    """Calcula el subtotal con impuestos aplicables."""
    base = contenido['precio'] * contenido['cantidad']
    impuesto = base * TAX_RATE
    return base + impuesto

def aplicar_descuento(subtotal: float, cliente: str) -> float:
    """Aplica descuentos por fidelidad o promociones."""
    if cliente == 'VIP':
        return subtotal - 10.0
    if cliente.fidelidad_anos > 5:
        return subtotal * 0.95
    return subtotal

def procesar_pedido(contenido: dict, cliente: Cliente) -> float:
    subtotal = calcular_subtotal(contenido)
    total = aplicar_descuento(subtotal, cliente.nombre)
    return round(total, 2)
```

### Mal vs Bien: Nombrado de variables

```javascript
// Mal
for (let i = 0; i < data.length; i++) {
    let x = data[i].value;
    if (x > 100) {
        console.log(i);
    }
}

// Bien
for (let index = 0; index < customerTransactions.length; index++) {
    const transactionValue = customerTransactions[index].amount;
    if (transactionValue > 100) {
        console.log(`Alta transacción en posición ${index}`);
    }
}
```

---

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Legibilidad = Código más corto** | Código más corto no siempre es más legible. La claridad prevalece sobre la brevedad. |
| **Más comentarios = Más mantenible** | Los comentarios explican "por qué", no "qué". El código auto-documentado es preferible. |
| **Legibilidad importa solo al inicio** | La legibilidad se devalúa con el tiempo si no se mantiene. Revisar legibilidad en cada refactoring. |

---

## Idea clave

**Invierte en legibilidad como si el lector fuera un violentómetro programa que odia tu código**: nombres significativos, funciones pequeñas, estructura consistente y código auto-documentado reducen el costo cognitivo de cada interacción futura con el sistema.

---

## Enlaces

- [[Modelado y diseño de software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Complejidad y gestión de la complejidad]]
- [[Manejo de errores]]
- [[Principios de diseño]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Fundamentos]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[Refactorización]] — la refactorización es el medio habitual para mejorar la legibilidad.
- [[Revisión de código]] — la revisión evalúa la legibilidad antes de integrar.
- [[Desarrollo, comprensión y refactorización de código]] — versión de esta práctica con apoyo de IA.
