---
tipo: principle
ambitos:
  - diseno
  - calidad
  - patrones
estado: draft
fuentes:
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---


# Inmutabilidad

## Resumen

La **inmutabilidad** es una propiedad de los datos que garantiza que una vez creados, **no pueden modificarse**. En la ingeniería de software, esto significa que los objetos valor (value objects) una vez instanciados permanecen constantes throughout su ciclo de vida, y cualquier operación que parezca modificar un dato inmutable retorna una nueva instancia con el valor deseado. Este patrón es fundamental para reducir la complejidad en sistemas concurrentes, facilitar el razonamiento sobre el comportamiento del sistema y servir como base para arquitecturas basadas en eventos y *functional programming*. La inmutabilidad no es simplemente "const" o "final": es un principio de diseño que, aplicado de manera consistente, transforma cómo se gestiona el estado a través del sistema.

## Contexto

En el diseño y construcción de software tradicional, el estado mutable es el patrón por defecto: los objetos se crean con algunos campos y estos se modifican a lo largo del tiempo mediante assignaciones, métodos setter o operaciones in-place. Este modelo introduce **complezidad accidental** particularmente cuando hay concurrencia: múltiples hilos o tareas que acceden y modifican el mismo estado compiten por recursos, requiriendo sincronización mediante locks, mutexes o mecanismos de coordinación más sofisticados. Cada operación de escritura se vuelve un punto de potencial fallo: *race conditions*, *deadlocks*, *live locks* y problemas de *visibility de memoria* son las consecuencias directas de mantener estado mutable compartido.

El paradigma de inmutabilidad surgió como respuesta a estas limitaciones, ganando prominencia con el auge de los lenguajes funcionales y el diseño orientado a dominios (DDD). En lugar de modificar objetos existentes, el sistema crea nuevas instancias con los valores actualizados, dejando la instancia original intacta. Esto tiene implicaciones profundas no solo para la concurrencia, sino para la arquitectura completa: facilita el *undo/redo*, el *time-travel debugging*, el *event sourcing* y la *replicación distribuida* sin preocupaciones de consistencia complejas.

En el contexto del **Bloque 3 - Diseño y Construcción de Software**, la inmutabilidad se posiciona como un patrón de diseño que afecta directamente a la gestion de estado, la cohesión de módulos y los acoplamientos entre componentes. No es una técnica aislada, sino un principio que, cuando se adopta consistenteemente, redefine las fronteras entre qué parte del sistema es responsable de mantener estado y cuál simplemente consume y transforma datos.

## Explicación

### Principio fundamental

La inmutabilidad establece que **los datos, una vez creados, no pueden cambiar**. Cuando un "cambio" parece necesario, el sistema debe:

1. **Crear una nueva instancia** con el valor deseado
2. **Dejar la instancia original** sin modificar
3. **Reemplazar la referencia** antigua por la nueva donde sea necesario

Este patrón contrasta con la programación orientada a objetos tradicional donde los objetos tienen métodos que modifican su estado interno (`setState`, `addElement`, `incrementCounter`, etc.).

### Relación con el modelo de memoria

- **Inmutabilidad intrínseca**: Los datos que nunca cambian después de la construcción son *intrínsecamente thread-safe*. Múltiples hilos pueden leer el mismo dato inmutable sin ninguna sincronización, ya que nunca hay escritura concurrenta.
- **Confinamiento por hilo**: Incluso datos mutable pueden ser seguros si están confinados a un solo hilo (pattern thread confinement), pero la inmutabilidad elimina esta restricción entirely.
- **Shared-nothing architecture**: Los sistemas inmutables tienden hacia arquitecturas donde cada componente tiene su propio estado y se comunica mediante mensajes inmutables, eliminando la necesidad de mecanismos de bloqueo costosos.

### Patrones asociados

Varios patrones y técnicas están directamente relacionados con o habilitados por la inmutabilidad:

| Patrón | Descripción | Relación con inmutabilidad |
|--------|-------------|----------------------------|
| **Value Objects (DDD)** | Objetos definidos por su valor, no identidad; frecuentemente inmutables | La mayoría de *value objects* en DDD son inmutables por diseño (`Money`, `Address`, `Coordinate`) |
| **Functional Data Structures** | Estructuras de datos que comparten estructura a través de *structural sharing* para eficiencia | Ejemplos: Clojure's persistent vectors/maps, Scala's immutable collections, Rust's `immutables`, Haskell's immutables por defecto |
| **Copy-on-Write (CoW)** | Escritura copia la estructura y modifica la copia; lectura comparte la original | Habilitado por inmutabilidad subyacente; usado en `CopyOnWriteArrayList`, `CowArc` (Rust), Immer (TypeScript) |
| **Event Sourcing** | Todo cambio se representa como un evento; el estado actual es el resultado de aplicar eventos en orden | La inmutabilidad es la base: los eventos son hechos pasados, nunca se modifican |
| **Immutable Stack / Queue** | Estructuras de datos inmutables con operaciones push/pop que retornan nuevas instancias | Estructural sharing hace estas operaciones O(1) o O(log n) en lugar de O(n) |
| **Functional Programming** | Paradigma donde las funciones son puras y los datos son inmutables por defecto | Lenguajes: Haskell, Erlang, Clojure, F#, Elixir; conceptos que pueden adoptarse en multiparadigma |

### ¿Por qué la inmutabilidad reduce complejidad?

1. **Eliminación de race conditions**: Sin escritura mutable concurrenta, no hay condiciones de carrera.
2. **Simplificación del razonamiento**: Un objeto inmutable puede ser razonado en aislamiento; su valor es constante.
3. **Facilita testing**: Sin efectos secundarios, los tests son más simples y predecibles.
4. **Enable persistent/undo**: Historial completo implícito; el estado anterior siempre está disponible.
5. **Caché seguro**: Datos inmutables pueden ser cached sin invalidación compleja.
6. **Facilita replicación**: En sistemas distribuidos, los datos inmutables se replican trivialmente (mismo dato en todos los nodos).

### Limitaciones y trade-offs

La inmutabilidad no es una bala de plata. Los costos incluyen:

- **Presión de memoria y GC**: Cada "modificación" crea nuevas instancias, aumentando la presión de memoria y la actividad del *garbage collector*.
- **Rendimiento en hot paths**: Para bucles numéricos intensivos o estructuras donde se actualiza frecuentemente un solo campo, la sobrecarga de crear nuevas instancias puede ser prohibitiva.
- **Necesidad de structural sharing**: Para mitigar el costo de las estructuras de datos inmutables, se necesita *structural sharing* (compartir estructura inmutable entre versiones vieja/nueva), lo que agrega complejidad de implementación.
- **Learning curve**: Desarrolladores acostumbrados a mutación deben reaprender patrones: en lugar de `obj.field = value`, hacer `newObj = obj.withField(value)`.

El principio SEKB es: **usar inmutabilidad por defecto para datos de dominio y objetos valor; usar mutación controlada y encapsulada solo cuando los perfiles de rendimiento lo exijan.**

## Ejemplo

### Ejemplo 1: Value Object inmutable en Java (Java 17+)

```java
public final class Money {
    private final Currency currency;
    private final int amount; // centavos, siempre positivo

    public Money(Currency currency, int amount) {
        this.currency = currency;
        this.amount = Math.abs(amount); // normalización en construcción
    }

    public Currency getCurrency() { return currency; }
    public int getAmount() { return amount; }

    // Operaciones "mutadoras" retornan nuevas instancias
    public Money withAmount(int newAmount) {
        return new Money(currency, newAmount);
    }

    public Money add(Money other) {
        if (!this.currency.equals(other.currency)) {
            throw new IllegalArgumentException("Currency mismatch: " + this + " + " + other);
        }
        return new Money(currency, this.amount + other.amount);
    }

    public Money subtract(Money other) {
        if (!this.currency.equals(other.currency)) {
            throw new IllegalArgumentException("Currency mismatch");
        }
        int diff = this.amount - other.amount;
        return new Money(currency, Math.max(diff, 0)); // sin sobregozo negativo
    }

    @Override
    public boolean equals(Object o) { ... }
    @Override
    public int hashCode() { ... }
    @Override
    public String toString() { ... }
}
```

**Uso:**

```java
// Creación inicial
Money price = new Money(EUR, 1999); // €19.99

// "Modificación" → nueva instancia, original sin tocar
Money discounted = price.withAmount(1599); // €15.99
// price sigue siendo €19.99, discounted es €15.99

// Operaciones compuestas
Money total = price.add(new Money(USD, 1000)); // Error: monedas distintas
Money totalUSD = price.withCurrency(USD).add(new Money(USD, 1000));
```

**Beneficios:**
- `price` puede compartirse entre 100 hilos sin ninguna sincronización
- Fácil testing: `Money.add()` siempre produce el mismo resultado para la misma entrada
- Sin necesidad de defensive copies en retornos de método
- Naturalmente compatible con *event sourcing* y *functional patterns*

### Ejemplo 2: Estructura de datos inmutable persistente en Rust

```rust
// En Rust, la inmutabilidad es por defecto, y la mutabilidad debe ser explícita
fn main() {
    let price = Price {
        currency: Currency::EUR,
        amount: 1999,
    };
    
    // "Actualizar" precio: se crea nuevo valor, el original es invariante
    let discounted = Price {
        currency: price.currency,
        amount: 1599,
    };
    
    // Structural sharing con tipos parciales
    let total = Price {
        currency: price.currency,
        amount: price.amount + 500,
    };
    
    println!("Original: {}, Discounted: {}, Total: {}", price, discounted, total);
}
```

### Ejemplo 3: Inmutabilidad con Immer en TypeScript/React

```typescript
import { produce } from 'immer';

// Estado actual (inmutable)
const state = {
  orders: [
    { id: 1, status: 'PENDING' },
    { id: 2, status: 'PENDING' },
  ],
};

// "Actualizar" estado: produce retorna un nuevo estado inmutable
// Pero la sintaxis parece mutación directa (syntactic sugar)
const nextState = produce(state, (draft) => {
  draft.orders[0].status = 'SHIPPED'; // parece mutar, pero es inmutable en realidad
});

// nextState.orders[0].status === 'SHIPPED'
// state.orders[0].status === 'PENDING' (original sin tocar)

// En React:
setState(produce(state, draft => {
  draft.cart.items.push(newItem);
}));
```

**Por qué Immer funciona:** Usa *proxies* (o `Object.defineProperty` en entornos antiguos) para rastrear "mutaciones" aparentes, y genera inmutableamente un nuevo estado basándose en los cambios realizados. Esto combina la ergonomía de la mutación con la seguridad de la inmutabilidad.

## Trade-offs

| Aspecto | Inmutabilidad | Mutabilidad |
|---------|---------------|-------------|
| **Concurrencia** | Thread-safe intrínseca; sin locks necesarios | Requiere sincronización (locks, atomics, channels) |
| **Rendimiento (memoria)** | Mayor presión de GC; nuevas instancias por "cambio" | Menor presión; mismo objeto en memoria |
| **Rendimiento (CPU)** | Overhead de crear nuevas instancias | Mutación in-place, typically faster |
| **Hot paths numéricos** | Desaconsejable (sobrecarga prohibitiva) | Ideal bucles, cálculos numéricos |
| **Testing** | Más simple (sin efectos secundarios) | Más complejo (estado que cambia, efectos colaterales) |
| **Undo/Redo** | Gratuito (historial implícito) | Requiere implementación explícita (memento, snapshots) |
| **Replicación distribuida** | Fácil (mismo dato = consistente) | Complejo (consensus protocols, conflict resolution) |
| **Debugging** | Time-travel posible (estado pasados) | Depuración en tiempo real, harder para historial |
| **Caché** | Seguro (clave → valor fixed) | Requiere invalidación/expire strategies |
| **Learning curve** | Requiere cambio de mentalidad | Familiar para la mayoría de imperativos |

### Cuándo usar cada uno

| Escenario | Recomendación |
|-----------|---------------|
| **Objetos valor, DTOs, entidades de dominio** | **Inmutabilidad por defecto** |
| **Componentes de UI React, estado de formulario** | **Inmutabilidad (Immer u otras libs)** |
| **Event Sourcing, DDD con eventos** | **Inmutabilidad obligatoria** |
| **Bucles numéricos intensivos, compute shaders** | **Mutación encapsulada** |
| **Structs con update frecuente en game loops** | **Mutación controlada + pooling** |
| **Shared state en arquitecturas distribuidas** | **Inmutabilidad + paso de mensajes** |

## Mermaid

```mermaid
flowchart TD
    subgraph Inmutabilidad[Inmutabilidad: características y compromisos]
        direction TB
        IT1[Thread-safe intrínseca] -->|ningún lock necesario| IT2[Testing más simple]
        IT1 -->|sin race conditions| IT3[Undo/Redo gratuito]
        IT2 -->|sin efectos secundarios| IT4[Replicación distribuida fácil]
        IT3 -->|historial implícito| IT5[Debugging time-travel]
        IT4 -->|mismo dato en todos nodos| IT6[Presión de memoria + GC]
        IT5 -->|estado pasados disponibles| IT7[Overhead en hot paths]
        IT6 -->|crea nuevas instancias| IT8[Structural sharing mitiga]
        IT7 -->|sobrecarga de crear instancias| IT9[Solo hot paths no numéricos]
    end

    subgraph Mutabilidad[Mutabilidad: características y compromisos]
        direction TB
        MT1[Rendimiento CPU óptimo] -->|mutación in-place| MT2[Sincronización requerida]
        MT1 -->|ideal para hot paths| MT3[Race conditions risk]
        MT2 -->|locks, atomics, channels| MT4[Testing complejo]
        MT3 -->|race conditions, deadlocks| MT5[Undo/Redo explícito]
        MT4 -->|effects colaterales| MT6[Caché requiere invalidación]
        MT5 -->|memento, snapshots| MT7[Replicación distribuida compleja]
        MT6 -->|invalidación/expire| MT8[Learning curve bajo]
    end

    style Inmutabilidad fill:#f9f,stroke:#333,stroke-width:2px
    style Mutabilidad fill:#ff9,stroke:#333,stroke-width:2px

    note Inmutabilidad "Ventaja: concurrencia segura\nDesventaja: presión memoria"
    note Mutabilidad "Ventaja: rendimiento CPU\nDesventaja: complejidad concurrencia"
```

## Idea clave

**La inmutabilidad no es una restricción arbitraria ni un dogma funcionalista: es un patrón de diseño que, cuando se aplica de manera deliberada y en los lugares adecuados, reduce drásticamente la complejidad accidental del software.** El objetivo no es hacer todo inmutable (lo cual sería innecesario y costoso), sino establecer **inmutabilidad por defecto para datos de dominio y objetos valor**, y reservar la mutación controlada para escenarios donde los perfiles de rendimiento lo exijan (hot paths, bucles numéricos, game loops, UI state transitoria).

La verdadera palanca está en el cambio de mentalidad: dejar de pensar "cómo modifico este objeto" y empezar a pensar "cómo creo una nueva versión con este cambio". Este simple cambio redefine la estructura del código: reduce el acoplamiento entre componentes (dado que nadie puede cambiar el estado de otro sin ser explícito), facilita la paralelización automática y sienta las bases para arquitecturas orientadas a eventos y *functional programming* sin perder compatibilidad con paradigmas imperativos cuando sea necesario.

Como principio SEKB: **"Hazlo inmutable a menos que la razón de rendimiento te obligue a mutarlo; si mutas, confina y encapsula la mutación al mínimo módulo posible."**

## Enlaces

### Enlaces cruzados desde esta nota

- [[modelado-y-diseno-de-software|Modelado y diseño de software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[estado-y-concurrencia|Estado y concurrencia]]
- [[manejo-de-errores|Manejo de errores]]
- [[MOC - Diseño y Construcción]]

### Enlaces recíprocos (añadir en las notas existentes)

- En [[modelado-y-diseno-de-software|Modelado y diseño de software]]: añadir `[[Inmutabilidad]]`
- En [[Abstracción, modularidad y separación de responsabilidades]]: añadir `[[Inmutabilidad]]`
- En [[Cohesión y acoplamiento]]: añadir `[[Inmutabilidad]]`

### Fuentes consultadas

- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]