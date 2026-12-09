---
tipo: concept
ambitos:
  - requisitos
  - calidad
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
  - "[[IEEE 830 - Especificación de requisitos de software]]"
  - "[[ISO/IEC 25010 - Calidad de sistemas y software]]"
---

# Requisitos funcionales y no funcionales

Un **requisito funcional** describe *qué* debe hacer el sistema: funciones, comportamientos, transformaciones de datos, interacciones. Un **requisito no funcional** describe *cómo* debe ser el sistema: atributos de calidad, restricciones, propiedades emergentes.

La idea central es que **ambos tipos son igualmente necesarios y se validan de forma distinta**. Un sistema que hace todo lo que debe (funcionales) pero es inseguro, lento o inusable (no funcionales) no sirve. Un sistema rápido y seguro que no hace lo que el negocio necesita (funcionales) tampoco sirve.

## Qué entendemos por cada tipo

### Requisitos funcionales (RF)

Describen **comportamientos discretos** del sistema: entradas → procesamiento → salidas. Responden a "¿qué hace el sistema?".

| Característica | Descripción |
|----------------|-------------|
| **Discretos** | Se pueden enumerar, numerar, testear individualmente |
| **Trazables** | Cada RF → caso de uso / user story / test case |
| **Completos** | Cubren todos los casos de uso y flujos alternativos |
| **Verificables** | Test caso binario: pasa / no pasa |

> **Formato típico**: "El sistema **debe** permitir al usuario **crear una factura** con línea de productos, impuestos y totales calculados automáticamente."

#### Tipos de requisitos funcionales

| Tipo | Descripción | Ejemplo |
|------|-------------|---------|
| **Casos de uso / User Stories** | Objetivo de usuario + flujo | "Como comerciante, quiero emitir factura en <2 min" |
| **Reglas de negocio** | Restricciones lógicas del dominio | "IVA 21% para servicios, 10% para libros, 4% para alimentos" |
| **Transformaciones de datos** | Entrada → proceso → salida | "Conciliación bancaria: extracto + facturas → movimientos conciliados" |
| **Flujos de trabajo / Procesos** | Secuencia de pasos con roles | "Pedido → Aprobación → Facturación → Cobro → Conciliación" |
| **Cálculos / Algoritmos** | Fórmulas, validaciones, scoring | "Scoring crédito: (ingresos × 0.4) + (historial × 0.6) > 650" |
| **Interfaz / Interacción** | Pantallas, APIs, comandos | "POST /invoices {lines[], customerId} → 201 Created" |

### Requisitos no funcionales (RNF / Atributos de calidad)

Describen **propiedades del sistema como todo**: cómo se comporta, qué tan bien, bajo qué condiciones. Responden a "¿qué tan bien lo hace?".

| Característica | Descripción |
|----------------|-------------|
| **Sistémicos** | Propiedad del todo, no de una función individual |
| **Medibles** | Requieren métricas, umbrales, SLOs/SLAs |
| **Transversales** | Afectan múltiples funciones / capas |
| **Trade-offs inherentes** | Mejorar uno suele degradar otro (ej: seguridad vs usabilidad) |

> **Formato típico**: "El sistema **debe** procesar 1,000 facturas/min con latencia P99 < 500ms bajo carga de 100 usuarios concurrentes."

#### Modelo de calidad ISO/IEC 25010 (atributos principales)

| Atributo | Sub-atributos clave | Métricas típicas |
|----------|---------------------|------------------|
| **Rendimiento (Performance Efficiency)** | Tiempo de respuesta, throughput, capacidad, eficiencia recursos | Latencia P50/P95/P99, throughput req/s, CPU/RAM % |
| **Compatibilidad** | Coexistencia, interoperabilidad | Versiones API, navegadores, SO, estándares |
| **Usabilidad** | Apropiación, aprendizaje, operabilidad, accesibilidad | Tarea completada %, tiempo tarea, SUS score, WCAG AA |
| **Fiabilidad (Reliability)** | Madurez, disponibilidad, tolerancia a fallos, recuperabilidad | Uptime %, MTBF, MTTR, RPO/RTO, tasa error |
| **Seguridad (Security)** | Confidencialidad, integridad, autenticación, autorización, no repudio, trazabilidad | CVE count, tiempo parcheo, pen-test score, OWASP Top 10 |
| **Mantenibilidad** | Modularidad, reutilizabilidad, analiticidad, modificabilidad, testabilidad | Ciclomática, acoplamiento, cobertura tests, lead time cambio |
| **Portabilidad** | Adaptabilidad, instalabilidad, reemplazabilidad | Contenedores, multi-cloud, migración BD |

## Diferencias clave y relación

| Aspecto | Funcionales (RF) | No Funcionales (RNF) |
|---------|------------------|----------------------|
| **Pregunta** | ¿Qué hace? | ¿Cómo de bien? |
| **Verificación** | Test caso pasa/no pasa (binario) | Métrica + umbral (continuo) |
| **Alcance** | Función individual | Sistema / submódulo / operación |
| **Priorización** | MoSCoW, valor negocio | SLO/SLA, riesgo, costo implementación |
| **Cambio** | Nuevo feature = nuevo RF | RNF afectan arquitectura transversal |
| **Ejemplo** | "Calcular IVA 21%" | "Cálculo IVA < 50ms P99" |

> **Regla**: Todo RNF debe estar **ligado a al menos un RF** (o ser restricción global). Un RNF sin RF asociado suele ser "wishful thinking".

## Especificación de RNF: de vago a medible (plantilla)

| Mal RNF (vago) | Bien RNF (medible - SLO) |
|----------------|--------------------------|
| "El sistema debe ser rápido" | "P95 latency < 200ms para GET /invoices bajo 100 req/s" |
| "El sistema debe ser seguro" | "0 CVE críticos en dependencias; OWASP ASVS Level 2; pen-test anual" |
| "El sistema debe ser escalable" | "Soportar 10k req/s horizontal scaling; auto-scale < 3 min" |
| "El sistema debe ser usable" | "SUS score ≥ 80; tarea 'crear factura' < 2 min para usuario novel" |
| "El sistema debe ser mantenible" | "Ciclomática < 10; cobertura > 80%; 0 ciclos arquitectura; lead time < 1 día" |

> **Regla SMART para RNF**: Specific, Measurable, Achievable, Relevant, Time-boxed (contexto de carga/entorno).

## Especificación de RF: de vago a testeable (plantilla)

| Mal RF (vago) | Bien RF (testeable - Gherkin) |
|---------------|-------------------------------|
| "El sistema debe permitir crear facturas" | **Dado** un comerciante autenticado **Cuando** envía POST /invoices con lines[] válidos **Entonces** retorna 201 con invoiceId y totales calculados |
| "El sistema debe calcular impuestos" | **Dado** línea producto 100€ + IVA 21% **Cuando** calcula **Entonces** total = 121.00€ (redondeo 2 decimales, banker's rounding) |
| "El sistema debe enviar facturas" | **Dado** factura en estado EMITIDA **Cuando** evento OrderPaid **Entonces** email con PDF adjunto a cliente en < 30s |

## Clasificación práctica para priorización (MoSCoW + RNF)

| Categoría | RF | RNF |
|-----------|-----|-----|
| **Must** | Core business flow (crear factura, cobrar) | Seguridad crítica (authZ, PCI), Disponibilidad > 99.9% |
| **Should** | Features diferenciadores (plantillas, conciliación) | Rendimiento P95<200ms, Accesibilidad WCAG AA |
| **Could** | Nice-to-have (plantillas premium, analytics) | Multi-idioma, temas oscuros, offline-first |
| **Won't** | Fuera de scope esta release | Multi-región active-active, blockchain audit trail |

## Trazabilidad RF ↔ RNF (matriz)

| RF ID | Descripción RF | RNF Afectados | SLO / Umbral |
|-------|----------------|---------------|--------------|
| RF-001 | Crear factura | Rendimiento, Usabilidad, Seguridad | P95<500ms, SUS>80, AuthZ RBAC |
| RF-002 | Conciliación bancaria | Rendimiento, Fiabilidad, Mantenibilidad | Throughput 1k/min, 99.9% uptime, Cobertura>80% |
| RF-003 | Envío factura email | Rendimiento, Fiabilidad, Seguridad | P99<30s, 99.9% entrega, DKIM/SPF/DMARC |
| RF-004 | Conciliación automática | Rendimiento, Precisión | 99.5% match rate, <1% falsos positivos |

## Visualización: pirámide de requisitos

```mermaid
flowchart TB
    subgraph Negocio[Objetivos de Negocio]
        OBJ[Objetivos estratégicos\nROI, Mercado, Cumplimiento]
    end
    
    subgraph Stakeholders[Stakeholders]
        SH[Stakeholders\nUsuarios, Negocio, Reguladores, Ops]
    end
    
    subgraph Requisitos[Especificación de Requisitos]
        direction TB
        RF[Requisitos Funcionales\n¿Qué hace?\nCasos de uso, Reglas, Flujos]
        RNF[Requisitos No Funcionales\n¿Cómo de bien?\nISO 25010: Perf, Seg, Usab, Fiab, Mant, Port, Comp]
    end
    
    subgraph Arquitectura[Arquitectura y Diseño]
        ARQ[Decisiones Arquitectónicas\nPatrones, Tecnologías, Trade-offs\nFitness Functions para RNF]
    end
    
    subgraph Validación[Validación]
        VRF[Tests Funcionales\nUnit, Integración, E2E\nContract, BDD]
        VRNF[Tests No Funcionales\nLoad, Stress, Security, Chaos\nAccessibility, Perf Benchmarks]
    end
    
    OBJ --> RF
    OBJ --> RNF
    SH --> RF
    SH --> RNF
    RF --> ARQ
    RNF --> ARQ
    ARQ --> VRF
    ARQ --> VRNF
    VRF -.->|Valida| RF
    VRNF -.->|Valida| RNF
    
    style RF fill:#e3f2fd,stroke:#1565c0
    style RNF fill:#fff3e0,stroke:#ef6c00
    style ARQ fill:#f3e5f5,stroke:#7b1fa2
```

## Trade-offs entre RF y RNF

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Priorizar RF sobre RNF** | Valor temprano, feedback rápido | Deuda técnica RNF (seguridad, perf, deuda arquitectónica) |
| **Priorizar RNF sobre RF** | Base sólida, escalable, segura | Time-to-market lento, riesgo de "over-engineering" |
| **RNF como "afterthought"** | Velocidad inicial | Deuda técnica cara, refactor mayor, incidentes producción |
| **RNF como "constraints upfront"** | Arquitectura coherente, menos rework | Análisis-parálisis, rigidez, YAGNI violation |
| **RNF genéricos ("rápido, seguro")** | Fácil de escribir | Intestable, no accionable, falso sentido de seguridad |
| **RNF medibles (SLOs)** | Testable, gobernables, priorizables | Requieren instrumentación, baseline, inversión tooling |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **RNF = "requisitos técnicos"** | RNF = *atributos de calidad del sistema*. Algunos son técnicos (perf), otros de negocio (usabilidad, compliance). |
| **RF = "lo que ve el usuario", RNF = "lo que no ve"** | Falso. Usuario ve efectos de RNF (velocidad, errores, usabilidad). RF también incluye backend invisible (batch, APIs). |
| **RNF = restricciones** | Restricciones = límites duros (tecnología, presupuesto, ley). RNF = *atributos de calidad* con umbrales medibles. |
| **"No funcionales" = menos importantes** | Falso. Fallo RNF (seguridad, disponibilidad, usabilidad) suele ser **catastrófico** para el negocio. |
| **RNF = solo para arquitectos** | Falso. RNF afectan decisiones de *todo el equipo*: devs (ciclomática), QA (load testing), UX (usabilidad), DevOps (observabilidad). |
| **RNF se definen al final** | Falso. RNF **condicionan arquitectura** y deben definirse *temprano* (aunque se refinen). |

## Ejemplo: requisitos para módulo de conciliación bancaria

**Contexto**: Módulo que importa extractos bancarios (CSV/MT940/API PSD2) y concilia contra facturas pendientes.

### Requisitos funcionales (RF)

| ID | Descripción | Prioridad | Test案例 |
|----|-------------|-----------|----------|
| RF-CONC-001 | Importar extracto CSV/MT940/JSON (PSD2) | Must | Dado archivo válido → 100% líneas parseadas |
| RF-CONC-002 | Conciliar automáticamente por importe + fecha + concepto (±2 días, ±0.01€) | Must | 99.5% match rate en dataset real |
| RF-CONC-003 | Sugerir match manual para no conciliados (fuzzy match importe/concepto) | Should | Usuario acepta ≥ 80% sugerencias |
| RF-CONC-004 | Crear asiento contable automático al conciliar | Must | Asiento balanceado, cuentas correctas |
| RF-CONC-005 | Exportar informe conciliación (PDF/Excel) con discrepancias | Could | Genera en < 5s para 10k líneas |

### Requisitos no funcionales (RNF)

| ID | Atributo | SLO / Umbral | Verificación |
|----|----------|--------------|--------------|
| RNF-CONC-001 | Rendimiento | Importar 10k líneas < 30s; Conciliar 10k < 60s | Load test JMeter/Gatling |
| RNF-CONC-002 | Fiabilidad | 99.9% uptime servicio; 0 pérdida datos | Chaos testing, Chaos Mesh |
| RNF-CONC-003 | Seguridad | Cifrado AES-256 en reposo; TLS 1.3 en tránsito; Secrets en Vault | SAST/DAST, Pen-test |
| RNF-CONC-004 | Mantenibilidad | Ciclomática < 10; Cobertura > 85%; 0 ciclos arquitectura | SonarQube, ArchUnit |
| RNF-CONC-005 | Usabilidad | Usuario concilia 100 facturas < 10 min | Usability test 5 usuarios |

## Idea clave

**Los requisitos funcionales dicen *qué* construimos; los no funcionales dictan *cómo* debe comportarse el sistema en producción.** Separarlos artificialmente es un error: cada decisión funcional tiene implicaciones no funcionales, y cada atributo de calidad constriñe la solución funcional. La ingeniería de requisitos excelente **escribe RF testeables y RNF medibles**, y mantiene **trazabilidad bidireccional** entre ambos durante todo el ciclo de vida.

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[Problema, necesidad y oportunidad]]
- [[Stakeholders y usuarios]]
- [[Atributos de calidad y restricciones]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[ISO/IEC 25010 - Calidad de sistemas y software]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]