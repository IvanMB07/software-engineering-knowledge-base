---
tipo: concept
ambitos:
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[IEEE 610.12-1990 - Glosario de terminologÃ­a de IngenierÃ­a del Software]]"
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
---


# Cohesión y acoplamiento

La **cohesión** mide qué tan enenfocadas y relacionadas están las responsabilidades *dentro* de un módulo o componente. El **acoplamiento** mide qué tan dependientes están unos módulos de otros. Juntos son los criterios fundamentales para evaluar y diseñar la estructura modular de un sistema de software: **cohesión alta, acoplamiento bajo** es el objetivo de una buena descomposición.

La idea central es que un sistema bien estructurado agrupa funcionalidades que cambian juntas (cohesión) y minimiza las dependencias entre partes que cambian por razones distintas (acoplamiento). Esto reduce el coste de cambio, facilita el testing, la comprensión y la evolución independiente de los componentes.

## Contexto

Cuando descomponemos un sistema en módulos, componentes o servicios, enfrentamos una decisión de diseño: **¿qué agrupamos y qué separamos?**. La cohesión y el acoplamiento proporcionan un vocabulario y criterios objetivos para tomar esa decisión.

- **Cohesión** responde a: *"¿Las partes de este módulo pertenecen juntas?"*
- **Acoplamiento** responde a: *"¿Este módulo puede cambiar sin forzar cambios en otros?"*

Estos conceptos, formalizados por **Yourdon y Constantine (1979)** en *Structured Design*, siguen siendo la base de la modularidad moderna — desde diseño de clases y paquetes hasta arquitectura de microservicios.

## Explicación

### Cohesión: tipos y escala

La cohesión describe la **fuerza de la relación funcional** entre los elementos dentro de un módulo. Escala de mayor a menor deseabilidad:

| Nivel | Nombre | Descripción | Ejemplo |
|-------|--------|-------------|---------|
| **Más alta** | **Funcional** | Todos los elementos contribuyen a una *única* tarea bien definida | Módulo `CalculadoraIVA`: calcular, redondear, validar base imponible |
| | **Secuencial** | La salida de un elemento es entrada del siguiente (pipeline) | `ValidarEntrada → Transformar → Persistir` |
| | **Comunicacional** | Operan sobre los *mismos datos* pero sin flujo secuencial estricto | `LeerCliente, ActualizarCliente, BorrarCliente` (mismo DAO) |
| | **Procedimental** | Secuencia de pasos sin compartir datos necesariamente | `InicializarBD, CargarConfig, IniciarServidores` |
| | **Temporal** | Se ejecutan en el mismo momento (inicio, apagado) | `StartupModule`: logs, métricas, conexiones, cache warm-up |
| | **Lógica** | Operaciones *similares* agrupadas por tipo, no por dato | `MathUtils`: `max, min, avg, sqrt, log` (datos heterogéneos) |
| **Más baja** | **Coincidental** | Sin relación real; agrupación arbitraria | `Utils`: `enviarEmail, parsearFecha, calcularHash, ordenarLista` |

> **Regla práctica**: Buscar **cohesión funcional**. Si un módulo tiene cohesión lógica o coincidental, suele indicar que mezcla responsabilidades que deberían separarse.

### Acoplamiento: tipos y escala

El acoplamiento describe la **fuerza de la dependencia** entre módulos. Escala de menor a mayor deseabilidad:

| Nivel | Nombre | Descripción | Ejemplo |
|-------|--------|-------------|---------|
| **Más bajo** | **Por datos** | Intercambio de *datos simples* (DTOs, parámetros primitivos) | `crearPedido(PedidoDTO): PedidoId` |
| | **Por mensaje / evento** | Comunicación asíncrona vía eventos inmutables | `OrderService` publica `OrderCreated` → `NotificationService` consume |
| | **Por control** | Un módulo pasa *banderas/flags* que dictan el flujo del otro | `procesar(pedido, esUrgente=true)` → `if (esUrgente) ...` |
| | **Por estampa (stamp)** | Se pasa una estructura completa pero se usa solo parte | `procesar(UsuarioCompleto)` pero solo se usa `usuario.email` |
| | **Por contenido** | Acceso directo a *variables/estado interno* de otro módulo | `otroModulo.variablePrivada = 5` |
| | **Global** | Dependencia de *variables globales* o *singletons* compartidos | `Config.globalSettings`, `Database.connection` |
| **Más alto** | **Híbrido / común** | Combinación de varios de los anteriores (el peor caso) | Módulo A llama a B pasando flag, accediendo a global, y leyendo campo privado de C |

> **Regla práctica**: **Minimizar acoplamiento por contenido, control, estampa y global**. Favorecer **acoplamiento por datos** (contratos explícitos) o **por mensaje/evento** (desacoplamiento temporal).

### Relación entre cohesión y acoplamiento

| Situación | Cohesión | Acoplamiento | Consecuencia |
|-----------|----------|--------------|--------------|
| **Ideal** | Alta (funcional) | Bajo (datos/mensaje) | Cambios localizados, testing fácil, evolución independiente |
| **Módulo "Dios"** | Baja (coincidental) | Alto (contenido/global) | Cambio en cualquier parte rompe todo, testing imposible |
| **Fragmentación excesiva** | Alta (artificial) | Alto (muchos contratos) | Overhead de coordinación, latencia, complejidad operativa |
| **Capas mal definidas** | Media | Alto (control/estampa) | Fuga de responsabilidades entre capas, ciclos de dependencia |

**Principio guía (Parnas, 1972; Yourdon & Constantine, 1979)**: *La descomposición óptima maximiza cohesión y minimiza acoplamiento simultáneamente*. No son independientes: aumentar cohesión funcional suele reducir acoplamiento (menos razones para cambiar → menos dependencias).

### Métricas y detección

| Métrica | Qué mide | Umbral típico |
|---------|----------|---------------|
| **LCOM (Lack of Cohesion of Methods)** | Cohesión a nivel clase (cuántos pares de métodos no comparten campos) | LCOM < 0.5 (idealmente 0) |
| **CBO (Coupling Between Objects)** | Número de clases a las que una clase está acoplada | CBO < 10 |
| **RFC (Response For a Class)** | Métodos invocados potencialmente (incluyendo heredados) | RFC < 50 |
| **Afferent / Efferent Coupling (Ca / Ce)** | Dependencias entrantes / salientes de un paquete | Inestabilidad I = Ce / (Ca + Ce); buscar balance según *Stable Dependencies Principle* |
| **Fan-in / Fan-out** | Módulos que llaman / a los que llama un módulo | Fan-out bajo, fan-in alto para utilidades compartidas |

### Aplicación a distintos niveles de granularidad

| Nivel | Cohesión se traduce en... | Acoplamiento se traduce en... |
|-------|---------------------------|-------------------------------|
| **Función / Clase** | Single Responsibility Principle (SRP) | Dependency Inversion, programar a interfaces |
| **Módulo / Paquete** | *Package Cohesion* (REP, CCP, CRP) | *Package Coupling* (ADP, SDP, SAP) |
| **Servicio / Microservicio** | *Bounded Context* (DDD), *Single Team Ownership* | *API Contracts*, *Event-driven*, *Consumer-Driven Contracts* |
| **Sistema** | *Domain alignment*, *Business capability* | *Integration patterns*, *Anti-corruption layers* |

## Ejemplo

**Contexto**: Refactorizar un módulo `GestionUsuarios` que tiene cohesión lógica y acoplamiento por control/contenido.

**Antes (problemático)**:

```java
// Cohesión lógica: agrupa "operaciones de usuario" sin criterio funcional único
// Acoplamiento por control: flag 'modo' dicta comportamiento
// Acoplamiento por contenido: accede a BD directamente desde lógica de negocio
class GestionUsuarios {
    private Database db; // acoplamiento a implementación concreta
    
    void procesar(Usuario u, String modo) { // flag de control
        if ("registrar".equals(modo)) {
            validar(u);
            db.insert("usuarios", u.toMap()); // SQL embebido
            emailService.enviarBienvenida(u.email); // dependencia oculta
        } else if ("actualizarPerfil".equals(modo)) {
            validar(u);
            db.update("usuarios", u.id, u.toMap());
        } else if ("baja".equals(modo)) {
            db.delete("usuarios", u.id);
            facturacion.cancelarSuscripciones(u.id); // acoplamiento transversal
        }
    }
}
```

**Después (cohesión funcional, acoplamiento por datos/mensaje)**:

```java
// 1. Cohesión funcional: cada clase una responsabilidad
interface UsuarioRepository {
    UsuarioId guardar(Usuario u);
    Optional<Usuario> buscar(UsuarioId id);
    void actualizar(Usuario u);
    void eliminar(UsuarioId id);
}

// Implementación desacoplada de BD (acoplamiento por datos vía interfaz)
class JpaUsuarioRepository implements UsuarioRepository { ... }

// 2. Casos de uso explícitos (cohesión funcional)
class RegistrarUsuario {
    private final UsuarioRepository repo;
    private final EventBus bus;
    
    UsuarioId ejecutar(RegistrarUsuarioCommand cmd) {
        Usuario u = Usuario.crear(cmd.nombre, cmd.email, cmd.password);
        repo.guardar(u);
        bus.publicar(new UsuarioRegistrado(u.id(), u.email())); // evento, no llamada directa
        return u.id();
    }
}

class ActualizarPerfilUsuario {
    private final UsuarioRepository repo;
    void ejecutar(ActualizarPerfilCommand cmd) { ... }
}

class DarDeBajaUsuario {
    private final UsuarioRepository repo;
    private final EventBus bus;
    void ejecutar(DarDeBajaCommand cmd) {
        repo.eliminar(cmd.usuarioId());
        bus.publicar(new UsuarioDadoDeBaja(cmd.usuarioId())); // facturación reacciona al evento
    }
}

// 3. Consumidor de eventos (desacoplado temporalmente)
class FacturacionEventHandler {
    @EventListener
    void on(UsuarioDadoDeBaja e) { cancelarSuscripciones(e.usuarioId()); }
}
```

**Resultado**:
- Cada caso de uso tiene **cohesión funcional** (una tarea, una razón para cambiar)
- **Acoplamiento por datos** en comandos/DTOs y **por mensaje** en eventos
- `Facturacion` no conoce `GestionUsuarios`; reacciona a evento → **desacoplamiento temporal**
- Testing: cada caso de uso se testea en aislamiento con `UsuarioRepository` mockeado

## Límites y confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Cohesión = número de métodos** | Una clase con 20 métodos *puede* tener cohesión funcional si todos sirven un mismo propósito. Una clase con 3 métodos *puede* tener cohesión coincidental. |
| **Acoplamiento = importaciones/dependencias** | El acoplamiento es *semántico* (fuerza de la dependencia), no sintáctico. `import java.util.List` no acopla; `import com.legacy.MonolitoInterno` sí. |
| **Bajo acoplamiento = sin dependencias** | Imposible y no deseable. El objetivo es **dependencias explícitas, estables y mínimas** (interfaces, contratos, eventos). |
| **Alta cohesión = clase pequeña** | Una clase grande *puede* ser cohesiva (ej: `String` en JDK). Una clase pequeña *puede* ser incohesiva (ej: `Util` con 3 métodos sin relación). |
| **Microservicios = bajo acoplamiento automático** | Si los servicios comparten BD, se llaman síncronamente en cascada, o tienen contratos frágiles → **alto acoplamiento distribuido** (peor que monolito). |
| **Cohesión y acoplamiento son opuestos** | No son inversos matemáticos. Puedes tener alta cohesión *y* alto acoplamiento (muchos módulos cohesivos pero muy interconectados). El diseño busca optimizar *ambos*. |

## Visualización

```mermaid
flowchart LR
    subgraph Cohesión[Escala de Cohesión]
        direction TB
        CF[Funcional ✅] --> CS[Secuencial]
        CS --> CC[Comunicacional]
        CP[Procedural] --> CT[Temporal]
        CT --> CL[Lógica ⚠️]
        CL --> CCO[Coincidental ❌]
    end

    subgraph Acoplamiento[Escala de Acoplamiento]
        direction TB
        AD[Por datos ✅] --> AM[Por mensaje/evento ✅]
        AM --> AC[Por control ⚠️]
        AC --> AE[Por estampa ⚠️]
        AE --> ACO[Por contenido ❌]
        ACO --> AG[Global ❌]
    end

    style CF fill:#9f9,stroke:#333
    style CCO fill:#f99,stroke:#333
    style AD fill:#9f9,stroke:#333
    style AG fill:#f99,stroke:#333
```

**Interpretación**: La zona verde (cohesión funcional + acoplamiento por datos/mensaje) es el objetivo de diseño. La zona roja indica deuda estructural que encarece cambios y testing.

## Enlaces
- [[limites-modulos-dependencias|Límites, módulos y dependencias]]

- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Complejidad y gestión de la complejidad]]
- [[Legibilidad y mantenibilidad del código]]
- [[Principios SOLID]]
- [[Domain-Driven Design (DDD)]]
- [[Microservicios]]
- [[Patrones de arquitectura modular]]
- [[Métricas de calidad de código]]
- [[refactorizacion|Refactorización]]
- [[principios-de-diseno|Principios de diseño]]
- [[Inmutabilidad]]