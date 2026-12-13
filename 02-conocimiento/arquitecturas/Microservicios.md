---
tipo: architecture
ambitos:
  - arquitectura
  - distribuidos
  - cloud
fuentes:
  - "[[Microsoft Learn - Microservices architecture]]"
  - "[[Microsoft Learn - Architecture styles]]"
  - "[[AWS Well-Architected - Reliability Pillar]]"
estado: draft
estilo: microservicios
---


# Microservicios

La **arquitectura de microservicios** organiza una aplicación como un conjunto de servicios pequeños en términos de responsabilidad, autónomos en su desarrollo y despliegue, y alineados con capacidades de negocio o bounded contexts. Cada servicio encapsula comportamiento y datos que posee, y colabora con otros mediante contratos explícitos.

Su objetivo no es dividir el código en procesos diminutos, sino conseguir límites que permitan evolucionar y operar partes del sistema con una autonomía útil. Esa autonomía tiene un coste: comunicación de red, fallos parciales, consistencia distribuida, observabilidad y automatización.

## Estructura y responsabilidades

Un servicio debe ofrecer una capacidad reconocible y mantener control sobre su implementación. Sus consumidores utilizan APIs o mensajes públicos; no deberían depender de sus tablas, clases o estructuras internas.

```mermaid
flowchart LR
    CLIENT[Canal de usuario] --> API[API o gateway]
    API --> ORD[Servicio de pedidos]
    API --> CAT[Servicio de catalogo]
    ORD --> PAY[Servicio de pagos]
    ORD --> BUS[Broker de mensajes]
    BUS --> SHIP[Servicio de envios]
    ORD --> DB1[(Datos de pedidos)]
    CAT --> DB2[(Datos de catalogo)]
    PAY --> DB3[(Datos de pagos)]
```

El esquema es ilustrativo: un API gateway no es obligatorio y no todas las interacciones deben atravesarlo. Cada servicio mantiene la propiedad lógica de sus datos, aunque la tecnología de almacenamiento pueda variar.

## Principios de diseño

### Límites basados en el dominio

Los servicios deben modelar capacidades de negocio o bounded contexts, no capas técnicas genéricas como «servicio de base de datos» o «servicio de validación». Una frontera estable agrupa comportamientos y datos que cambian por razones relacionadas.

### Autonomía y ownership

Un servicio debe poder desarrollar, probar y desplegar sus cambios sin coordinar cada modificación con todos los demás. Compartir bibliotecas o esquemas internos puede erosionar esa autonomía. Compartir contratos estables o estándares de plataforma puede ser razonable si no obliga a sincronizar versiones innecesariamente.

### Datos privados

El servicio controla las escrituras y las reglas de sus datos. Otros servicios acceden mediante contratos. Las consultas agregadas pueden necesitar proyecciones, APIs de consulta o replicación controlada; no deben resolver el problema leyendo directamente tablas ajenas.

### Contratos explícitos

Las APIs y los mensajes deben expresar el lenguaje del dominio y evolucionar con compatibilidad. Los cambios incompatibles requieren estrategia de migración, versionado o despliegue coordinado deliberado.

### Automatización y observabilidad

La autonomía exige pipeline de construcción y despliegue, configuración reproducible, métricas, logs, trazas distribuidas, gestión de secretos y alertas. Sin estas capacidades, cada servicio incrementa el coste de operación y diagnóstico.

## Comunicación y consistencia

Los servicios pueden comunicarse mediante request/response síncrono, mensajería asíncrona o una combinación. Las llamadas síncronas facilitan obtener una respuesta inmediata, pero introducen dependencia temporal y propagación de latencia. La mensajería desacopla tiempos y permite procesar trabajo en segundo plano, pero requiere tratar duplicados, orden, reintentos y consistencia eventual.

Las transacciones locales se mantienen dentro de la frontera del servicio. Una operación de negocio que abarca varios servicios puede requerir una saga, compensaciones o un flujo basado en eventos. No debe suponerse que una transacción distribuida ACID es la solución por defecto.

## Ventajas y costes

| Posibles beneficios | Costes y riesgos |
|---|---|
| Despliegue independiente | Automatización y coordinación de versiones |
| Escalado por capacidad | Complejidad de dimensionamiento y red |
| Aislamiento de fallos | Fallos parciales y degradación entre servicios |
| Ownership por equipo | Necesidad de límites y responsabilidades claros |
| Evolución tecnológica localizada | Compatibilidad de contratos y datos |
| Equipos más autónomos | Observabilidad y seguridad distribuidas |

## Ejemplo: cuándo separar pagos

En una plataforma de pedidos, pagos puede ser candidato a servicio independiente si tiene requisitos de seguridad, integración externa, escalado o ownership claramente diferenciados. La separación exige definir el contrato de autorización y captura, la propiedad de los datos de pago, la idempotencia de operaciones, la conciliación y el tratamiento de timeouts.

Si pedidos y pagos necesitan desplegarse juntos, comparten base de datos y se llaman continuamente para cualquier operación, la separación puede ser nominal y generar un monolito distribuido.

## Cuándo no elegir microservicios

No suelen ser una primera elección razonable cuando:
- El dominio aún está cambiando y no se conocen límites estables.
- El equipo no dispone de automatización y observabilidad suficientes.
- El sistema es pequeño y sus requisitos no necesitan escalado o despliegue independiente.
- El coste de operar red, broker, contratos y múltiples despliegues supera el beneficio esperado.

Un monolito modular puede ser un punto de partida válido. La evolución hacia servicios independientes debe apoyarse en evidencia y en límites que hayan demostrado ser útiles.

## Enlaces

- [[MOC - Arquitectura]]
- [[Monolitos y sistemas distribuidos]]
- [[Límites, módulos y dependencias]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Comunicación síncrona y asíncrona]]
- [[Eventos y mensajería]]
- [[Resiliencia y tolerancia a fallos]]
- [[API y contratos]]
- [[Cohesión y acoplamiento]]
- [[Estado y concurrencia]]
- [[Build, integración y despliegue continuos]] — cada servicio necesita un pipeline de entrega propio e independiente.
- [[Contenedores e infraestructura como código]] — los contenedores son el vehículo habitual para desplegar servicios de forma independiente.
- [[Autenticación y autorización]] — la comunicación entre servicios exige identidad y control de acceso propios.
- [[Entornos y configuración]] — cada servicio gestiona su configuración por entorno sin recompilarse.
