---
tipo: architecture
ambitos:
  - arquitectura
  - diseno
  - testing
fuentes:
  - "[[Microsoft Learn - Architecture styles]]"
  - "[[Cockburn - Hexagonal Architecture]]"
  - "[[Martin - The Clean Architecture]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
estado: draft
estilo:
  - capas
  - ports-and-adapters
  - clean-architecture
aliases:
  - "Cockburn, A. - Hexagonal Architecture"
---


# Arquitecturas en capas, hexagonal y limpia

Las arquitecturas en capas, hexagonal (*Ports and Adapters*) y limpia (*Clean Architecture*) organizan un sistema para separar responsabilidades y controlar las dependencias. Comparten la intención de evitar que detalles como la interfaz de usuario, la persistencia o los frameworks dominen las reglas de negocio, pero no son nombres intercambiables ni prescriben la misma estructura.

La elección debe responder a los atributos de calidad y a la complejidad del dominio. Añadir capas, interfaces o adaptadores sin una necesidad concreta puede aumentar el coste de comprensión y mantenimiento.

## Arquitectura en capas

Divide el sistema en niveles con responsabilidades diferenciadas. Una organización frecuente separa presentación, aplicación o negocio y acceso a datos. La forma exacta depende del sistema: algunas arquitecturas distinguen dominio y aplicación; otras utilizan capas horizontales de infraestructura o integración.

```mermaid
flowchart TD
    UI[Presentacion] --> BUSINESS[Logica de negocio]
    BUSINESS --> DATA[Acceso a datos]
    DATA --> DB[(Base de datos)]
```

El diagrama representa una posible organización, no una regla universal. En una arquitectura estricta, cada capa solo utiliza las capas permitidas; en una arquitectura relajada pueden existir accesos directos. Si las capas se convierten en simples carpetas y todas pueden acceder a todas, la separación pierde fuerza.

**Ventajas**
- Facilita asignar responsabilidades y localizar cambios.
- Es fácil de explicar y suele encajar con aplicaciones empresariales convencionales.
- Permite introducir reglas de dependencia y pruebas por nivel.

**Límites**
- Las capas pueden convertirse en intermediarios sin responsabilidad real.
- Una estructura horizontal puede repartir una única funcionalidad por muchas capas.
- Si se permite saltar capas sin criterio, el modelo deja de describir las dependencias reales.

## Arquitectura hexagonal: Ports and Adapters

Alistair Cockburn propone situar la aplicación en el centro y tratar las tecnologías externas como elementos conectados mediante puertos y adaptadores. Un **puerto** expresa una interacción con propósito que necesita o proporciona la aplicación. Un **adaptador** traduce esa interacción a un mecanismo concreto, como HTTP, una interfaz gráfica, una base de datos o una prueba automatizada.

```mermaid
flowchart LR
    CLIENT[Cliente web] --> HTTP[Adaptador HTTP]
    HTTP --> IN[Puerto de entrada]
    IN --> CORE[Aplicacion]
    CORE --> OUT[Puerto de salida]
    OUT --> DBADAPTER[Adaptador de persistencia]
    DBADAPTER --> DB[(Base de datos)]
    TEST[Prueba automatizada] --> IN
```

La aplicación no necesita conocer la tecnología concreta del adaptador. El contrato del puerto se define desde la necesidad de la aplicación y los adaptadores traducen los detalles externos. El hexágono es una metáfora visual para representar múltiples lados de interacción; no exige seis puertos.

**Ventajas**
- Aísla las reglas de aplicación de tecnologías externas.
- Facilita sustituir adaptadores y probar el núcleo con dobles de prueba.
- Hace explícitos los contratos de entrada y salida.

**Límites**
- Introducir puertos para cada llamada trivial puede crear abstracciones innecesarias.
- Los adaptadores requieren mapeo y mantenimiento.
- El patrón no resuelve por sí solo el modelado del dominio, la distribución ni la consistencia de datos.

## Clean Architecture

Robert C. Martin presenta una organización concéntrica alrededor de políticas y reglas de negocio. Su regla central, la *Dependency Rule*, establece que las dependencias del código apuntan hacia dentro, hacia políticas de mayor nivel. Las capas exteriores contienen mecanismos y detalles; las interiores no deben depender de nombres o formatos definidos por las exteriores.

Una representación habitual distingue entidades, casos de uso, adaptadores de interfaz y frameworks/controladores. Los límites se cruzan mediante interfaces y técnicas como inversión de dependencias. Las cuatro zonas del dibujo son esquemáticas: pueden existir más o menos divisiones según el contexto.

**Ventajas**
- Protege reglas de negocio frente a cambios de frameworks y mecanismos externos.
- Da una dirección explícita a las dependencias.
- Puede facilitar pruebas de casos de uso sin infraestructura real.

**Límites**
- Puede generar numerosas interfaces, DTO y transformaciones.
- La separación puede resultar excesiva para CRUD sencillos o dominios con pocas reglas.
- La regla de dependencias requiere disciplina; nombrar carpetas como «domain» o «infrastructure» no la garantiza.

## Comparación

| Dimensión | Capas | Hexagonal | Clean Architecture |
|---|---|---|---|
| Idea principal | Separar responsabilidades por niveles | Aislar aplicación mediante puertos y adaptadores | Orientar dependencias hacia políticas interiores |
| Frontera destacada | Entre capas | Entre aplicación y mundo externo | Entre políticas y mecanismos |
| Contratos | Interfaces entre capas según diseño | Puertos explícitos | Interfaces en los límites |
| Infraestructura | Puede ser una capa inferior | Adaptadores externos | Zona exterior |
| Riesgo típico | Saltos o capas vacías | Exceso de puertos y adaptadores | Sobreabstracción y mapeos innecesarios |

Las tres ideas pueden combinarse. Una aplicación puede organizar módulos en capas y utilizar puertos/adaptadores para proteger sus casos de uso. Clean Architecture comparte principios con hexagonal y onion, pero sus diagramas y terminología no deben confundirse con una implementación literal única.

## Ejemplo de elección

Una aplicación de gestión con reglas de negocio sencillas, un único equipo y una base de datos estable puede funcionar con capas claras y dependencias controladas. Si las reglas de negocio necesitan ejecutarse desde una API, una tarea batch y pruebas sin levantar la base de datos, Ports and Adapters puede aportar aislamiento. Si el dominio contiene políticas complejas que deben permanecer independientes de frameworks, una estructura cercana a Clean Architecture puede resultar útil.

La decisión debe apoyarse en escenarios de calidad, coste de cambio y complejidad real, no en la popularidad del estilo.

## Enlaces

- [[MOC - Arquitectura]]
- [[Límites, módulos y dependencias]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[API y contratos]]
- [[Principios de diseño]]
- [[Patrones de diseño]]
- [[Manejo de errores]]
- [[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]
- [[Dobles de prueba]] — en la arquitectura hexagonal los puertos permiten sustituir adaptadores reales por dobles en las pruebas.
- [[Diseño para la comprobabilidad]] — separar capas y puertos es una forma concreta de hacer el sistema comprobable.
- [[Pruebas unitarias, integración y extremo a extremo]] — el dominio se prueba sin infraestructura y las pruebas de integración se reservan a los adaptadores.
