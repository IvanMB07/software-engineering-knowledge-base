# Research: Qué es arquitectura y qué decisiones incluye

## Resumen ejecutivo
La arquitectura de software es la estructura fundamental de un sistema: sus componentes, sus relaciones, las interfaces que los conectan, y las decisiones significativas que condicionan su evolución y satisfacen atributos de calidad bajo restricciones. Las decisiones arquitectónicas incluyen: elección de estilo arquitectónico, descomposición en componentes/módulos, límites y dependencias, patrones de comunicación, estrategias de datos y persistencia, atributos de calidad objetivo (rendimiento, fiabilidad, seguridad, mantenibilidad), gestión de restricciones (tecnológicas, regulatorias, organizativas), y registro de trade-offs explícitos mediante ADRs.

## Fuentes consultadas
| Fuente | Tipo | URL/Ref | Fecha consulta | Confianza |
|--------|------|---------|----------------|-----------|
| Conocimiento interno (entrenamiento - estándares IEEE 1471/ISO 42010, ISO/IEC 25010, SWEBOK v4.0, Bass/Clements/Kazman, Fowler, Richards/Ford) | Internal | N/A | 2026-12-09 | Alta |
| SEKB: [[MOC - Arquitectura]] | SEKB Note | Local (01-mapas/MOC - Arquitectura.md) | 2026-12-09 | Alta |
| SEKB: [[MOC - Fundamentos]] | SEKB Note | Local (01-mapas/MOC - Fundamentos.md) | 2026-12-09 | Alta |
| SEKB: [[Mapa de cobertura de Ingeniería del Software#4. Arquitectura de software]] | SEKB Map | Local (01-mapas/Mapa de cobertura...) | 2026-12-09 | Alta |
| SEKB: [[Sistemas, componentes e interfaces]] | SEKB Note | Local (02-conocimiento/conceptos/Sistemas, componentes e interfaces.md) | 2026-12-09 | Alta |
| SEKB: [[Abstracción, modularidad y separación de responsabilidades]] | SEKB Note | Local (02-conocimiento/conceptos/Abstracción, modularidad y separación de responsabilidades.md) | 2026-12-09 | Alta |
| SEKB: [[Atributos de calidad y restricciones]] | SEKB Note | Local (02-conocimiento/conceptos/Atributos de calidad y restricciones.md) | 2026-12-09 | Alta |
| IEEE 1471 / ISO/IEC 42010 - Arquitectura de sistemas | Standard (conocimiento entrenado) | Conocimiento entrenado | 2026-12-09 | Alta |
| ISO/IEC 25010 - Calidad de sistemas y software | Standard (conocimiento entrenado) | Conocimiento entrenado | 2026-12-09 | Alta |
| SWEBOK Guide v4.0 - Software Architecture KA | Body of Knowledge (conocimiento entrenado) | Conocimiento entrenado | 2026-12-09 | Alta |

## Hallazgos por dimensión

### Definición
**Definición canónica (IEEE 1471 / ISO/IEC 42010)**: "La arquitectura de un sistema es la organización fundamental del sistema, representada por sus componentes, sus relaciones entre sí y con el entorno, y los principios que guían su diseño y evolución."

**Definición operativa SEKB (MOC - Arquitectura)**: "La arquitectura organiza componentes, límites y dependencias para satisfacer atributos de calidad bajo restricciones y trade-offs explícitos."

**Elementos constitutivos**:
- **Componentes**: Unidades de composición con responsabilidad cohesiva, interfaz explícita, ocultamiento de información, sustituibilidad (SEKB: Sistemas, componentes e interfaces)
- **Conectores/Interfaces**: Contratos que median la interacción (signaturas, semántica, protocolos, QoS, versionado)
- **Configuración/Topología**: Arreglo de componentes y conectores (estilo arquitectónico)
- **Principios/Decisiones**: Reglas que gobiernan la estructura (ej: dependency inversion, bounded contexts, event-driven)
- **Propiedades emergentes**: Atributos de calidad que surgen de la interacción (rendimiento, seguridad, disponibilidad, mantenibilidad)

**Qué NO es arquitectura**:
- Diseño detallado de clases/algoritmos (eso es diseño táctico)
- Elección de librerías/frameworks sin impacto estructural
- Decisiones reversibles sin coste significativo
- Documentación de implementación

### Clasificación / Tipología
**Por alcance (Bass et al.)**:
| Nivel | Enfoque | Ejemplos |
|-------|---------|----------|
| **Arquitectura empresarial** | Portfolio, gobernanza, estándares org | TOGAF, Zachman, principios transversales |
| **Arquitectura de solución/sistema** | Estructura de un sistema concreto | Estilo, descomposición, atributos de calidad |
| **Arquitectura de software (SEKB foco)** | Estructura interna del software | Capas, hexagonal, microservicios, EDA |

**Por estilo arquitectónico (patrones macro)**:
| Estilo | Descomposición | Comunicación | Cuándo aplicar |
|--------|----------------|--------------|----------------|
| **Monolito modular** | Módulos en mismo proceso | Llamadas función, DI | Equipos pequeños, dominio cohesionado |
| **Arquitectura en capas** | Capas horizontales (P, A, D, I) | Llamadas descendentes + DI | Separación concerns clásica |
| **Hexagonal / Puertos y adaptadores** | Núcleo dominio + adaptadores | Puertos (interfaces) + adaptadores | Testabilidad, desacoplamiento infra |
| **Clean Architecture** | Círculos concéntricos (entidades, casos uso, adaptadores) | Dependency inversion estricta | Regla de dependencia hacia adentro |
| **Microservicios** | Servicios desplegables independientemente | HTTP/gRPC, mensajería async | Equipos autónomos, escalado diferenciado |
| **Arquitectura orientada a eventos (EDA)** | Servicios + event bus | Eventos asíncronos inmutables | Desacoplamiento temporal, auditoría, CQRS |
| **Microfrontends** | Fragmentos UI independientes | Composition runtime | Equipos full-stack autónomos |

**Por decisiones que incluye (tipología SEKB MOC - Arquitectura)**:
1. **Qué es arquitectura y qué decisiones incluye** ← *este concepto*
2. **Atributos de calidad y trade-offs**
3. **Límites, módulos y dependencias**
4. **Arquitecturas en capas, hexagonal y limpia**
5. **Monolitos y sistemas distribuidos**
6. **Microservicios**
7. **Comunicación síncrona y asíncrona**
8. **Eventos y mensajería**
9. **Resiliencia y tolerancia a fallos**
10. **Decisiones arquitectónicas y ADR**

### Funcionamiento / Mecánica
**Proceso de definición arquitectónica (iterativo e incremental)**:

1. **Entender drivers**: Requisitos funcionales + Atributos de calidad (ISO 25010) + Restricciones (SEKB: Atributos de calidad y restricciones)
2. **Identificar preocupaciones arquitectónicas**: Escalabilidad, seguridad, mantenibilidad, despliegue, datos, integración, evolución
3. **Elegir estilo(s) arquitectónico(s)**: Basado en trade-offs (ver tabla estilos)
4. **Descomponer en componentes**: Aplicar criterios Parnas (ocultamiento, cambio predecible, reutilización, equipo, escalado, fallo, tecnología) (SEKB: Abstracción, modularidad y separación de responsabilidades)
5. **Definir límites e interfaces**: Contratos estables, versionado, consumer-driven contracts (SEKB: Sistemas, componentes e interfaces)
6. **Seleccionar patrones tácticos**: Circuit Breaker, Saga, CQRS, Event Sourcing, Cache-Aside, etc.
7. **Elegir tecnologías**: Alineadas a restricciones (stack obligado, cloud, regulación) y atributos
8. **Documentar decisiones**: ADR (Architecture Decision Records) con contexto, decisión, consecuencias, trade-offs
9. **Validar con Fitness Functions**: Tests automatizados que verifican reglas arquitectónicas (ArchUnit, NetArchTest, métricas DORA)
10. **Gobernar evolución**: Revisiones periódicas, ADR log vivo, métricas de arquitectura (ciclos, inestabilidad, acoplamiento)

**Mecanismos de gobierno**:
- **ADR (Architecture Decision Records)**: Registro inmutable de decisiones significativas
- **Architecture Review Board / Guild**: Foro de decisiones transversales
- **Fitness Functions**: Validación automatizada en CI/CD (ej: "0 ciclos arquitectura", "inestabilidad < 0.2")
- **Consumer-Driven Contracts**: Validación de compatibilidad de interfaces en CI
- **Observabilidad arquitectónica**: Métricas por componente/servicio (latencia, errores, throughput, consumer lag)

### Ventajas
| Ventaja | Descripción |
|---------|-------------|
| **Gestión de complejidad** | Descompone sistema en partes comprensibles con interfaces estables (SEKB: Complejidad y gestión de la complejidad) |
| **Alineación con atributos de calidad** | Decisiones explícitas para rendimiento, fiabilidad, seguridad, mantenibilidad (SEKB: Atributos de calidad y restricciones) |
| **Autonomía de equipos** | Límites claros (bounded contexts) permiten equipos cross-functional independientes (Conway's Law inverso) |
| **Evolución controlada** | Cambios acotados a módulos; ADR documenta rationale y trade-offs |
| **Testabilidad** | Abstracción e inversión de dependencias permiten mocks/stubs; testing de contrato |
| **Despliegue y escalado selectivo** | Componentes independientes se escalan/despliegan según necesidad |
| **Resiliencia por diseño** | Patrones (Circuit Breaker, Bulkhead, Retry, Timeout) integrados en arquitectura |
| **Trazabilidad decisiones-negocio** | ADR vincula decisiones técnicas a drivers de negocio |
| **Onboarding y comunicación** | Diagramas, ADR, MOCs sirven como mapa compartido para stakeholders técnicos y no técnicos |

### Limitaciones / Trade-offs
| Trade-off | Descripción | Mitigación |
|-----------|-------------|------------|
| **Complejidad operativa** | Más componentes = más red, observabilidad, debugging distribuido, consistencia eventual | Empezar simple (monolito modular); extraer servicios solo cuando dolor real |
| **Latencia de red** | Comunicación remota añade ms vs llamadas en proceso | Co-locación, gRPC, caching, async donde posible |
| **Consistencia eventual** | Sistemas distribuidos requieren manejar consistencia no fuerte | Saga, Event Sourcing, CQRS, idempotencia, outbox pattern |
| **Overhead de contratos** | Versionado, CDC testing, schema registry, deprecation policy | Tooling automatizado (Pact, Spectral, Confluent Schema Registry) |
| **Costo inicial** | Definir arquitectura, ADR, fitness functions, governance requiere tiempo | Arquitectura evolutiva: decisiones "just in time" con ADR; fitness functions incrementales |
| **Riesgo de over-engineering** | Abstracción prematura, microservicios antes de necesidad | Rule of Three; YAGNI; empezar monolito modular; medir dolor real |
| **Gobernanza organizativa** | Requiere alineación equipos-arquitectura (Conway's Law); ownership claro | Inverse Conway Maneuver; API ownership; platform team |
| **Deuda arquitectónica** | Violaciones de límites, acoplamiento, ausencia de patrones se acumula silenciosamente | ArchUnit CI; revisiones arquitectura periódicas; métricas DORA + ISO 25010 |

### Ejemplos concretos
**Ejemplo 1: Plataforma e-commerce (arquitectura de referencia SEKB: Sistemas, componentes e interfaces)**
- **Estilo**: Microservicios + EDA híbrida
- **Componentes**: Frontend, API Gateway, Catálogo, Pedidos, Pagos, Usuarios, Inventario, Notificaciones
- **Datos**: PostgreSQL (transaccional), Elasticsearch (búsqueda), Redis (caché), Kafka (event bus)
- **Infra compartida**: AuthZ, Config/Feature Flags, Secret Manager, Observabilidad
- **Decisiones clave**: API versionada en URL; CDC con Pact; Event Sourcing para auditoría pagos; Circuit Breaker en llamadas externas; Multi-AZ deployment

**Ejemplo 2: Sistema bancario core (arquitectura hexagonal/clean)**
- **Estilo**: Monolito modular → migración gradual a microservicios (Strangler Fig)
- **Núcleo dominio**: Entidades (Cuenta, Transacción, Cliente), Value Objects (Dinero, IBAN), Domain Events (CuentaCreada, TransferenciaEjecutada)
- **Puertos**: Repositorios, PaymentGateway, NotificationService, AuditLog
- **Adaptadores**: JPA Repositories, SWIFT/SEPA Gateway, Email/SMS Notifier, Event Store
- **Decisiones**: Dependency inversion estricta; 0 dependencias hacia afuera en dominio; Transaccionalidad via Unit of Work; Idempotencia en todas las operaciones

**Ejemplo 3: Startup MVP (arquitectura evolutiva)**
- **Fase 1**: Monolito modular (Spring Boot + PostgreSQL), arquitectura en capas, ADR ligeros
- **Fase 2**: Extraer servicio de pagos (regulación PCI-DSS, escalado distinto) → microservicio
- **Fase 3**: Event bus para notificaciones async → EDA parcial
- **Decisiones**: Cada extracción documentada en ADR; Fitness Functions validan 0 ciclos arquitectura; Métricas DORA guían cuándo extraer

### Referencias SEKB (enlaces a notas existentes)
- [[MOC - Arquitectura]] — Mapa de conceptos del bloque 4
- [[MOC - Fundamentos]] — Conceptos base (modularidad, cohesión, acoplamiento)
- [[Sistemas, componentes e interfaces]] — Descomposición, interfaces, estilos, trade-offs
- [[Abstracción, modularidad y separación de responsabilidades]] — Principios SRP, Parnas, Dependency Inversion, Clean/Hexagonal
- [[Atributos de calidad y restricciones]] — ISO 25010, drivers arquitectónicos, matriz trade-offs, Fitness Functions
- [[Cohesión y acoplamiento]] — Métricas y base teórica modularidad
- [[Complejidad y gestión de la complejidad]] — Métricas arquitectura, bounded contexts, modularización
- [[Deuda técnica]] — Deuda de arquitectura, detección (ArchUnit), remediación
- [[Decisiones arquitectónicas y ADR]] — (Pendiente ⬜) Formato ADR, plantilla, governance
- [[Arquitecturas en capas, hexagonal y limpia]] — (Pendiente ⬜) Detalle estilos
- [[Monolitos y sistemas distribuidos]] — (Pendiente ⬜) Comparativa, criterios migración
- [[Microservicios]] — (Pendiente ⬜) Patrones, trade-offs, governance
- [[Comunicación síncrona y asíncrona]] — (Pendiente ⬜) Patrones interacción
- [[Eventos y mensajería]] — (Pendiente ⬜) EDA, Event Sourcing, CQRS, Saga
- [[Resiliencia y tolerancia a fallos]] — (Pendiente ⬜) Circuit Breaker, Bulkhead, Retry, Chaos Engineering

## Nivel de confianza global: Alto
**Justificación**: El concepto "arquitectura de software" está ampliamente estandarizado (IEEE 1471/ISO 42010, ISO 25010, SWEBOK, literatura canónica: Bass/Clements/Kazman, Fowler, Richards/Ford). Las notas SEKB consultadas (MOCs, 3 notas de conceptos fundacionales) son coherentes entre sí y con el conocimiento establecido. Los hallazgos se basan en definiciones consensuadas, no en opiniones.

## Incidencias / Incertidumbres
- **No verificado (Confianza: Media)**: Detalles específicos de plantilla ADR usada en SEKB (la nota [[Decisiones arquitectónicas y ADR]] está pendiente ⬜). Se recomienda al Writer consultar si existe convención interna o adoptar plantilla estándar (MADR, Y-Statements, o similar).
- **No verificado (Confianza: Media)**: Métricas objetivo exactas para "inestabilidad arquitectura < 0.2" y "0 ciclos arquitectura" en SEKB — aparecen en notas como referencia ArchUnit pero sin especificar umbrales obligatorios vs recomendados.
- **Síntesis propia**: La tipología "Por decisiones que incluye" (10 items del MOC - Arquitectura) es una interpretación del mapa de cobertura SEKB, no una clasificación canónica externa.
- **Brecha SEKB**: Las notas de estilos arquitectónicos concretos (capas, hexagonal, limpia, microservicios, monolitos vs distribuidos, comunicación sync/async, eventos, resiliencia) están todas en estado ⬜ (pendientes). El Writer deberá crear esta nota como fundamento que referenciarán las demás.