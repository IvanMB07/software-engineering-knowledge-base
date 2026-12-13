---
tipo: concept
ambitos:
  - requisitos
  - fundamentos
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
---


# Problema, necesidad y oportunidad

El **problema** es una situación insatisfactoria que alguien quiere cambiar. La **necesidad** es la capacidad o condición que permitiría resolver ese problema. La **oportunidad** es la posibilidad de crear valor abordando esa necesidad con una solución de software.

La idea central es que **todo proyecto de software nace de un problema real**, no de una tecnología o una idea abstracta. Entender el problema, la necesidad y la oportunidad *antes* de proponer soluciones es el primer acto de ingeniería: evita construir lo incorrecto, alinea expectativas y define el criterio de éxito.

## Qué entendemos por problema, necesidad y oportunidad

### Problema

Situación actual indeseable que causa dolor, coste, riesgo o insatisfacción a uno o más stakeholders.

| Característica | Descripción |
|----------------|-------------|
| **Actual** | Existe *hoy*, no es hipotético |
| **Cuantificable** | Coste, tiempo, error rate, frustración medibles |
| **Atribuible** | Afecta a alguien concreto (persona, rol, organización) |
| **Resoluble** | Existe al menos una forma factible de mejorarlo |

> **Ejemplo**: "El proceso de facturación manual tarda 4 horas/día, genera 15% de errores en IVA, y requiere 2 personas a tiempo completo."

### Necesidad

Capacidad, función o condición que, si se satisface, resuelve (total o parcialmente) el problema.

| Característica | Descripción |
|----------------|-------------|
| **Independiente de solución** | No dice *cómo* (no "necesitamos una app móvil") |
| **Centrada en el stakeholder** | Expresa *qué* se logra para quién |
| **Verificable** | Se puede confirmar si se cumple |

> **Ejemplo**: "El departamento financiero necesita generar facturas fiscales válidas en < 5 min/factura, con 0% errores de IVA, sin intervención manual."

### Oportunidad

Posibilidad de crear valor nuevo (no solo resolver dolor) aprovechando tecnología, mercado, datos o cambio regulatorio.

| Dimensión | Pregunta clave |
|-----------|----------------|
| **Mercado** | ¿Hay demanda no cubierta? ¿Nuevo segmento? |
| **Tecnología** | ¿Nueva tech habilita lo que antes era imposible/costoso? |
| **Datos** | ¿Datos internos/externos combinables crean nuevo valor? |
| **Regulación** | ¿Nueva ley obliga/permite nuevo servicio? |

> **Ejemplo**: "La nueva normativa PSD2 obliga a los bancos a abrir APIs de pago → oportunidad para crear un agregador de pagos multi-banco para e-commerce."

## Diferencias clave

| Concepto | Foco | Pregunta | Ejemplo |
|----------|------|----------|---------|
| **Problema** | Dolor actual | ¿Qué duele *hoy*? | "Facturación manual lenta y con errores" |
| **Necesidad** | Capacidad requerida | ¿Qué capacidad resolvería el dolor? | "Facturar en <5 min con 0% errores" |
| **Oportunidad** | Valor potencial | ¿Qué *nuevo* valor podemos crear? | "Plataforma facturación multi-canal para PYMEs" |
| **Solución** | Cómo | ¿Qué software construimos? | "SaaS facturación con API PSD2" |

> **Regla de oro**: Nunca saltes a la **solución** sin haber validado **problema → necesidad → oportunidad**. La mayoría de proyectos fallidos resuelven bien el *cómo* para el *qué* equivocado.

## Clasificación de problemas (taxonomía práctica)

| Tipo | Descripción | Ejemplo | Enfoque de descubrimiento |
|------|-------------|---------|---------------------------|
| **Operativo** | Ineficiencia, error, coste en proceso actual | Facturación manual 4h/día | Observación, time-motion, métricas operativas |
| **Estratégico** | Amenaza competitiva, oportunidad de mercado | Competidor lanza app facturación | Análisis competitivo, tendencias mercado |
| **Regulatorio** | Nueva ley, norma, estándar obligatorio | PSD2, GDPR, factura electrónica obligatoria | Análisis normativo, compliance gap |
| **Tecnológico** | Deuda tech, obsolescencia, escalabilidad | Monolito no escala, stack legacy | Auditoría técnica, métricas DORA |
| **Experiencia** | Frustración usuario, abandono, NPS bajo | Usuarios abandonan checkout | Analytics, entrevistas, usability testing |

## Técnicas de descubrimiento y validación

| Técnica | Qué aporta | Cuándo usar |
|---------|------------|-------------|
| **Entrevistas semiestructuradas** | Contexto, lenguaje, matices, "por qué" | Inicio, stakeholders clave |
| **Observación etnográfica / Shadowing** | Realidad vs discurso, workarounds invisibles | Procesos operativos complejos |
| **Análisis de datos / métricas** | Cuantificación objetiva, patrones | Sistemas existentes con logs |
| **Talleres colaborativos (Event Storming, Impact Mapping)** | Consenso, visión compartida, descubrimiento colectivo | Inicio proyecto, alineación |
| **Análisis competitivo / benchmark** | Referencias, gaps, oportunidades | Oportunidad estratégica |
| **Prototipado / MVP / Wizard of Oz** | Validación temprana, feedback real | Validación necesidad/solución |

## Criterios de un problema bien definido (checklist)

| Criterio | Pregunta de validación |
|----------|------------------------|
| **Específico** | ¿Se entiende *qué* falla, *dónde*, *cuándo*, *cuánto*? |
| **Atribuible** | ¿Se sabe *quién* lo sufre (rol, persona, departamento)? |
| **Cuantificable** | ¿Hay métrica base (coste, tiempo, errores, NPS)? |
| **Valioso** | ¿Resolverlo genera ROI claro (ahorro, ingreso, riesgo)? |
| **Factible** | ¿Existe tecnología/recurso/tiempo para abordarlo? |
| **Priorizable** | ¿Se puede comparar con otros problemas (ICE, WSJF)? |

## Visualización: del problema a la oportunidad

```mermaid
flowchart LR
    subgraph Descubrimiento[Espacio del Problema]
        P[Problema\nDolor actual\nCuantificado]
        N[Necesidad\nCapacidad requerida\nIndependiente de solución]
    end
    
    subgraph Oportunidad[Espacio de la Oportunidad]
        O[Oportunidad\nValor nuevo\nMercado/Tech/Data/Reg]
    end
    
    subgraph Solución[Espacio de la Solución]
        S[Solución\nSoftware + Proceso\nValidado vs Necesidad]
    end
    
    P -->|define| N
    N -->|habilita| O
    O -->|informa| S
    S -.->|valida vs| N
    
    style P fill:#ffcdd2,stroke:#c62828
    style N fill:#fff3e0,stroke:#ef6c00
    style O fill:#e8f5e9,stroke:#2e7d32
    style S fill:#e3f2fd,stroke:#1565c0
```

## Trade-offs en la definición del problema

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Problema muy amplio** | Cubre más casos, mayor mercado | Difícil de resolver, solución genérica, scope creep |
| **Problema muy estrecho** | Foco, MVP rápido, validación clara | Mercado pequeño, pivote posterior necesario |
| **Enfocarse solo en dolor** | Resuelve lo urgente, buy-in fácil | Pierde oportunidades de innovación (oportunidad) |
| **Enfocarse solo en oportunidad** | Innovación, diferenciación | Riesgo de "solución buscando problema", adopción baja |
| **Validar con pocos stakeholders** | Rápido, barato | Sesgo, necesidades no representadas |
| **Validar con muchos stakeholders** | Representativo, consenso | Lento, análisis-parálisis, consenso falso |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Problema = "no tenemos X software"** | Eso es *ausencia de solución*, no problema. El problema es *qué* falla sin ese software. |
| **Necesidad = "necesitamos una app"** | Eso es *solución propuesta*. La necesidad es *qué capacidad* falta (ej: "acceder a pedidos en movilidad"). |
| **Oportunidad = "usar IA/blockchain/cloud"** | Eso es *tecnología habilitadora*. La oportunidad es *qué valor nuevo* permite esa tech. |
| **Validar = preguntar "¿te gustaría X?"** | Preguntar por *solución* sesga. Validar = confirmar *problema/necesidad* con evidencia. |
| **Problema = requisito** | Problema = *por qué*. Requisito = *qué* (especificación de la solución). |

## Ejemplo: plataforma de facturación para PYMEs

**Problema validado** (entrevistas 30 PYMEs + análisis mercado):
- 78% facturan en Excel/Word → 3-5h/mes, 22% errores IVA, sanciones media €1,200/año
- 65% pierden facturas enviadas por email → reenvíos, disputas, cobro retrasado
- 0% integran con asesoría fiscal → exportación manual CSV, errores, retraso trimestral

**Necesidad**:
- Emitir facturas fiscales válidas en < 2 min
- Envío automático + tracking apertura/pago
- Conexión directa con asesoría (API/exportación estructurada)

**Oportunidad**:
- PSD2 + factura electrónica obligatoria 2025 (España) → mercado 3M PYMEs sin solución integrada
- Datos bancarios (PSD2) + facturación → conciliación automática, scoring crédito, factoring
- Marketplace de plantillas sectoriales + asesoría integrada → ecosistema

**Solución validada (MVP)**:
- SaaS facturación + portal cliente + API asesoría
- Integración bancaria (PSD2) para conciliación
- Plantillas sectoriales + cálculo impuestos automático

## Idea clave

**La ingeniería de software empieza antes del primer requisito: empieza entendiendo el problema, la necesidad y la oportunidad.** Un requisito bien escrito para la solución equivocada es ingeniería desperdiciada. El tiempo invertido en descubrir, cuantificar y validar el problema —con stakeholders reales, datos reales, criterios reales— es la inversión de mayor ROI en todo el ciclo de vida.

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[Stakeholders y usuarios]]
- [[Requisitos funcionales y no funcionales]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Priorización y trazabilidad]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
