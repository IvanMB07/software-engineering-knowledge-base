---
tipo: principle
ambitos: [calidad, diseno]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[Meszaros 2007 - xUnit Test Patterns]]"
---


# Diseño para la comprobabilidad

## Enunciado

Diseñar el software de modo que sus componentes, módulos y sistemas sean fáciles de probar de forma aislada, automatizada y barata. La comprobabilidad (*testability*) es una propiedad del diseño que permite verificar el comportamiento del software con pruebas unitarias, de integración y de extremo a extremo sin requerir configuraciones pesadas, dobles de prueba complejos ni acoplamiento directo a infraestructura externa (bases de datos, servicios remotos, sistemas de archivos, reloj del sistema).

Un diseño comprobable se caracteriza por bajo acoplamiento entre módulos, alta cohesión dentro de cada módulo, dependencias inyectadas hacia abstracciones, lógica de negocio separada de efectos secundarios, interfaces claras y puntos de extensión visibles.

## Razón

Un diseño poco comprobable obliga a pruebas lentas, frágiles y costosas de mantener. Eso desincentiva su ejecución frecuente, retrasa el feedback y deja defectos sin detectar hasta fases tardías o producción. Diseñar para la comprobabilidad:

- Reduce el coste de verificación por cambio, permitiendo pruebas unitarias rápidas en lugar de pruebas de extremo a extremo pesadas.
- Puede adelantar el feedback (*shift-left*): facilita detectar ciertos defectos durante el desarrollo, aunque no sustituye las comprobaciones del pipeline ni las pruebas en entornos representativos.
- Aporta evidencia para refactorizar con más confianza cuando la suite cubre comportamientos relevantes; no demuestra por sí sola la ausencia de regresiones.
- Mejora la calidad interna del sistema como efecto secundario: bajo acoplamiento, alta cohesión y responsabilidades bien definidas son a la vez buenos principios de diseño y requisitos de comprobabilidad.

## Aplicabilidad y límites

**Aplicabilidad:** desde el diseño de clases y funciones hasta la arquitectura de componentes y sistemas. Es especialmente valioso en sistemas con lógica de negocio compleja, múltiples integraciones y requerimientos de entrega continua.

**Límites:** no todo es comprobable a nivel unitario (interacciones con externos, concurrencia, tiempo real, interfaces de usuario). La comprobabilidad no sustituye a pruebas de integración, aceptación ni exploratorias. Aplicarla al extremo puede llevar a sobre-ingeniería (interfaces innecesarias, abstracciones prematuras, *mocks* excesivos).

## Enlaces

- [[Principios de diseño]]
- [[Legibilidad y mantenibilidad del código]]
- [[Dobles de prueba]]
- [[Niveles y tipos de pruebas]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Manejo de errores]]
- [[Cobertura y límites de las métricas]]
- [[Revisión de código]]
- [[Pruebas de rendimiento y seguridad]]
- [[Integración continua y calidad automatizada]]
- [[MOC - Calidad y Testing]]
- [[MOC - Diseño y Construcción]]
- [[Arquitecturas en capas, hexagonal y limpia]] — la arquitectura decide dónde se sitúan las fronteras que permiten probar aisladamente.
