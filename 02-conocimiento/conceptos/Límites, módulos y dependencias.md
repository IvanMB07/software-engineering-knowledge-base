---
tipo: concept
ambitos: [arquitectura, diseno, programacion]
estado: draft
fuentes:
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Microsoft Learn - Microservices architecture]]"
aliases:
  - "Parnas, D. L. (1972) - On the Criteria To Be Used in Decomposing Systems into Modules"
---


# Límites, módulos y dependencias

Un **límite arquitectónico** define qué responsabilidades pertenecen a una parte del sistema y qué interacciones están permitidas con el resto. Un **módulo** agrupa elementos que colaboran para ofrecer una responsabilidad coherente. Las **dependencias** expresan qué elementos necesitan a otros para compilar, ejecutarse o completar una operación.

La calidad de estos límites influye en la capacidad de comprender, cambiar, probar y desplegar el sistema. Un límite útil mantiene juntas las cosas que cambian por la misma razón y reduce las dependencias que obligan a coordinar cambios no relacionados.

## Módulos y componentes

El término módulo suele referirse a una unidad de organización y encapsulación del código: paquete, biblioteca, ensamblado o conjunto de clases. Un componente suele enfatizar una unidad con interfaces y comportamiento identificables, que puede componerse con otras unidades. En la práctica los términos se solapan y su significado depende del lenguaje y del modelo arquitectónico utilizado.

Un módulo no necesita ser un proceso independiente. Un servicio desplegado por separado puede contener muchos módulos; un monolito puede estar dividido en módulos con límites explícitos. Separar módulos y separar procesos son decisiones distintas.

## Cómo reconocer un buen límite

- **Cohesión funcional**: sus elementos colaboran para una responsabilidad relacionada.
- **Acoplamiento controlado**: los cambios internos no obligan a modificar consumidores innecesariamente.
- **Interfaz explícita**: expone operaciones y datos necesarios, no sus detalles internos.
- **Propiedad clara**: se entiende quién mantiene el módulo y sus invariantes.
- **Prueba localizada**: se puede comprobar su comportamiento sin levantar todo el sistema cuando el diseño lo permite.
- **Evolución coherente**: las partes que cambian juntas se mantienen cerca.

Estas propiedades conectan con [[Cohesión y acoplamiento]] y [[Abstracción, modularidad y separación de responsabilidades]]. No se persigue minimizar cualquier dependencia: las dependencias expresan colaboración real. Se busca que sean explícitas, estables y compatibles con la dirección de las responsabilidades.

## Tipos de dependencia

| Tipo | Qué representa | Riesgo habitual |
|---|---|---|
| Código | Un módulo importa tipos o funciones de otro | Acoplamiento de compilación y cambios en cascada |
| Datos | Varios módulos comparten tablas o estructuras internas | Cambios de esquema coordinados y propiedad ambigua |
| Ejecución | Un componente necesita que otro esté disponible | Fallos en cascada y latencia |
| Contrato | Un consumidor depende de una API o formato | Rupturas por cambios incompatibles |
| Despliegue | Dos componentes deben publicarse juntos | Pérdida de autonomía de entrega |
| Organización | Un cambio requiere coordinar varios equipos | Colas de trabajo y responsabilidad difusa |

Una dependencia puede existir en un plano y no en otro. Dos módulos dentro del mismo proceso pueden estar desacoplados en despliegue, pero compartir tipos internos; dos servicios independientes pueden estar acoplados por un esquema de base de datos compartido.

## Dirección de dependencias

La dirección importa tanto como la cantidad. Las reglas arquitectónicas pueden exigir que módulos de alto nivel dependan de abstracciones estables y no de detalles de infraestructura. La inversión de dependencias permite que el flujo de ejecución cruce una frontera sin invertir necesariamente la dirección de las dependencias de código.

```mermaid
flowchart TD
    APP[Aplicacion y casos de uso] --> PORT[Puerto o contrato estable]
    ADAPTER[Adaptador de infraestructura] --> PORT
    ADAPTER --> DB[Base de datos o servicio externo]
```

En el esquema, el adaptador implementa el contrato que necesita la aplicación; el núcleo no importa clases concretas de persistencia. El flujo de ejecución puede entrar desde un adaptador, mientras las dependencias de código se mantienen orientadas hacia la abstracción.

## Ejemplo: módulos de una tienda

Un monolito de comercio electrónico podría contener módulos de catálogo, pedidos, pagos y envíos. El módulo de pedidos mantiene sus reglas de estado y expone operaciones como crear o cancelar un pedido. No debería permitir que el módulo de catálogo modifique directamente sus tablas internas.

Una llamada entre módulos puede utilizar una interfaz pública y un contrato explícito. Si la operación necesita una transacción que abarque varios módulos, hay que decidir dónde reside la invariancia y qué mecanismo la mantiene. Crear módulos no resuelve automáticamente las transacciones distribuidas ni los conflictos de propiedad.

## Límites de módulo y límites de servicio

Un límite de módulo organiza responsabilidades dentro de una unidad de ejecución. Un límite de servicio introduce además una frontera de proceso, red, despliegue y operación. Convertir cada módulo en un microservicio puede añadir latencia, fallos parciales, contratos versionados, observabilidad distribuida y coordinación de datos.

Por eso es frecuente empezar con un [[monolitos-y-sistemas-distribuidos|monolito modular]] y revisar la separación cuando existe una necesidad demostrable de despliegue independiente, escalado diferenciado, aislamiento u ownership organizativo. Los bounded contexts de Domain-Driven Design pueden ayudar a razonar sobre límites de dominio, pero no determinan automáticamente que cada contexto deba convertirse en un servicio.

## Señales de límites problemáticos

- Cambiar una regla de negocio exige editar muchos módulos sin una razón funcional.
- Existen ciclos de dependencias que impiden construir o probar partes de forma aislada.
- Varios módulos escriben directamente en los datos privados de otro.
- Las interfaces públicas exponen modelos internos que cambian con frecuencia.
- Los módulos tienen nombres distintos, pero dependen de la misma implementación compartida.
- Un servicio requiere llamadas muy frecuentes a otros para completar una operación sencilla.

Estas señales requieren investigar causas y escenarios; no constituyen una prueba automática de que haya que dividir el sistema.

## Enlaces

- [[MOC - Arquitectura]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[principios-de-diseno|Principios de diseño]]
- [[api-y-contratos|API y contratos]]
- [[arquitecturas-en-capas-hexagonal-y-limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[Microservicios]]
- [[patrones-de-diseno|Patrones de diseño]]
