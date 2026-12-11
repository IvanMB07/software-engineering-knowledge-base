---
tipo: concept
ambitos:
  - requisitos
  - calidad
  - arquitectura
estado: draft
fuentes:
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
---

# Atributos de calidad y restricciones

Los **atributos de calidad** (quality attributes) son propiedades medibles del sistema que determinan *cómo de bien* cumple su propósito: rendimiento, seguridad, usabilidad, fiabilidad, mantenibilidad, portabilidad, compatibilidad. Las **restricciones** son límites innegociables impuestos por el entorno: tecnología obligatoria, presupuesto, plazo, regulación, estándares, decisiones organizativas.

La idea central es que **los atributos de calidad son los verdaderos drivers arquitectónicos**. Los requisitos funcionales dicen *qué* hace el sistema; los atributos de calidad deciden *cómo* se estructura, qué tecnologías se eligen, qué trade-offs se aceptan. Las restricciones acotan el espacio de soluciones viable.

## Modelo de calidad ISO/IEC 25010 (referencia canónica)

ISO/IEC 25010 define 8 características de calidad de producto, cada una con sub-características:

```mermaid
flowchart TD
    CALIDAD[Calidad del Producto\nISO/IEC 25010]
    
    CALIDAD --> FUN[Funcionalidad\nAdecuación, Exactitud, Interoperabilidad,\nSeguridad funcional, Cumplimiento]
    CALIDAD --> REND[Eficiencia de Rendimiento\nTiempo de respuesta, Throughput,\nCapacidad, Eficiencia recursos]
    CALIDAD --> COMP[Compatibilidad\nCoexistencia, Interoperabilidad]
    CALIDAD --> USA[Usabilidad\nApropiación, Aprendizaje, Operabilidad,\nProtección contra error, Accesibilidad]
    CALIDAD --> FIAB[Fiabilidad\nMadurez, Disponibilidad, Tolerancia a fallos,\nRecuperabilidad]
    CALIDAD --> SEG[Seguridad\nConfidencialidad, Integridad, No repudio,\nAutenticidad, Responsabilidad]
    CALIDAD --> MANT[Mantenibilidad\nModularidad, Reutilizabilidad, Analiticidad,\nModificabilidad, Testabilidad]
    CALIDAD --> PORT[Portabilidad\nAdaptabilidad, Instalabilidad, Reemplazabilidad]
```

## Detalle de atributos clave (con métricas y SLOs típicos)

### 1. Eficiencia de Rendimiento (Performance Efficiency)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Tiempo de respuesta** | Tiempo entre petición y respuesta | Latencia P50, P95, P99 | P95 < 200ms (API), < 3s (página) |
| **Throughput** | Transacciones por unidad de tiempo | Req/s, transacciones/min, MB/s | 1,000 req/s; 10k facturas/min |
| **Capacidad** | Carga máxima soportada | Usuarios concurrentes, datos máx | 100k usuarios concurrentes |
| **Eficiencia de recursos** | Uso CPU, RAM, red, disco, red | CPU %, RAM MB, GB/s disco, Mbps red | CPU < 70% P99; RAM < 80% |

> **Trade-off clave**: Rendimiento vs Mantenibilidad (optimizaciones prematuras oscurecen código), Rendimiento vs Seguridad (cifrado añade latencia), Rendimiento vs Consistencia (caché vs ACID).

### 2. Fiabilidad (Reliability)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Disponibilidad** | % tiempo operativo | Uptime %, MTTF, MTTR | 99.9% (8.76h/año downtime), 99.99% (52min) |
| **Tolerancia a fallos** | Continúa operando tras fallo | % operaciones completadas tras fallo | Degradación grácil, 0 pérdida datos |
| **Recuperabilidad** | Tiempo para restablecer servicio | RTO (Recovery Time Objective), RPO | RTO < 15 min, RPO < 1 min |
| **Madurez** | Frecuencia de fallos en operación | MTBF (Mean Time Between Failures) | MTBF > 720h (30 días) |

> **Trade-off clave**: Fiabilidad vs Rendimiento (redundancia añade latencia), Fiabilidad vs Coste (multi-AZ, multi-region), Fiabilidad vs Velocidad entrega (testing exhaustivo, chaos engineering).

### 3. Seguridad (Security)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Confidencialidad** | Solo autorizados acceden a datos | Cifrado en reposo/tránsito, 0 filtraciones | AES-256 reposo, TLS 1.3, 0 brechas |
| **Integridad** | Datos no modificados sin autorización | Firmas, checksums, WORM, blockchain | 0 modificaciones no autorizadas |
| **Autenticación** | Verificación de identidad | MFA, SSO, OAuth2/OIDC, WebAuthn | MFA 100% usuarios, 0 cuentas sin MFA |
| **Autorización** | Control de acceso granular | RBAC, ABAC, ReBAC, least privilege | 0 accesos no autorizados en auditoría |
| **No repudio** | Prueba irrefutable de acción | Logs inmutables, firma digital, blockchain | 100% operaciones auditables |
| **Resiliencia** | Resistencia a ataques | Pen-test score, tiempo detección, MTTR incidente | 0 CVE críticos, MTTR incidente < 1h |

> **Trade-off clave**: Seguridad vs Usabilidad (MFA, captchas, timeouts), Seguridad vs Rendimiento (cifrado, WAF, rate limiting), Seguridad vs Velocidad entrega (threat modeling, secure SDLC, gates).

### 4. Mantenibilidad (Maintainability)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Modularidad** | Independencia de módulos | Acoplamiento (Ca, Ce), Inestabilidad (I) | I < 0.2, 0 ciclos arquitectura |
| **Reutilizabilidad** | Uso en múltiples contextos | % código compartido, librerías internas | > 30% código en libs compartidas |
| **Analiticidad** | Facilidad para entender código | Ciclomática, profundidad herencia, naming | CC < 10, DIT < 3, 0 nombres crípticos |
| **Modificabilidad** | Facilidad para cambiar sin romper | Lead time cambio, % archivos tocados por cambio | Lead time < 1 día, < 5 archivos/cambio |
| **Testabilidad** | Facilidad para probar | Cobertura, mutación score, test determinista | Cobertura > 80%, mutation score > 70% |

> **Trade-off clave**: Mantenibilidad vs Rendimiento (abstracciones, **indirección**), Mantenibilidad vs Time-to-market (refactoring, tests, docs), Mantenibilidad vs Funcionalidad (simplicidad vs features).

### 5. Usabilidad (Usability)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Apropiación** | Usuario entiende si sirve | Tiempo a primera tarea exitosa | < 5 min onboarding |
| **Aprendizaje** | Facilidad para aprender | Tiempo a competencia, curvas aprendizaje | Usuario competente < 1 hora |
| **Operabilidad** | Esfuerzo para operar | Clics/tarea, tiempo tarea, errores usuario | Tarea core < 2 min, 0 errores críticos |
| **Protección contra error** | Previene / recupera errores | Tasa error usuario, recuperabilidad | 0 errores irreversibles, undo universal |
| **Accesibilidad** | Uso por personas con discapacidad | WCAG 2.1 AA/AAA compliance | WCAG 2.1 AA 100% |

### 6. Portabilidad (Portability)

| Sub-atributo | Definición | Métricas típicas | SLOs ejemplo |
|--------------|------------|------------------|--------------|
| **Adaptabilidad** | Adaptarse a entornos distintos | Contenedores, multi-cloud, k8s | Despliegue idéntico en 3 clouds |
| **Instalabilidad** | Facilidad para instalar/desinstalar | Tiempo deploy, rollback, dependencias | Deploy < 5 min, rollback < 2 min |
| **Reemplazabilidad** | Sustituir componente por otro | Interfaces estandarizadas, contracts | 0 breaking changes sin versión mayor |

## Restricciones (Constraints)

A diferencia de los atributos de calidad (que se *optimizan*), las **restricciones** son **límites duros** que acotan el espacio de soluciones. No se "optimizan", se *cumplen*.

### Tipología de restricciones

| Categoría | Ejemplos | Impacto en arquitectura |
|-----------|----------|-------------------------|
| **Tecnológicas obligatorias** | Stack obligado (Java, .NET, PostgreSQL), cloud provider, framework | Lenguaje, framework, BD, cloud fijos |
| **Regulatorias / Legales** | GDPR, PCI-DSS, SOX, HIPAA, PSD2, factura electrónica, LOPD | Cifrado, auditoría, retención, consentimiento, auditoría |
| **Estándares obligatorios** | ISO 27001, ISO 20000, IEC 62304, DO-178C, ISO 26262 | Procesos, evidencias, V&V, trazabilidad |
| **Contractuales / Contractual SLA** | Disponibilidad 99.99%, latencia < 100ms, soporte 24/7 | Arquitectura HA, multi-AZ, observabilidad, on-call |
| **Presupuesto / Coste** | CAPEX/OPEX límite, coste por transacción, coste infra/mes | Elección tech (managed vs self-hosted), escalado |
| **Plazo / Time-to-market** | Fecha fija lanzamiento, regulatory deadline | MVP scope, technical debt deliberado, buy vs build |
| **Organizativas / Equipo** | Stack conocido por equipo, bus factor, ubicaciones | Tech stack alineado a skills, pair programming |
| **Legado / Herencia** | BD existente, APIs legacy, contratos con clientes | Strangler Fig, adapters, anti-corruption layer |
| **Físicas / Infra** | Latencia red (edge), soberanía datos (región), hardware | Edge computing, data residency, on-prem |

## Matriz Atributos vs Restricciones (ejemplo decisión)

| Decisión arquitectónica | Atributos que mejora | Restricciones que respeta | Trade-off aceptado |
|-------------------------|---------------------|---------------------------|-------------------|
| **Kubernetes + Microservicios** | Escalabilidad, Disponibilidad, Mantenibilidad | Cloud provider fijo (AWS), Equipo conoce k8s | Complejidad operativa, Coste, Latencia red |
| **Event Sourcing + CQRS** | Auditoría, Trazabilidad, Escalabilidad lectura | Regulación auditoría (SOX, GDPR) | Complejidad eventual consistency, Eventualidad |
| **PostgreSQL + Advisory Locks** | Consistencia fuerte, Simplicidad operativa | Equipo conoce PG, Presupuesto limitado | Escalabilidad escritura limitada |
| **TLS 1.3 mutuo + mTLS** | Confidencialidad, Integridad, Autenticación | PCI-DSS, GDPR, Zero Trust policy | Latencia handshake, Complejidad cert management |
| **Feature Flags + Canary** | Despliegue seguro, Rollback rápido, Experimentación | SLA 99.99%, Deploy viernes permitido | Complejidad flag lifecycle, Debt flags |

## Especificación de atributos de calidad (plantilla FURPS+ / ISO 25010)

| Atributo | Sub-atributo | Métrica | Umbral (SLO) | Prioridad | Verificación |
|----------|--------------|---------|--------------|-----------|--------------|
| Rendimiento | Tiempo respuesta | Latencia P95 | < 200ms (API) | Must | Load test CI |
| Rendimiento | Throughput | Req/s sostenidos | 1,000 req/s | Must | Load test CI |
| Fiabilidad | Disponibilidad | Uptime mensual | 99.9% | Must | Monitoring continuo |
| Fiabilidad | Recuperabilidad | RTO / RPO | < 15 min / < 1 min | Must | DR drill trimestral |
| Seguridad | Confidencialidad | Cifrado reposo/tránsito | AES-256 / TLS 1.3 | Must | SAST/DAST, Auditoría |
| Seguridad | Autorización | RBAC + ABAC | Least privilege | Must | Tests contrato + Auditoría |
| Mantenibilidad | Modularidad | Inestabilidad arquitectura | I < 0.2 | Should | ArchUnit CI |
| Mantenibilidad | Testabilidad | Cobertura / Mutation | > 80% / > 70% | Should | CI Pipeline |
| Usabilidad | Accesibilidad | WCAG 2.1 AA | 100% páginas | Should | Axe CI + Audit manual |
| Portabilidad | Despliegue | Tiempo deploy / rollback | < 5 min / < 2 min | Could | Pipeline metrics |

## Trade-offs entre atributos de calidad (mapa clásico)

```mermaid
flowchart LR
    PERF[Rendimiento] <-- Trade-off --> SEG[Seguridad]
    PERF[Rendimiento] <-- Trade-off --> MANT[Mantenibilidad]
    PERF[Rendimiento] <-- Trade-off --> FIAB[Fiabilidad]
    SEG[Seguridad] <-- Trade-off --> USA[Usabilidad]
    SEG[Seguridad] <-- Trade-off --> PERF[Rendimiento]
    FIAB[Fiabilidad] <-- Trade-off --> COST[Coste]
    MANT[Mantenibilidad] <-- Trade-off --> PERF[Rendimiento]
    MANT[Mantenibilidad] <-- Trade-off --> TIME[Time-to-market]
    PORT[Portabilidad] <-- Trade-off --> PERF[Rendimiento]
    PORT[Portabilidad] <-- Trade-off --> SEG[Seguridad]
```

| Pareja | Conflicto típico | Mitigación |
|--------|------------------|------------|
| Rendimiento ↔ Seguridad | Cifrado, WAF, rate limiting añaden latencia | Offload TLS, caching inteligente, async auth |
| Rendimiento ↔ Fiabilidad | Réplicas, quorum, consensus añaden latencia | Read replicas async, eventual consistency donde posible |
| Mantenibilidad ↔ Rendimiento | Abstracciones, capas, DI añaden **indirección** | Profile-guided optimization, zero-cost abstractions |
| Seguridad ↔ Usabilidad | MFA, CAPTCHA, timeouts, expiración sesión | Passkeys, WebAuthn, risk-based auth, UX fluido |
| Portabilidad ↔ Rendimiento | Abstracción cloud/BD, contenedores overhead | Benchmarks específicos, escape hatches nativos |

## Restricciones vs Atributos: cómo documentar

| Elemento | Formato | Ejemplo |
|----------|---------|---------|
| **Atributo** | `ATTR-<código>: <atributo> <sub-atributo> = <métrica> <umbral> [Prioridad]` | `ATTR-PERF-001: Rendimiento Tiempo respuesta P95 < 200ms [Must]` |
| **Restricción** | `CON-<código>: <categoría> = <descripción> [Fuente]` | `CON-TECH-001: Stack = Java 21 + Spring Boot 3 + PostgreSQL 16 [Org policy]` |

## Visualización: atributos como drivers arquitectónicos

```mermaid
flowchart TB
    subgraph Drivers[Drivers Arquitectónicos]
        REQF[Requisitos Funcionales]
        ATTR[Atributos de Calidad\nISO 25010]
        CONS[Restricciones\nTecnológicas, Regulatorias, Negocio]
    end
    
    subgraph Decisiones[Decisiones Arquitectónicas]
        EST[Estilo Arquitectónico\nCapas, Hexagonal, Microservicios, EDA]
        PAT[Patrones\nCQRS, Event Sourcing, Saga, Circuit Breaker]
        TECH[Tecnologías\nLenguajes, BD, Mensajería, Cloud, Frameworks]
        INFRA[Infraestructura\nK8s, Service Mesh, Observabilidad, CI/CD]
    end
    
    subgraph Validación[Validación Continua]
        FF[Fitness Functions\nAutomatizadas en CI/CD]
        MET[Métricas DORA + ISO 25010]
        ADR[Architecture Decision Records]
    end
    
    REQF --> EST
    ATTR --> EST
    ATTR --> PAT
    ATTR --> TECH
    CONS --> TECH
    CONS --> INFRA
    EST --> PAT
    PAT --> TECH
    TECH --> INFRA
    INFRA --> FF
    FF --> MET
    MET --> ADR
    ADR -->|Retroalimenta| ATTR
    
    style ATTR fill:#fff3e0,stroke:#ef6c00
    style CONS fill:#ffcdd2,stroke:#c62828
    style FF fill:#e8f5e9,stroke:#2e7d32
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Atributo de calidad = requisito no funcional** | Casi sinónimos en práctica. "Atributo de calidad" es término ISO 25010; "RNF" es término IEEE 830 / ingeniería de requisitos. |
| **Restricción = requisito no funcional** | Falso. Restricción = límite duro (cumple/no cumple). Atributo = propiedad medible con umbral (optimizable). |
| **Rendimiento = velocidad** | Rendimiento = tiempo respuesta + throughput + capacidad + eficiencia recursos. No solo "rápido". |
| **Seguridad = autenticación** | Seguridad = confidencialidad + integridad + autenticación + autorización + no repudio + trazabilidad + resiliencia. |
| **Mantenibilidad = código limpio** | Mantenibilidad = modularidad + reutilizabilidad + analiticidad + modificabilidad + testabilidad. Código limpio es *medio*, no *fin*. |
| **Restricciones = "malas" (limitan)** | Restricciones = *realidad*. Ignorarlas = proyecto fallido. Documentarlas = transparencia, trade-offs conscientes. |
| **Calidad = testing** | Calidad = atributos del producto. Testing = *verificación* de atributos. Calidad se *diseña*, no solo se *testea*. |

## Ejemplo: atributos y restricciones para plataforma pagos multi-PSP

**Restricciones (innegociables)**:
- `CON-REG-001`: PCI-DSS Level 1 Service Provider (certificación anual obligatoria)
- `CON-REG-002`: GDPR Art. 25 (Privacy by Design), Art. 32 (Seguridad tratamiento)
- `CON-TECH-001`: Stack = Java 21 + Spring Boot 3 + PostgreSQL 16 + Kafka + Kubernetes (AWS EKS)
- `CON-OPS-001`: Despliegue en AWS eu-west-1 + eu-central-1 (data residency EU)
- `CON-BIZ-001`: Lanzamiento MVP en 6 meses; presupuesto infra < €15k/mes

**Atributos de calidad (con SLOs)**:
| Atributo | SLO | Verificación |
|----------|-----|--------------|
| Disponibilidad | 99.99% (multi-AZ, multi-region active-passive) | Synthetic monitoring 24/7 |
| Latencia P99 | < 300ms (pago), < 100ms (consulta) | Load test CI + Synthetic |
| Throughput | 5,000 pagos/s sostenidos; pico 20k/s | Load test + Chaos |
| Integridad datos | 0 transacciones perdidas; idempotencia 100% | Event sourcing + Audit log |
| Confidencialidad | AES-256 reposo, TLS 1.3 tránsito, HSM para claves | Auditoría anual PCI-DSS |
| Auditoría | 100% operaciones trazables (quién, qué, cuándo) | Event store inmutable |
| Recuperabilidad | RTO < 5 min, RPO = 0 (sync replication) | DR drill mensual |
| Mantenibilidad | Lead time cambio < 1 día; 0 ciclos arquitectura | ArchUnit CI + DORA metrics |

## Idea clave

**Los atributos de calidad son el lenguaje de la arquitectura; las restricciones son sus fronteras.** No se pueden "testear" las restricciones (se cumplen o no); los atributos se *miden*, *monitorean* y *mejoran* continuamente. La arquitectura es el arte de **satisfacer los atributos de calidad dentro de las restricciones**, haciendo trade-offs explícitos, documentados (ADR) y verificables (Fitness Functions). Sin atributos medibles, la arquitectura es opinión; sin restricciones documentadas, la arquitectura es fantasía.

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[MOC - Arquitectura]]
- [[Requisitos funcionales y no funcionales]]
- [[Problema, necesidad y oportunidad]]
- [[Stakeholders y usuarios]]
- [[Complejidad y gestión de la complejidad]]
- [[Cohesión y acoplamiento]]
- [[Deuda técnica]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]
- [[Arquitectura evolutiva y fitness functions]]
- [[Decisiones arquitectónicas y ADR]]