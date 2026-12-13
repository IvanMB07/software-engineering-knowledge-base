---
tipo: concept
ambitos:
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
---


# Software e Ingeniería del Software

El **software** es el conjunto de programas y elementos relacionados que permiten que un sistema realice funciones útiles y pueda construirse, ejecutarse, utilizarse y mantenerse. La **Ingeniería del Software** es la disciplina que aplica conocimientos, métodos y prácticas de forma sistemática para desarrollar, operar y evolucionar ese software.

La idea central es que construir software no consiste únicamente en escribir código. También implica comprender qué problema merece resolverse, decidir qué debe hacer el sistema, elegir una solución adecuada, comprobar su comportamiento y sostenerla cuando cambian las necesidades o el entorno.

## Qué entendemos por software

En el uso cotidiano, "software" suele referirse a una aplicación o programa. En un producto real, el término abarca más elementos:

- código fuente y bibliotecas;
- datos y estructuras que el programa utiliza;
- configuración necesaria para ejecutarlo en un entorno;
- interfaces con las que interactúan usuarios u otros sistemas;
- pruebas, scripts de construcción y automatización;
- documentación e instrucciones de instalación, operación y mantenimiento.

No todo producto incluye cada elemento como artefacto separado. Lo importante es reconocer que el código ejecutable no siempre basta para reproducir, desplegar, utilizar o cambiar el sistema con seguridad.

Por ejemplo, una aplicación web puede incluir el frontend, servicios backend, una base de datos, configuración por entorno, pruebas automatizadas y un proceso de despliegue. Si se conserva solo el código de la aplicación y se pierden la configuración o las instrucciones operativas, el producto puede dejar de ser reproducible o mantenible.

## Qué aporta la Ingeniería del Software

IEEE describe clásicamente la Ingeniería del Software como la aplicación de un enfoque sistemático, disciplinado y cuantificable al desarrollo, operación y mantenimiento del software. "Sistemático" no significa seguir una receta idéntica en todos los proyectos. Significa que el trabajo tiene un propósito y un método comprensible, con decisiones y resultados que se pueden examinar.

Una forma útil de ver el trabajo es como un ciclo conectado:

```mermaid
flowchart LR
    N[Necesidad o problema] --> R[Requisitos y restricciones]
    R --> D[Diseño y decisiones]
    D --> C[Construcción]
    C --> V[Verificación y validación]
    V --> E[Entrega y operación]
    E --> M[Mantenimiento y evolución]
    M --> N
```

El diagrama es una vista simplificada: las actividades pueden solaparse, repetirse y volver atrás. Por ejemplo, una prueba puede revelar que un requisito era ambiguo; la operación puede mostrar que una decisión de diseño ya no sirve; una nueva necesidad puede iniciar otra iteración.

La disciplina aporta prácticas para controlar riesgos y aprender durante el proceso:

- **Comprensión del problema:** evita invertir esfuerzo en construir correctamente la solución equivocada.
- **Diseño explícito:** ayuda a anticipar dependencias, cambios y atributos como seguridad, rendimiento y facilidad de mantenimiento.
- **Verificación y validación:** comprueba tanto que la implementación cumple sus especificaciones como que la solución sirve a la necesidad real.
- **Gestión de cambios:** permite incorporar cambios sin perder el control sobre el comportamiento existente.
- **Operación y mantenimiento:** trata el despliegue, la observabilidad, las correcciones y la evolución como parte del producto.

Estas actividades no siempre se realizan en fases separadas. Un equipo puede planificar, diseñar, programar y probar en ciclos cortos, manteniendo las mismas responsabilidades de ingeniería.

## Ejemplo: añadir pagos a una aplicación

Imagina una tienda que quiere permitir pagos con tarjeta. Una solución limitada a "añadir un botón y llamar a una API" deja muchas preguntas abiertas:

1. ¿Qué métodos de pago se aceptan y en qué países?
2. ¿Cómo se evita cobrar dos veces si el usuario reintenta?
3. ¿Qué datos sensibles puede almacenar el sistema?
4. ¿Qué ocurre si el proveedor procesa el pago, pero la aplicación pierde la respuesta?
5. ¿Cómo se comprueba que un pago, una devolución y una cancelación se representan correctamente?
6. ¿Cómo se detectan fallos después del despliegue y quién puede resolverlos?

La Ingeniería del Software convierte estas preguntas en requisitos, decisiones de diseño, controles de seguridad, pruebas y procedimientos operativos. El código sigue siendo esencial, pero se construye dentro de una solución que considera comportamiento, riesgos y mantenimiento.

## Ingeniería no significa burocracia

Aplicar ingeniería no obliga a crear documentos largos, procesos pesados ni diagramas para cada cambio. La cantidad de proceso debe guardar relación con el riesgo y la incertidumbre.

Para un script personal puede bastar con una solución pequeña y una comprobación manual. Para un sistema que gestiona pagos, salud o infraestructura crítica, hacen falta pruebas, controles, trazabilidad y recuperación más rigurosos. En ambos casos se busca entender el problema, tomar decisiones razonadas y comprobar el resultado; cambia la profundidad de la evidencia necesaria.

Tampoco existe una única metodología que resuelva todos los problemas. Las prácticas deben adaptarse al producto, al equipo, a las restricciones y a las consecuencias de un fallo.

## Confusiones frecuentes

- **Software = código:** el código es parte del producto; configuración, pruebas, datos, interfaces y elementos operativos también pueden ser necesarios.
- **Ingeniería = documentación abundante:** la documentación sirve si ayuda a comprender, coordinar, operar o cambiar el sistema. Su volumen no demuestra calidad.
- **Ingeniería = proceso rígido:** un proceso puede ser iterativo y ligero, siempre que gestione de forma razonada las necesidades, decisiones y riesgos.
- **Programar bien = resolver el problema:** una implementación correcta puede seguir siendo inútil si se entendió mal la necesidad o no se puede operar y mantener.
- **Terminar de programar = terminar el producto:** el software necesita desplegarse, observarse, corregirse y adaptarse durante su vida útil.

## Idea clave

La Ingeniería del Software conecta la necesidad de las personas con un producto que puede construirse, comprobarse, operarse y evolucionar. El código es una parte del trabajo; la ingeniería está en tomar decisiones informadas sobre el producto completo y reunir evidencia suficiente de que funciona para su propósito.

## Relaciones

- [[MOC - Fundamentos]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Complejidad y gestión de la complejidad]]
- [[Deuda técnica]]
- [[Evolución y mantenimiento del software]]
- [[Problema, necesidad y oportunidad]]
- [[Producto, alcance y valor]]
- [[Priorización y trazabilidad]]
- [[Historias de usuario y casos de uso]]
