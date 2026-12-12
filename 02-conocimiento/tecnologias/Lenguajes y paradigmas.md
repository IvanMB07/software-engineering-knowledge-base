---
tipo: technology
ambitos:
  - tecnologias
  - lenguajes
estado: draft
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[Parnas, D. L. (1972) - On the Criteria To Be Used in Decomposing Systems into Modules]]
  - [[Documentación oficial de lenguajes: TypeScript, Java, Python, Go]]
  - [[Martin, R. C. - Clean Architecture / Agile Software Development]]
aliases:
  - "Documentación oficial de lenguajes: TypeScript, Java, Python, Go"
---


# Lenguajes y paradigmas

## Qué es

Un **lenguaje de programación** es un lenguaje formal compuesto por reglas sintácticas y semánticas que permite a un ser humano expresar instrucciones que una máquina pueda ejecutar. Actúa como intermediario entre el pensamiento del programador y la arquitectura del computador (procesador, memoria, instrucciones de bajo nivel).

Un **paradigma de programación** es un estilo o modelo fundamental de construcción de software: un conjunto de principios, técnicas y patrones que definen cómo se estructura el código, cómo se modelan los datos y el comportamiento, y cómo se componen las soluciones.

**Por qué es importante:**

- Determina cómo se modela el problema y cómo se organiza el código (legibilidad, mantenibilidad, reutilización).
- Influye en las herramientas disponibles (compiladores, intérpretes, IDEs, linters, gestores de paquetes).
- Afecta al rendimiento, la concurrencia, la depuración y la facilidad de prueba del software.
- Es una decisión de ingeniería con efectos duraderos: cambiar de lenguaje o paradigma en medio de un proyecto es costoso.

El SWEBOK Guide v4.0 sitúa los lenguajes y la construcción de software dentro del conocimiento básico de ingeniería del software, conectando la elección de lenguaje con el diseño, la construcción y la verificación del software.

## Usos

### Por paradigma

| Paradigma | Principio clave | Mejores prácticas | Ejemplos de lenguajes |
|-----------|-----------------|-------------------|----------------------|
| **Imperativo / procedural** | Describir el programa como una secuencia de instrucciones que modifican el estado. | Usar funciones para modularizar, evitar variables globales, limitar efectos secundarios, elegir nombres expresivos. | C, Pascal, BASIC, Go (en parte) |
| **Orientado a objetos (OOP)** | Modelar el dominio como objetos con estado y comportamiento; encapsular datos. | Favorecer composición sobre herencia, aplicar SOLID, programar a interfaces no a implementaciones, encapsular estado. | Java, C#, C++, Python, Ruby |
| **Funcional** | Calcular como evaluación de funciones matemáticas; inmutabilidad y funciones de primera clase. | Preferir inmutabilidad, funciones puras, recursión/iteración de orden superior, evitar efectos secundarios. | Haskell, Scala, Clojure, Elixir, F# |
| **Declarativo** | Especificar qué resultado se desea, no cómo calcularlo paso a paso. | Separar lógica de control de la consulta, usar expresiones sobre sentencias, dejar la optimización al motor. | SQL, HTML, Prolog |
| **Orientado a aspectos** | Separar preocupaciones transversales (logging, seguridad, transacciones) de la lógica de negocio. | Aislar aspectos en módulos propios, usar tejido (weaving) explícito y documentado. | AspectJ |
| **Lógico** | Programar como deducción sobre hechos y reglas. | Definir hechos y reglas claros, dejar la resolución al motor de inferencia. | Prolog |

### Tecnologías, frameworks o herramientas específicas relevantes

- **Lenguajes imperativos/procedurales:** C (sistemas, embebido), Go (servidores, cloud-native).
- **Lenguajes orientados a objetos:** Java (empresa, Android), C# (.NET), C++ (sistemas de alto rendimiento), Python (generalista, datos, IA).
- **Lenguajes funcionales:** Haskell (pureza académica), Scala (JVM, datos, concurrency), Elixir (Erlang VM, sistemas distribuidos), F# (.NET).
- **Lenguajes de scripting/dinámicos:** JavaScript/TypeScript (web), Python, Ruby, PHP.
- **Lenguajes de consulta declarativos:** SQL (relacionales).
- **Tipado estático vs dinámico:** TypeScript sobre JavaScript, Kotlin sobre Java, Python con type hints.

**Herramientas del ecosistema de lenguaje:** compiladores (gcc, clang, javac, dotnet), intérpretes (CPython, Node.js), gestores de paquetes (npm, pip, Maven, NuGet, Cargo), linters y formateadores (ESLint, Prettier, black, gofmt), IDEs (IntelliJ, VS Code, Eclipse).

## Versiones relevantes

No hay cifras de adopción ni versiones obligatorias; cada lenguaje evoluciona de forma independiente (por ejemplo, TypeScript Handbook, Java Language Specification, Python documentation, Go specification). Las versiones deben verificarse contra la documentación oficial de cada lenguaje antes de adoptarlas en un proyecto.

## Integración

La elección de lenguaje y paradigma se integra con el diseño, la construcción y la verificación del software. Los lenguajes modernos son multiparadigma (Python, JavaScript, C#, Scala): permiten combinar paradigmas según el módulo, sin excluir unos a otros por dogma. El tipado (estático o dinámico) se elige según el dominio y el equipo. Véase también [[Diseño orientado a objetos y otros paradigmas]] y [[Estado y concurrencia]].

## Alternativas

Un paradigma no excluye a los demás: la decisión no es entre un único paradigma, sino entre combinar imperativo, orientado a objetos, funcional, declarativo, orientado a aspectos y lógico según el contexto del módulo o del dominio. La alternativa al elegir un lenguaje específico es evaluar lenguajes multiparadigma que permitan cambiar de enfoque sin cambiar de herramienta.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Diseño orientado a objetos y otros paradigmas]]
- [[Estado y concurrencia]]
- [[Cohesión y acoplamiento]]
