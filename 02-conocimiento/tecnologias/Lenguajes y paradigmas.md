---
tipo: technology
ambitos: [tecnologias, lenguajes]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[TypeScript Documentation]]"
  - "[[Java Documentation]]"
  - "[[Python Documentation]]"
  - "[[Go Documentation]]"
---


# Lenguajes y paradigmas

## Qué es

Un **lenguaje de programación** es un lenguaje formal con reglas sintácticas y semánticas para expresar algoritmos, datos y operaciones. Un compilador, intérprete o entorno de ejecución traduce o evalúa esas expresiones para que el sistema pueda ejecutarlas.

Un **paradigma de programación** es un estilo o modelo fundamental de construcción de software: un conjunto de principios, técnicas y patrones que definen cómo se estructura el código, cómo se modelan los datos y el comportamiento, y cómo se componen las soluciones.

**Por qué es importante:**

- Determina cómo se modela el problema y cómo se organiza el código (legibilidad, mantenibilidad, reutilización).
- Influye en las herramientas disponibles (compiladores, intérpretes, IDEs, linters, gestores de paquetes).
- Sus características, el compilador o intérprete y el runtime influyen en el rendimiento, la concurrencia, la depuración y la facilidad de prueba.
- Es una decisión de ingeniería con efectos duraderos: cambiar de lenguaje o paradigma en medio de un proyecto es costoso.

El SWEBOK Guide v4.0 sitúa los lenguajes y la construcción de software dentro del conocimiento básico de ingeniería del software, conectando la elección de lenguaje con el diseño, la construcción y la verificación del software.

## Usos

### Por paradigma

| Paradigma | Principio clave | Mejores prácticas | Ejemplos de lenguajes |
|-----------|-----------------|-------------------|----------------------|
| **Imperativo / procedural** | Describir el programa como una secuencia de instrucciones que modifican el estado. | Usar funciones para modularizar, evitar variables globales, limitar efectos secundarios, elegir nombres expresivos. | C, Pascal, BASIC, Go (en parte) |
| **Orientado a objetos (OOP)** | Modelar el dominio como objetos con estado y comportamiento; encapsular datos. | Favorecer composición sobre herencia, aplicar SOLID, programar a interfaces no a implementaciones, encapsular estado. | Java, C#, C++, Python, Ruby |
| **Funcional** | Expresar cómputos mediante composición y evaluación de funciones; suele favorecer inmutabilidad y funciones puras, aunque no todos los lenguajes funcionales son puros. | Preferir inmutabilidad cuando aporte valor, funciones puras y composición; controlar efectos secundarios. | Haskell, Scala, Clojure, Elixir, F# |
| **Declarativo** | Especificar qué resultado se desea, no cómo calcularlo paso a paso. | Separar la intención de los detalles de ejecución y aprovechar el motor o sistema que interpreta la declaración. | SQL, Prolog |
| **Orientado a aspectos** | Separar preocupaciones transversales (logging, seguridad, transacciones) de la lógica de negocio. | Aislar aspectos en módulos propios, usar tejido (weaving) explícito y documentado. | AspectJ |
| **Lógico** | Programar como deducción sobre hechos y reglas. | Definir hechos y reglas claros, dejar la resolución al motor de inferencia. | Prolog |

### Tecnologías, frameworks o herramientas específicas relevantes

- **Lenguajes imperativos/procedurales:** C (sistemas, embebido), Go (servidores, cloud-native).
- **Lenguajes orientados a objetos:** Java (empresa, Android), C# (.NET), C++ (sistemas de alto rendimiento), Python (generalista, datos, IA).
- **Lenguajes funcionales:** Haskell (pureza académica), Scala (JVM, datos, concurrency), Elixir (Erlang VM, sistemas distribuidos), F# (.NET).
- **Lenguajes de scripting/dinámicos:** JavaScript/TypeScript (web), Python, Ruby, PHP.
- **Lenguajes de consulta declarativos:** SQL (relacionales). HTML es un lenguaje de marcado, no un lenguaje de programación general.
- **Tipado estático vs dinámico:** TypeScript añade tipado estático gradual a JavaScript; Kotlin y Java son lenguajes estáticamente tipados del ecosistema JVM; Python permite anotaciones de tipos y análisis estático opcional.

**Herramientas del ecosistema de lenguaje:** compiladores (gcc, clang, javac, dotnet), intérpretes (CPython, Node.js), gestores de paquetes (npm, pip, Maven, NuGet, Cargo), linters y formateadores (ESLint, Prettier, black, gofmt), IDEs (IntelliJ, VS Code, Eclipse).

## Versiones relevantes

No hay cifras de adopción ni versiones obligatorias; cada lenguaje evoluciona de forma independiente (por ejemplo, TypeScript Handbook, Java Language Specification, Python documentation, Go specification). Las versiones deben verificarse contra la documentación oficial de cada lenguaje antes de adoptarlas en un proyecto.

## Integración

La elección de lenguaje y paradigma se integra con el diseño, la construcción y la verificación del software. Los lenguajes modernos son multiparadigma (Python, JavaScript, C#, Scala): permiten combinar paradigmas según el módulo, sin excluir unos a otros por dogma. El tipado (estático o dinámico) se elige según el dominio y el equipo. Véase también [[Diseño orientado a objetos y otros paradigmas]] y [[Estado y concurrencia]].

## Alternativas

Los paradigmas se solapan y los lenguajes pueden ser multiparadigma: la decisión consiste en combinar enfoques imperativos, orientados a objetos, funcionales, declarativos, orientados a aspectos o lógicos según el contexto del módulo y del dominio. La alternativa al elegir un lenguaje específico es evaluar lenguajes multiparadigma que permitan cambiar de enfoque sin cambiar de herramienta.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Diseño orientado a objetos y otros paradigmas]]
- [[Estado y concurrencia]]
- [[Cohesión y acoplamiento]]
- [[Inmutabilidad]] — el paradigma funcional se apoya en datos inmutables.
- [[Legibilidad y mantenibilidad del código]] — la elección del lenguaje y del paradigma condiciona la mantenibilidad.
- [[Herramientas de desarrollo]] — compiladores, analizadores y entornos de cada lenguaje son herramientas de desarrollo.
