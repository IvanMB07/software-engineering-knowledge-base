---
tipo: practice
ambitos:
  - diseno
  - mantenimiento
  - calidad
estado: draft
fuentes:
  - "[[Cunningham - The WyCash Portfolio Management System (1992)]]"
  - "[[Avgeriou et al. - Managing Technical Debt (2016)]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
aliases:
  - "Refactoring"
---

# Refactorización

La **refactorización** es el proceso de reorganizar el código existente sin cambiar su comportamiento externo, con el objetivo de mejorar su estructura interna, legibilidad y mantenibilidad. Es una práctica esencial en el desarrollo de software continuo, realizada en ráfagas pequeñas y frecuentes como parte del flujo de trabajo diario, no como una actividad aislada o "big bang".

La idea central es que **el diseño del código se degrada con el tiempo** (entropía técnica) si no se invierte en su mantenimiento continuo. La refactorización regular combate esta degradación, manteniendo el código ágil, comprensible y listo para cambiar.

## Cuándo refactorizar

| Señal | Descripción | Acción sugerida |
|-------|-------------|-----------------|
| **Duplicación de código** | Misma o similar lógica en múltiples lugares | Extraer en función/método/shared module; considerar abstracción |
| **Longitud de función excesiva** | Funciones/métodos que superan 30-50 líneas | Dividir en funciones más pequeñas, cada una con una responsabilidad clara |
| **Names obscuros** | Variables, funciones con nombres ambiguos o `x`, `data`, `thing` | Renombrar con intención descriptiva; el nombre debe responder "qué" hace |
| **Comentarios explicativos abundantes** | Código requiere muchos comentarios para ser entendido | Probablemente el código debería reescribirse para ser auto-explicativo |
| **Complejidad ciclomática alta** | CC > 10-15 en funciones críticas | Dividir lógica, usar patrones de estrategia o polimorfismo |
| **Acoplamiento innecesario** | Cambios en una clase rompen código distante | Aplicar Principio de Información Oculta (Parnas 1972), reducir dependencias |

## Refactoring catalogue (catálogo de técnicas comunes)

| Técnica | Descripción | Cuándo aplicar |
|---------|-------------|----------------|
| **Extraer método** (Extract Method) | Mover bloque de código a una función con nombre descriptivo | Bloque largo, lógica repetida, intención clara |
| **Extraer clase** (Extract Class) | Separar responsabilidades en una nueva clase | Una clase tiene demasiadas responsabilidades (viola SRP) |
| **Mover método** (Move Method) | Mover un método a la clase que mejor usa sus datos | Método usa datos de otra clase más que la suya |
| **Mover campo** (Move Field) | Mover un atributo a la clase que lo consume | Campo más usado en otra clase |
| **Renombrar** (Rename) | Cambiar nombre de variable/clase/método para claridad | Nombre no describe intención, o está obsoleto |
| **Sustituir herencia por composición** (Replace Inheritance with Composition) | Preferir composición sobre herencia profunda | Herencia que favorece "is-a" artificial, favorita "has-a" |
| **Sustituir polimorfismo por condicional** (Replace Conditional with Polymorphism) | Eliminar `if/else` o `switch` con polimorfismo | Múltiples ramas condicionales sobre tipos diferentes |
| **Consolidar duplicación** (Consolidate Duplicate Code) | Unir código duplicado en una sola función | Duplicación identificada en varias locaciones |
| **Eliminar parámetro** (Remove Parameter) | Eliminar parámetro que siempre se calcula o es derivado | Parámetro redundantemente calculado desde otros inputs |

## Trade-offs y compromisos

| Enfoque | Beneficio | Riesgo |
|---------|-----------|--------|
| **Refactorizar sin tests** | Mejora inmediata de estructura | Riesgo de introducir bugs sin red de seguridad |
| **Refactorizar con tests** | Seguridad para cambiar, confianza en que comportamiento se preserva | Coste inicial de tests, pero valor a largo plazo |
| **Refactorización "grande" al final** | Limpieza integral antes de release | Alto riesgo, estimaciones imprecisas, posible "analysis paralysis" |
| **Refactorización continua en pequeños pasos** | Deuda técnica controlada, riesgo bajo, progreso constante | Requiere disciplina, puede parecer lento al inicio |

El enfoque recomendado es **refactorización continua**: cada vez que toques código, si ves una oportunidad de mejorar su estructura sin desviarte del objetivo principal, haz el cambio pequeño y seguro (idealmente con tests que lo respalden).

## Mermaid
```mermaid
flowchart TD
    subgraph Técnicas[Principales técnicas de refactorización]
        EM[Extraer método]\nEMC[Extraer clase]\nRM[Renombrar]\nIC[Inline método]\nMC[Mover método]\nICC[Inline clase]\nRPC[Reemplazar parámetro por consulta]\nCDC[Consolidar duplicación]
    end

    subgraph Beneficios[Beneficios principales]
        HC[Alta cohesión]\nBAC[Baño acoplamiento]\nMA[Mayor mantenibilidad]\nTF[Tests más fáciles]\nRD[Reducción deuda]
    end

    subgraph Cuándo[A cuándo aplicar]
        LM[Métodos largos]\nAB[Ambiguedad en nombres]\nDC[Duplicación detectada]\nSRP[Violación SRP]\nAC[Acoplamiento alto]
    end

    EM --> HC
    EMC --> HC
    RM --> BAC
    IC --> MA
    MC --> BAC
    ICC --> MA
    RPC --> TF
    CDC --> RD

    style HC fill:#9f9,stroke:#333
    style BAC fill:#9f9,stroke:#333
    style MA fill:#9f9,stroke:#333
    style TF fill:#9f9,stroke:#333
    style RD fill:#9f9,stroke:#333
```

**Interpretación**: Las técnicas de refactorización aplicadas sistemáticamente conducen a beneficios estructurales (cohesión, menor acoplamiento) y de proceso (mayor mantenibilidad, tests más fáciles, reducción de deuda técnica).

## Ejemplos concretos

### Extraer método antes de refactorizar
```java
// Antes: método largo con lógica compleja
public double calcularTotalConDescuento(List<Pedido> pedidos, double tasaImpuesto, String clienteTipo) {
    double total = 0;
    for (Pedido p : pedidos) {
        double subtotal = p.getCantidad() * p.getPrecio();
        if ("VIP".equals(clienteTipo)) {
            subtotal = subtotal * 0.95;
        }
        total += subtotal * (1 + tasaImpuesto);
    }
    return total;
}

// Después: extraer el cálculo del subtotal con descuento
public double calcularTotalConDescuento(List<Pedido> pedidos, double tasaImpuesto, String clienteTipo) {
    double total = 0;
    for (Pedido p : pedidos) {
        total += calcularSubtotalConDescuento(p.getCantidad(), p.getPrecio(), clienteTipo);
    }
    return total * (1 + tasaImpuesto);
}

private double calcularSubtotalConDescuento(int cantidad, double precio, String clienteTipo) {
    double subtotal = cantidad * precio;
    if ("VIP".equals(clienteTipo)) {
        subtotal = subtotal * 0.95;
    }
    return subtotal;
}
```

### Sustituir condicional por polimorfismo
```csharp
// Antes: condicional que determina comportamiento
public class DescuentoAplicador {
    public decimal Aplicar(Producto producto, decimal precio) {
        if (producto.Tipo == TipoProducto.VIP) {
            return precio * 0.9m; // 10% descuento
        }
        if (producto.Tipo == TipoProducto.Estacional) {
            return precio * 0.95m; // 5% descuento
        }
        return precio; // Sin descuento
    }
}

// Después: polimorfismo natural
public interface IDesuento {
    decimal Aplicar(decimal precio);
}

public class DescuentoVIP : IDesuento {
    public decimal Aplicar(decimal precio) => precio * 0.9m;
}

public class DescuentoEstacional : IDesuento {
    public decimal Aplicar(decimal precio) => precio * 0.95m;
}

public class SinDescuento : IDesuento {
    public decimal Aplicar(decimal precio) => precio;
}

public class DescuentoAplicador {
    private readonly IDesuento _descuento;
    
    public DescuentoAplicador(IDesuento descuento) {
        _descuento = descuento;
    }
    
    public decimal Aplicar(decimal precio) => _descuento.Aplicar(precio);
}
```

---

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Refactorización = Optimización de rendimiento** | No. Refactorización mejora estructura/interna; optimización de rendimiento cambia comportamiento de ejecución. Pueden ser opuestos (refactorización puede añadir indirección que afecta performance). |
| **Refactorización una sola vez al final** | Anti-patirio. La entropía técnica se acumula; refactorizar una vez al final es costoso y arriesgo. La clave es hacerlo continuamente, en pequeños pasos. |
| **Cualquier mejora es refactorización** | No. Agregar funcionalidad nueva, arreglar bugs, o optimizar performance no son refactorización si cambian el comportamiento externo. La refactorización debe preservar comportamiento. |

---

## Idea clave

**Trata la refactorización como higiene dental diaria, no como cirugía mayor**: sesiones cortas y frecuentes de refactorización mantienen el código en condiciones saludables, evitan la acumulación de deuda técnica y mantienen la velocidad de desarrollo a lo largo del tiempo.

---

## Enlaces
- [[Límites, módulos y dependencias]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Decisiones arquitectónicas y ADR]]
- [[Modelado y diseño de software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Complejidad y gestión de la complejidad]]
- [[Deuda técnica]]
- [[Patrones de diseño]]
- [[Manejo de errores]]
- [[MOC - Diseño y Construcción]]
- [[MOC - Fundamentos]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Pruebas unitarias, integración y extremo a extremo]] — las pruebas son la red de seguridad que permite refactorizar sin cambiar el comportamiento.
- [[Diseño para la comprobabilidad]] — un diseño comprobable facilita refactorizar con seguridad.
