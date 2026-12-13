---
tipo: principle
ambitos:
  - diseno
  - calidad
  - patrones
estado: draft
fuentes:
  - "[[Cohn - User Stories Applied (2004)]]"
  - "[[Avgeriou et al. - Managing Technical Debt (2016)]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
---


# Principios de diseño

## Resumen

Los principios de diseño son directrices fundamentales que orientan la toma de decisiones en el desarrollo de software para producir sistemas mantenibles, escalables y adaptables a lo largo de su vida útil. Estos principios surgieron del necesidad de sistematizar buenas prácticas y proporcionar un vocabulario común para evaluar la calidad del diseño. Incluyen categorías como los principios SOLID, los patrones GRASP y principios de arquitectura limpia, todos orientados a reducir la complejidad accidental y a mejorar la cohesión y el acoplamiento adecuados del sistema.

## Contexto

En la ingeniería de software, las decisiones de diseño determinan qué tan fácil es mantener, extender y refactorizar un sistema. Sin principios de diseño consistentes, los equipos tienden a acumular deuda técnica a través de acoplamiento indebido, baja cohesión y diseño rígido que dificulta el cambio. Los principios de diseño proporcionan criterios objetivos para evaluar arquitecturas, patrones y estructuras de código, ayudando a los equipos a tomar decisiones informadas sobre cómo organizar sus sistemas y gestionar la evolución a largo plazo.

## Explicación

### Principios SOLID (Martin, Clean Architecture)

Los principios SOLID son cinco directrices para el diseño orientado a objetos, definidas por Robert C. Martin y catalogadas en *Clean Architecture*:

1. **Single Responsibility Principle (SRP)**: Una clase debe tener una sola razón para cambiar. Cada clase debe encargarse de una sola responsabilidad, encapsulando un solo aspecto del comportamiento del sistema.

2. **Open/Closed Principle (OCP)**: Las entidades de software deben estar abiertas para extensión pero cerradas para modificación. Nueva funcionalidad debe añadirse mediante extensión (subclases, nuevos módulos) sin modificar código existente que ya funciona.

3. **Liskov Substitution Principle (LSP)**: Las subclases deben poder sustituir a sus clases base sin alterar el comportamiento correcto del programa. El subtipado debe ser comportamentalmente transparente: las subclases deben ser substitutibles por sus padres sin que el sistema falle.

4. **Interface Segregation Principle (ISP)**: Los clientes no deberían verse obligados a depender de interfaces que no usan. Es preferible tener muchas interfaces específicas y pequeñas que una interfaz general y gruesa que fuerce a implementar métodos innecesarios.

5. **Dependency Inversion Principle (DIP)**: Las dependencias deben dirigirse a abstracciones, no a concretos. Los módulos de alto nivel no deben depender de módulos de bajo nivel; ambos deben depender de abstracciones (interfaces o clases abstractas) estables.

### Patrones GRASP (Beck, Wojciak, Martin)

Los patrones GRASP (General Responsibility Assignment Software Patterns) proporcionan un conjunto más granular de patrones para asignar responsabilidades en el diseño orientado a objetos:

- **Creator**: Quien crea un objeto sabe quiénes son sus colaboradores naturales. La regla general: la clase A crea una instancia de clase B si B contiene los datos de A, referencia a A, usa A con frecuencia o registra A en una colección.

- **Information Expert (Información Experta)**: Asigna la responsabilidad al objeto que tiene la información necesaria para cumplirla. Este patrón responde a la pregunta "¿dónde reside la información necesaria para cumplir esta responsabilidad?". Es el patrón fundamental para el encapsulamiento y la cohesión.

- **Low Coupling (Bajo Acoplamiento)**: Mantener los módulos lo más independientes posible. Los cambios en un módulo deben impactar mínimamente en otros. Se logra mediante inyección de dependencias, interfaces y inversiones de dependencia.

- **High Cohesion (Alta Cohesion)**: Un módulo debe tener una sola responsabilidad bien definida, con todas sus elementos interna relacionados hacia un mismo propósito. La cohesión funcional es el objetivo deseable.

- **Pure Fabrication (Creación Pura)**: Crear clases que no representan conceptos del dominio pero que cumplen una función técnica útil (DTOs, estrategias, validadores, transfer objects). Estas clases ayudan a distribuir responsabilidad cuando ningún dominio natural las posee.

- **Indirection (Indirección)**: Introducir una capa intermedia entre componentes que varían independientemente. Reduce el acoplamiento directo y permite variar una parte sin afectar la otra.

- **Polymorphism (Polimorfismo)**: Usar polimorfismo para diversificar comportamiento sin condicionales `if/else` o `switch` sobre tipos. Diversifica el comportamiento de manera extensible.

- **Protected Variations (Variaciones Protegidas)**: Envolver la variabilidad esperada detrás de una abstracción estable. Identificar qué partes del sistema se espera que cambien y proteger el resto de esos cambios.

### Principios de arquitectura asociados

- **Separación de Responsabilidades (SoC, Separation of Concerns)**: Dividir el sistema en módulos con responsabilidades distintas y bien definidas, de modo que cada uno aborde un aspecto del problema sin interferir en los demás. Es el principio fundador de la modularidad moderna.

- **Ocultamiento de Información (Parnas, 1972)**: Cada módulo debe ocultar sus decisiones de diseño difíciles o propensas a cambio detrás de una interfaz estable. La descomposición modular debe basarse en qué debe ocultarse, no en el flujo de datos.

- **Dependency Inversion (Inversión de Dependencia, DIP)**: Los detalles deben depender de las abstracciones, no al revés. Este principio, combinado con SoC y ocultamiento de información, forma la base de arquitecturas limpias (Clean Architecture, Hexagonal Architecture).

## Ejemplo

**Antes (violando principios SOLID y GRASP)**:

```java
class PedidoService {
    private Database db;
    private EmailSender email;
    private ReportGenerator reports;
    private Cache cache;
    private Logger logger;
    
    void procesarYPReportar(Pedido p) {
        // 1. Guardar en BD
        db.guardar(p);
        
        // 2. Enviar email de confirmación
        email.enviar(p.getCliente().getEmail(), "Pedido confirmado");
        
        // 3. Generar reporte estadístico
        reports.generarVentaDiaria();
        
        // 4. Actualizar cache
        cache.actualizar("estadisticas-ventas", p.getTotal());
        
        // 5. Loguear operación
        logger.log("Pedido procesado: " + p.getId());
    }
}
```

**Después (aplicando principios SOLID y GRASP)**:

```java
// SRP: cada interfaz una responsabilidad única
interface PedidoRepository { Pedido guardar(Pedido p); Optional<Pedido> buscar(IdPedido id); }
interface Notificador { void notificar(Cliente c, String mensaje); }
interface RepositorioReportes { void registrarVenta(Venta v); }
interface CacheService { void actualizar(String clave, Object valor); }
interface Logger { void log(String mensaje); }

// DIP: dependencias hacia abstracciones, no concretos
class PedidoService {
    private final PedidoRepository repo;
    private final Notificador notificador;
    private final RepositorioReportes reportes;
    private final CacheService cache;
    private final Logger logger;
    
    // High Cohesion: orquestación, no implementación
    PedidoService(PedidoRepository repo, Notificador notificador,
                  RepositorioReportes reportes, CacheService cache, Logger logger) {
        this.repo = repo; this.notificador = notificador;
        this.reportes = reportes; this.cache = cache; this.logger = logger;
    }
    
    void procesar(Pedido p) {
        repo.guardar(p);
        notificador.notificar(p.getCliente(), "Pedido confirmado");
        reportes.registrarVenta(Venta.from(p));
        cache.actualizar("estadisticas-ventas", p.getTotal());
        logger.log("Pedido procesado: " + p.getId());
    }
}
```

### Aplicación de GRASP: Information Expert

En lugar de que `PedidoService` sepa de todos los detalles del sistema, el patrón Information Expert asigna responsabilidades al objeto que tiene la información necesaria:

- **Crear pedido**: `PedidoFactory.crear(...)` (Creator pattern - la fábrica sabe qué objetos crear)
- **Calcular total**: `pedido.calcularTotal()` (Information Expert - el pedido sabe sus líneas y precios)
- **Validar consistencia**: `pedido.esValido()` (Information Expert - el pedido conoce sus propias reglas de negocio)
- **Obtener cliente**: `pedido.getCliente()` (Information Expert - el pedido tiene referenciado al cliente)

## Trade-offs

| Principio | Beneficio | Compromiso / Riesgo |
|-----------|-----------|---------------------|
| **SRP** | Código más comprensible, testing más fácil, cambio localizado | Puede crear muchas clases pequeñas, dificultad en el nombramiento coherente |
| **OCP** | Código extensible sin riesgos de romper lo existente | Abstracción prematura (YAGNI), interfaces innecesarias, sobre-ingeniería |
| **LSP** | Subtipado seguro, polymorphism funcional, jerarquías saludables | *Fragile base class problem*, jerarquías profundas, subclases frágiles |
| **ISP** | Interfaces pequeñas y enfocadas, implementaciones limpias | *Interface explosion*, muchas interfaces pequeñas que complican el mantenimiento |
| **DIP** | Desacoplamiento fuerte, testabilidad, implementaciones swappable | *Indirección overhead*, capa extra de complejidad, curva de aprendizaje |
| **Alta Cohesion** | Módulos comprensibles, cambio localizado, responsabilidad única | Riesgo de sobre-cohesión artificial, acoplamiento interno forzado |
| **Low Coupling** | Módulos intercambiables, evolución independiente, testing en aislamiento | Mayor número de interfaces/contratos que mantener, posible sobre-capas |
| **GRASP Information Expert** | Asignación natural y descobierta de responsabilidades | Puede resultar en objetos con demasiada responsabilidad (God Object) si no se cuida |
| **GRASP Creator** | Creación de objetos en el contexto correcto | Regla heurística; puede necesitar refinamiento con más contexto de dominio |

## Mermaid

```mermaid
flowchart TD
    subgraph SOLID[Principios SOLID]
        SRP[Single Responsibility Principle]
        OCP[Open/Closed Principle]
        LSP[Liskov Substitution Principle]
        ISP[Interface Segregation Principle]
        DIP[Dependency Inversion Principle]
    end
    
    subgraph GRASP[Patrones GRASP]
        Creator[Creator]
        IE[Information Explicit]
        LC[Low Coupling]
        HC[High Cohesion]
        PF[Pure Fabrication]
        IV[Protected Variations]
        POL[Polymorphism]
    end
    
    subgraph ARCH[Principios de Arquitectura]
        SoC[Separación Responsabilidades]
        OH[Ocultamiento Información]
        DI[Dependency Inversion]
    end
    
    SOLID -->|fundamenta| ARCH
    GRASP -->|complementa| SOLID
    GRASP -->|implica| ARCH
    HC -->|objetivo deseable| LC
    
    style SOLID fill:#e3f2fd,stroke:#1565c0
    style GRASP fill:#e8f5e9,stroke:#2e7d32
    style ARCH fill:#fff3e0,stroke:#ef6c00
    
    note SOLID "Cinco principios para OO" .lab
    note GRASP "Nueve patrones de asignación" .lab
    note ARCH "Principios transversales" .lab
```

## Idea clave

Los principios de diseño no son reglas absolutas ni dogmas inquebrantables; son directrices con juicio contextual. **SOLID proporciona el marco estructural para el diseño orientado a objetos**, **GRASP ofrece patronos más granulares y prácticos de asignación de responsabilidades**, y los **principios de arquitectura (SoC, ocultamiento, DIP) operan a niveles superiores de granularidad y organización del sistema**. La verdadera competencia en diseño de software radica en saber cuándo aplicar cada principio, cuándo combinarlos y cuándo excederse (abstracción prematura, over-engineering). El objetivo no es aplicar todos los principios al pie de la letra, sino usarlos como lentes para evaluar y mejorar la calidad del diseño, equilibrando la necesidad de cambio contra la complejidad introducida. **Un diseño que respeta SRP, DIP y cohesión funcional, pero que evita sobre-aplicar OCP o crear interfaces excesivas, suele ser más mantenible que un diseño "puramente SOLID" que sofoca la productividad.**

## Enlaces
- [[Límites, módulos y dependencias]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Patrones de diseño]]
- [[API y contratos]]
- [[MOC - Diseño y Construcción]]
- [[Manejo de errores]]
- [[Diseño para la comprobabilidad]] — principio de diseño aplicado a la testabilidad.
- [[Principios de seguridad]] — principios de diseño seguro complementarios a los de estructura.
