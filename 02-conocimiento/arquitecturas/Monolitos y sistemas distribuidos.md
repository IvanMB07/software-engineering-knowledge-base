---
tipo: architecture
ambitos:
  - arquitectura
  - distribuidos
  - evolucion
fuentes:
  - "[[Microsoft Learn - Architecture styles]]"
  - "[[Microsoft Learn - Microservices architecture]]"
  - "[[ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura]]"
estado: draft
estilo:
  - monolito
  - sistemas-distribuidos
aliases:
  - "Patrones de arquitectura modular"
---


# Monolitos y sistemas distribuidos

Un **monolito** es una aplicación que se construye o despliega como una unidad principal. Un **sistema distribuido** está formado por componentes que se ejecutan en procesos o nodos distintos y colaboran mediante una red u otros mecanismos de comunicación. La diferencia relevante no es el tamaño del código, sino las fronteras de ejecución, despliegue, datos y operación.

Un monolito puede estar bien modularizado y tener límites internos rigurosos. Un sistema distribuido puede estar muy acoplado si sus componentes dependen continuamente unos de otros. Distribuir un sistema no equivale automáticamente a modularizarlo.

## Monolito modular y monolito acoplado

Un monolito concentra la ejecución y el despliegue en una unidad, pero puede separar internamente módulos por capacidades o dominios. Un **monolito modular** hace explícitos esos límites mediante interfaces, ownership de datos y reglas de dependencia.

Un monolito fuertemente acoplado, por el contrario, permite que cualquier parte acceda a cualquier otra, comparte estructuras internas y propaga cambios por todo el código. El problema no es el despliegue único, sino la ausencia de límites útiles.

**Ventajas habituales del monolito**
- Despliegue y diagnóstico más sencillos.
- Llamadas internas sin latencia de red.
- Transacciones locales más fáciles de coordinar.
- Menor carga operativa inicial.

**Límites**
- Escalado normalmente más grueso: se despliega y escala la unidad completa.
- Los fallos o consumos excesivos pueden afectar a otras funciones del mismo proceso.
- Equipos grandes pueden coordinarse sobre una misma unidad de entrega.

## Sistemas distribuidos

Un sistema distribuido reparte responsabilidades entre procesos que se comunican mediante red, mensajería u otros protocolos. Puede mejorar el aislamiento, permitir escalado diferenciado y facilitar despliegues independientes, pero introduce problemas que no existen de la misma forma dentro de un único proceso.

- **Latencia y variabilidad de red**: una llamada remota tarda más y su duración no es constante.
- **Fallos parciales**: un componente puede fallar mientras otros siguen funcionando.
- **Pérdida o duplicación de mensajes**: el emisor puede desconocer si una operación llegó a ejecutarse.
- **Consistencia de datos**: los cambios repartidos entre almacenes no suelen compartir una única transacción local.
- **Observabilidad**: reconstruir una operación requiere correlacionar trazas y eventos entre procesos.
- **Despliegue y compatibilidad**: las versiones de servicios y contratos pueden convivir temporalmente.

La red debe considerarse parte del modelo de fallos. Un timeout no demuestra que la operación remota no se haya ejecutado; solo indica que el emisor no obtuvo una respuesta dentro del plazo configurado.

## Comparación de decisiones

| Dimensión | Monolito modular | Sistema distribuido |
|---|---|---|
| Despliegue | Una unidad principal | Varias unidades coordinadas |
| Comunicación interna | Llamadas en proceso | Protocolos de red o mensajería |
| Fallos | Más localizables dentro del proceso, aunque pueden afectar a toda la unidad | Fallos parciales y dependencias remotas |
| Datos | Puede compartir una transacción local | Coordinación y consistencia entre límites |
| Escalado | Normalmente de la unidad completa | Potencialmente por componente |
| Operación | Menos infraestructura distribuida | Observabilidad, red, seguridad y automatización adicionales |
| Equipos | Coordinación alrededor de una entrega común | Posible ownership y entrega independientes |

## El riesgo del monolito distribuido

Un **monolito distribuido** separa funciones en servicios o procesos, pero mantiene dependencias de despliegue, llamadas síncronas encadenadas, esquemas compartidos o cambios coordinados. Combina la complejidad operativa de la distribución con el acoplamiento de un monolito.

Señales habituales:
- Una funcionalidad sencilla requiere una cadena larga de llamadas remotas.
- Cambiar un contrato obliga a desplegar simultáneamente muchos servicios.
- Los servicios comparten directamente tablas o modelos internos.
- Una interrupción pequeña provoca indisponibilidad generalizada.
- No existe ownership claro de datos ni de comportamiento.

## Ejemplo: evolución de una plataforma de pedidos

Una primera versión puede desplegar catálogo, pedidos y pagos dentro de un monolito modular, con contratos internos y ownership claro. Si posteriormente el procesamiento de pagos necesita aislamiento regulatorio, escalado o despliegue independiente, puede evaluarse separar ese módulo como servicio.

La extracción no debe limitarse a mover clases a otro repositorio. Requiere definir API o mensajes, propiedad de datos, gestión de fallos, observabilidad, despliegue y compatibilidad. Si esos costes no responden a una necesidad real, conservar el módulo en el monolito puede ser la opción más simple.

## Cuándo considerar distribución

La distribución puede estar justificada cuando hay evidencia de:
- Necesidades de escalado claramente diferentes.
- Requisitos de aislamiento de fallos, seguridad o cumplimiento.
- Equipos con ownership y ciclos de entrega realmente independientes.
- Límites de dominio estables y contratos que puedan evolucionar.
- Necesidad de disponibilidad o ubicación geográfica diferenciada.

No basta con que el proyecto crezca, tenga muchas clases o utilice contenedores. La complejidad del dominio, el coste operativo y la capacidad del equipo también cuentan.

## Enlaces

- [[MOC - Arquitectura]]
- [[Límites, módulos y dependencias]]
- [[Microservicios]]
- [[Comunicación síncrona y asíncrona]]
- [[Eventos y mensajería]]
- [[Resiliencia y tolerancia a fallos]]
- [[Estado y concurrencia]]
- [[Deuda técnica]]
- [[Evolución y mantenimiento del software]]
- [[Pruebas unitarias, integración y extremo a extremo]] — la estrategia de pruebas cambia al pasar de un proceso a varios nodos.
- [[Observabilidad logs, métricas y trazas]] — una petición que atraviesa varios componentes necesita trazas correlacionadas.
