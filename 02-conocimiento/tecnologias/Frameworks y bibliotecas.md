---
tipo: technology
ambitos: [tecnologias, herramientas]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Design Patterns- Elements of Reusable Object-Oriented Software]]"
  - "[[Inversion of Control Containers and the Dependency Injection pattern]]"
  - "[[React Documentation]]"
  - "[[Angular Documentation]]"
  - "[[Spring Boot Documentation]]"
  - "[[Django Documentation]]"
  - "[[Express Documentation]]"
  - "[[FastAPI Documentation]]"
  - "[[OWASP Dependency-Check]]"
---


# Frameworks y bibliotecas

## Qué es

Una **biblioteca** (o librería) es un conjunto de código reutilizable —funciones, clases, tipos— que el desarrollador invoca explícitamente desde su propio código. El flujo de control permanece en la aplicación: la aplicación llama a la biblioteca cuando lo necesita.

Un **framework** es una estructura de software semiterminada que define una arquitectura y un flujo de control. El desarrollador rellena los puntos de extensión (ganchos, anotaciones, clases base) y el framework invoca al código de la aplicación. Esto se conoce como **inversión de control (IoC)**: el framework llama al programador, no al revés.

**Diferencia clave (simplificada):** la aplicación invoca una biblioteca; un framework suele controlar parte del flujo e invocar puntos de extensión de la aplicación. Hay casos híbridos.

**Por qué es importante:**

- Evita reinventar componentes comunes (ruting, persistencia, autenticación, serialización, UI).
- Aporta estructura consensuada y patrones probados, reduciendo decisiones arquitectónicas triviales.
- Acelera el desarrollo y estabiliza el mantenimiento cuando el equipo conoce el framework.
- Introduce dependencia: actualizaciones, vulnerabilidades y curvas de aprendizaje afectan al proyecto.

El SWEBOK Guide v4.0 incluye la construcción de software y el uso de componentes reutilizables como parte del conocimiento de ingeniería del software; los frameworks se sitúan en la intersección entre arquitectura y construcción.

## Usos

### Principios de diseño de frameworks y bibliotecas

| Principio | Qué significa | Implicación práctica |
|-----------|---------------|----------------------|
| **Inversión de control (IoC)** | El framework controla el flujo y llama al código del usuario. | Anotaciones, callbacks, clases base, configuración declarativa. |
| **Extensibilidad sin modificación** | Se extiende el framework añadiendo código, no modificando su núcleo. | Puntos de extensión, plugins, middlewares, herencia controlada. |
| **Acoplo controlado** | La aplicación depende del framework, pero el dominio no debe filtrarse en él. | Capas separadas, adaptadores, puertos (hexagonal). |
| **Configuración sobre código** | El comportamiento se declara, no se programa imperativamente. | Archivos YAML/JSON, anotaciones, variables de entorno. |
| **Convención sobre configuración** | Defaults razonables reducen la configuración obligatoria. | Estructuras de directorios predecibles, nombres estándar. |
| **Fail-fast** | Errores de configuración se detectan temprano, al iniciar. | Validación de arranque, mensajes claros. |

### Mejores prácticas de uso

1. **No abusar del framework:** usar solo lo necesario; no forzar todo el dominio dentro de sus abstracciones.
2. **Mantener el dominio independiente:** aislar la lógica de negocio del framework mediante capas o adaptadores (evita vendor lock-in).
3. **Versionado reproducible:** mantener lockfiles y rangos de dependencias coherentes con la política del proyecto; fijar versiones exactas cuando sea necesario para reproducibilidad o control de cambios.
4. **Revisar dependencias transitivas:** auditar vulnerabilidades (npm audit, OWASP Dependency-Check, Snyk).
5. **Leer la documentación oficial antes de copiar snippets:** los ejemplos de blogs pueden estar desactualizados o ser inseguros.
6. **Evaluar el coste de salida:** cuán difícil sería reemplazar el framework si deja de mantenerse.

### Tecnologías, frameworks o bibliotecas específicas relevantes

#### Desarrollo web frontend

- **React** (biblioteca de UI, Meta): componentes, JSX, estado y efectos. Ecosistema muy amplio.
- **Angular** (framework, Google): TypeScript, inyección de dependencias, routing, CLI. Todo incluido.
- **Vue.js** (framework progresivo): componentes y reactividad con adopción gradual.
- **Svelte** (framework de UI basado en compilación): transforma componentes durante el build y reduce parte del trabajo en runtime.

#### Desarrollo backend

- **Spring Boot** (framework Java): IoC, autoconfiguración e integración con seguridad, acceso a datos y servicios cloud; ampliamente utilizado en aplicaciones Java empresariales.
- **Express** (framework web para Node.js): routing y middleware con una arquitectura minimalista.
- **ASP.NET Core** (framework Microsoft .NET): C#, rendimiento, DI, ORM Entity Framework.
- **Django** (framework Python): "baterías incluidas", ORM, admin, autenticación.
- **FastAPI** (framework web para Python): APIs con soporte asíncrono, validación con Pydantic y generación de documentación OpenAPI.

#### Acceso a datos / ORM

- **Hibernate** (Java), **Entity Framework** (.NET), **SQLAlchemy** (Python), **Prisma** (TypeScript): mapeo objeto-relacional.

#### Pruebas

- **JUnit** (Java), **pytest** (Python), **Jest** (JavaScript), **NUnit** (.NET).

#### Utilidades transversales

- **Lodash** (JavaScript utilidades), **Apache Commons** (Java), **SLF4J/Logback** (logging Java), **Serilog** (.NET).

## Versiones relevantes

Las versiones de frameworks cambian rápido. Se deben usar versiones representativas y verificar la versión actual en la documentación oficial antes de afirmar que una versión es "la actual". Para builds reproducibles, versionar lockfiles y definir una política explícita de actualización y fijación de dependencias.

## Integración

Los frameworks se integran en la arquitectura de la aplicación mediante capas y adaptadores, manteniendo el dominio independiente del framework (arquitectura hexagonal/limpia). El acoplo controlado evita que la lógica de negocio filtre en el framework, facilitando su reemplazo futuro. Véase también [[Arquitecturas en capas, hexagonal y limpia]].

## Alternativas

La alternativa principal es no usar framework y desarrollar con bibliotecas simples o código propio, asumiendo mayor esfuerzo de construcción y mantenimiento de componentes comunes. Otra alternativa es cambiar de framework (por ejemplo, de una biblioteca minimalista como Express a un framework más opinado como NestJS, o viceversa) según el crecimiento y las necesidades del proyecto.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Cohesión y acoplamiento]]
- [[MOC - Herramientas y Tecnologías]]
- [[Seguridad de dependencias y cadena de suministro]] — las dependencias de terceros introducen riesgo de vulnerabilidades.
- [[Deuda técnica]] — las dependencias desactualizadas generan deuda técnica.
- [[Evolución y mantenimiento del software]] — actualizar dependencias es una tarea recurrente de mantenimiento.
