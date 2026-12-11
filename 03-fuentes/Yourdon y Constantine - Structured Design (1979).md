---
tipo: source
ambitos:
  - fundamentos
  - arquitectura
  - diseno
estado: draft
---

# Yourdon y Constantine - Structured Design (1979)

**Referencia completa**: Yourdon, E. & Constantine, L. L. (1979). *Structured Design: Fundamentals of a Discipline of Computer Program and Systems Design*. Prentice-Hall. (Reimpreso 1986 como *Structured Design*).

**Autores**: Edward Yourdon (1944–2016) y Larry L. Constantine (1943–).

**Año**: 1979 (1ª ed.), 1986 (2ª ed. revisada).

**Alcance**: Obra fundacional que formalizó los conceptos de **cohesión** y **acoplamiento** como criterios cuantitativos y cualitativos para la descomposición modular de sistemas de software. Estableció el vocabulario y las escalas que siguen usándose hoy (funcional, secuencial, comunicacional, procedural, temporal, lógica, coincidental; datos, estampa, control, contenido, común).

## Contenido principal

### 1. Cohesión (Module Strength)

Definen **cohesión** como "la medida de la fuerza de la asociación de los elementos dentro de un módulo". Identifican 7 niveles (de mayor a menor fortaleza):

1. **Cohesión funcional** — El módulo realiza una sola tarea bien definida; todos los elementos son esenciales para esa tarea.
2. **Cohesión secuencial** — La salida de un elemento es la entrada del siguiente (pipeline).
3. **Cohesión comunicacional** — Los elementos operan sobre los mismos datos de entrada/salida.
4. **Cohesión procedural** — Los elementos forman una secuencia de control, pero no comparten datos necesariamente.
5. **Cohesión temporal** — Los elementos se ejecutan en el mismo momento (inicialización, terminación).
6. **Cohesión lógica** — Los elementos realizan operaciones similares (ej: todas las E/S, todos los cálculos) pero sobre datos distintos.
7. **Cohesión coincidental** — No hay relación significativa; agrupación arbitraria.

### 2. Acoplamiento (Module Coupling)

Definen **acoplamiento** como "la medida de la fuerza de la asociación entre módulos". Identifican 6 niveles (de menor a mayor fortaleza):

1. **Acoplamiento por datos** — Parámetros simples, homogéneos, solo datos (no control).
2. **Acoplamiento por estampa (stamp)** — Se pasa una estructura de datos compleja, pero el módulo llamado usa solo parte de ella.
3. **Acoplamiento por control** — Se pasan banderas/flags que controlan la lógica interna del módulo llamado.
4. **Acoplamiento externo (external)** — Dependencia de formato de datos, protocolo o dispositivo externo compartido.
5. **Acoplamiento común (common)** — Módulos comparten un área de datos global (common block, variables globales).
6. **Acoplamiento por contenido (content)** — Un módulo referencia directamente el interior de otro (código, datos, etiquetas).

> **Nota**: En la 2ª edición (1986) refinan "acoplamiento externo" y separan "acoplamiento común" de "acoplamiento por contenido" con mayor precisión.

### 3. Principios de diseño resultantes

- **Maximizar cohesión** → buscar cohesión funcional siempre que sea posible.
- **Minimizar acoplamiento** → buscar acoplamiento por datos; evitar acoplamiento por control, estampa, común y contenido.
- **Regla de la "caja negra"**: Un módulo debe ser comprensible y usable sin conocer su implementación interna.
- **Ocultamiento de información (Information Hiding)**: Basado en Parnas (1972), cada módulo debe ocultar decisiones de diseño que puedan cambiar.

### 4. Métricas y heurísticas

- **Fan-in / Fan-out**: Número de módulos que llaman a un módulo (fan-in) y número de módulos que un módulo llama (fan-out). Buscar fan-in alto (utilidades reutilizables) y fan-out bajo (pocos dependientes).
- **Span of control**: Número de módulos subordinados directos; recomiendan 5–9 (regla de Miller).
- **Depth of nesting**: Niveles de jerarquía; recomiendan ≤ 3–4 niveles.

## Principios clave

| Principio | Formulación |
|-----------|-------------|
| **Cohesión alta, acoplamiento bajo** | Objetivo principal de la descomposición modular. |
| **Caja negra** | La interfaz define *qué*; la implementación es *cómo* (oculto). |
| **Información oculta** | Cada módulo encapsula una decisión de diseño que puede cambiar independientemente. |
| **Jerarquía de control** | La estructura del programa debe reflejar una jerarquía de control clara (main → subrutinas), no una red de llamadas arbitraria. |

## Relación con estándares y obras posteriores

- **ISO/IEC 25010 (Calidad del producto)**: Cohesión y acoplamiento son base de la sub-característica *Modularidad* (dentro de *Mantenibilidad*).
- **SWEBOK (KA "Software Design")**: Referencia explícita a Yourdon & Constantine para cohesión/acoplamiento.
- **IEEE 610.12 / ISO/IEC 24765**: Definiciones de *cohesion* y *coupling* derivadas de esta obra.
- **Clean Code (Martin, 2008)**: SRP = cohesión funcional; DIP = acoplamiento por abstracción (datos/interfaz).
- **Domain-Driven Design (Evans, 2003)**: *Bounded Context* y *Aggregate* aplican estos principios a nivel de dominio.
- **Microservicios**: Acoplamiento por mensaje/evento = evolución del "acoplamiento por datos" a sistemas distribuidos.

## Uso en la práctica

- **Revisiones de diseño**: Checklist de cohesión/acoplamiento por módulo/servicio.
- **Refactoring**: Detectar cohesión lógica/coincidental → extraer clases/módulos; detectar acoplamiento por control/contenido → introducir interfaces, eventos, DTOs.
- **Métricas automáticas**: LCOM, CBO, RFC, Ca/Ce, inestabilidad (I) — todas derivadas conceptualmente de Yourdon & Constantine.
- **Arquitectura de microservicios**: *Consumer-Driven Contracts*, *Event-driven*, *Anti-corruption Layer* son patrones para lograr bajo acoplamiento en distribución.

## Críticas y evoluciones

| Crítica | Evolución / Respuesta |
|---------|------------------------|
| Diseñado para **programación estructurada** (procedural), no OO | Conceptos mapean directo: clase ↔ módulo, interfaz ↔ signatura, herencia/composición ↔ jerarquía |
| No contempla **sistemas distribuidos** | Acoplamiento por mensaje/evento + contratos versionados extienden "acoplamiento por datos" |
| Métricas originales **cualitativas** | Métricas cuantitativas modernas (LCOM, CBO, Ca/Ce) operacionalizan los conceptos |
| **Granularidad** fija (módulo) | Aplicable a múltiples niveles: función, clase, paquete, servicio, sistema |

## Enlaces

- [[Cohesión y acoplamiento]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Principios SOLID]]
- [[Domain-Driven Design (DDD)]]
- [[Microservicios]]