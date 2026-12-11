---
tipo: principle
ambitos:
  - fundamentos
  - arquitectura
  - diseño
  - gestion
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Brooks 1986 - No Silver Bullet]]"
  - "[[ISO/IEC 12207 - Ciclo de vida del software]]"
  - "[[Curtis 1988 - Complexity Metrics]]"
  - "[[McCabe 1976 - A Complexity Measure]]"
---

# Complejidad y gestión de la complejidad

La **complejidad** es la propiedad de un sistema que hace difícil su comprensión, modificación, prueba y evolución. La **gestión de la complejidad** es el conjunto deliberado de decisiones arquitectónicas, prácticas de ingeniería y procesos organizativos que mantienen la complejidad dentro de límites manejables durante todo el ciclo de vida.

La idea central es que **la complejidad no se elimina, se gestiona**. Todo sistema real tiene complejidad inherente (el problema es difícil) y complejidad accidental (la solución añade dificultad). La ingeniería de software consiste en minimizar la accidental y estructurar la inherente para que quepa en la cabeza de los desarrolladores.

## Enunciado

> **Principio**: La complejidad del software debe ser medida, visualizada, acotada y reducida activamente mediante abstracción, modularidad, automatización y gobernanza continua; si la complejidad supera la capacidad cognitiva del equipo, el sistema se vuelve incontrolable, frágil e inmanejable.

## Razón

La complejidad es el **enemigo principal** de la ingeniería de software (Brooks, 1986). Crece exponencialmente con el tamaño y la interconexión:

| Métrica | Crecimiento típico | Consecuencia si no se gestiona |
|---------|-------------------|--------------------------------|
| **Líneas de código (LOC)** | Lineal | Mayor superficie de defectos, más tiempo de lectura |
| **Número de módulos/componentes** | Lineal | Más interfaces, más acoplamiento potencial |
| **Interconexiones (edges en grafo de dependencias)** | Cuadrático (O(n²)) | Efecto dominó en cambios, testing exponencial |
| **Estados posibles** | Exponencial | Imposibilidad de testing exhaustivo, bugs emergentes |
| **Carga cognitiva** | Superlineal | Desarrolladores no caben en la cabeza el sistema |

> **Ley de Brooks**: *"Adding manpower to a late software project makes it later."* La comunicación crece O(n²); la complejidad de coordinación supera el valor añadido.

## Tipos de complejidad

### 1. Complejidad inherente (esencial)

Proviene del **dominio del problema**: reglas de negocio intrincadas, regulaciones, requisitos de concurrencia, consistencia distribuida, latencia, seguridad. **No se puede eliminar**, solo se puede estructurar.

> *Ejemplo*: Un motor de pricing con 500 reglas de descuento interdependientes, validaciones regulatorias por país, y consistencia transaccional. La complejidad *es* el dominio.

### 2. Complejidad accidental (artificial)

Introducida por la **solución**: malas abstracciones, acoplamiento innecesario, duplicación, frameworks innecesarios, deuda técnica, falta de automatización, documentación obsoleta. **Se puede y debe reducir**.

> *Ejemplo*: Usar 3 frameworks ORM distintos en el mismo proyecto; duplicar lógica de validación en frontend, backend y BD; acoplar lógica de negocio a esquema de BD.

### 3. Complejidad organizativa

Proviene de **cómo se estructura el trabajo**: equipos mal alineados con la arquitectura (Conway's Law), handoffs excesivos, propiedad difusa, prioridades contradictorias, falta de *ownership* claro.

> *Ejemplo*: 5 equipos tocando el mismo monolito sin *bounded contexts* claros; cada cambio requiere coordinación entre 3 equipos.

## Medición de la complejidad

### Métricas de código (estructurales)

| Métrica | Qué mide | Umbral de alerta típico | Herramientas |
|---------|----------|-------------------------|--------------|
| **Ciclomática (McCabe)** | Rutas de control independientes en una función | > 10 (riesgo), > 20 (crítico) | SonarQube, CodeClimate, `lizard`, `radon` |
| **Cognitiva** | Anidamiento, recursión, saltos, *switches* | > 15 (riesgo), > 30 (crítico) | SonarQube, `complexity` |
| **Acoplamiento aferente (Ca)** | Cuántos módulos dependen de este | > 20 (alto) | `jdepend`, `depcheck`, `madge` |
| **Acoplamiento eferente (Ce)** | De cuántos módulos depende este | > 20 (alto) |同上 |
| **Inestabilidad (I = Ce / (Ca + Ce))** | Facilidad de cambio (0=estable, 1=inestable) | > 0.8 (inestable) |同上 |
| **Distancia de la secuencia principal (D)** | Equilibrio abstracto/inestable | Lejos de la diagonal = zona de dolor/zona inútil |同上 |
| **Profundidad de herencia (DIT)** | Niveles en jerarquía de herencia | > 5 (profunda) |同上 |
| **Número de hijos (NOC)** | Subclases directas | > 10 (muchas) |同上 |

### Métricas de arquitectura (sistémicas)

| Métrica | Qué mide | Umbral de alerta |
|---------|----------|------------------|
| **Ciclos de dependencia** | Dependencias circulares entre módulos | > 0 (cualquier ciclo es deuda) |
| **Módulos en ciclo** | % de módulos atrapados en ciclos | > 0% |
| **Propagación de cambios** | Promedio de módulos afectados por cambio en uno | > 30% del sistema |
| **Cohesión modular (LCOM)** | Qué tan unidas están las operaciones de un módulo | LCOM4 > 1 (múltiples responsabilidades) |
| **Superficie de API pública** | % de tipos/métodos públicos vs totales | > 50% (fuga de encapsulamiento) |

### Métricas de proceso (dinámicas)

| Métrica | Qué mide | Umbral de alerta |
|---------|----------|------------------|
| **Lead time de cambio** | Tiempo desde commit a producción | > 1 día (riesgo), > 1 semana (crítico) |
| **Frecuencia de despliegue** | Deployments/día | < 1/semana (bajo) |
| **Tasa de fallos de cambio** | % de deployments que causan incidente | > 15% (alto) |
| **Tiempo de recuperación (MTTR)** | Tiempo para restaurar servicio | > 1 hora (alto) |
| **Deuda técnica (estimada)** | Tiempo para pagar deuda conocida | > 20% capacidad del equipo |

## Estrategias de gestión de la complejidad

### 1. Reducir complejidad accidental (eliminar)

| Práctica | Cómo reduce complejidad |
|----------|-------------------------|
| **Estándares de código + linters** | Elimina variabilidad sintáctica, fuerza consistencia |
| **Eliminar código muerto / *dead code*** | Reduce superficie de lectura y mantenimiento |
| **Consolidar duplicación (DRY)** | Una sola fuente de verdad, un solo lugar para cambiar |
| **Eliminar frameworks/herramientas innecesarias** | Reduce superficie de aprendizaje, dependencias, superficie de ataque |
| **Automatizar tareas repetitivas** | Elimina variabilidad humana, errores manuales, carga cognitiva |
| **Eliminar *feature flags* obsoletos** | Código muerto condicional; limpieza periódica obligatoria |

### 2. Estructurar complejidad inherente (organizar)

| Estrategia | Cómo ayuda |
|------------|------------|
| **Abstracción + Modularidad + SoC** | Aísla responsabilidad, oculta detalles, define contratos (ver principio anterior) |
| **Bounded Contexts (DDD)** | Alinea arquitectura con dominio, reduce acoplamiento semántico |
| **Arquitectura por capas / Hexagonal / Clean** | Separa *qué* (dominio) de *cómo* (infra), invierte dependencias |
| **Patrones de diseño canónicos** | Vocabulario compartido, soluciones probadas, reducen sorpresa |
| **Arquitectura basada en eventos / CQRS** | Desacopla temporalmente, separa lectura/escritura, auditoría natural |
| **APIs versionadas + contratos** | Evolución independiente, *consumer-driven contracts* |
| **Feature toggles bien gobernados** | Despliegue desacoplado de liberación, *canary*, *rollback* instantáneo |

### 3. Medir y gobernar continuamente (gobernar)

| Práctica | Frecuencia | Herramientas típicas |
|----------|------------|----------------------|
| **Quality Gates en CI** | Cada PR | SonarQube, CodeClimate, `lizard`, `detekt`, `golangci-lint` |
| **Análisis de dependencias (ciclos, acoplamiento)** | Cada build / nightly | `madge`, `depcheck`, `jdepend`, `structure101`, `ndepend` |
| **Dashboards de métricas arquitectónicas** | Continuo | Structure101, NDepend, SonarQube, `madge` + Grafana |
| **Revisiones de arquitectura (ADR reviews)** | Por decisión significativa | ADR log, *Architecture Review Board* |
| **Revisión de deuda técnica** | Sprint / quincenal | *Tech Debt Registry*, *Boy Scout Rule* |
| **Métricas DORA / SPACE** | Continuo / sprint | *Four Keys*, *DX*, *GitHub Insights*, *GitLab Value Stream* |

### 4. Gestionar complejidad organizativa (alinear)

| Palanca | Acción |
|---------|--------|
| **Arquitectura ↔ Organización (Conway)** | Diseñar *bounded contexts* para que un equipo = un contexto; *Inverse Conway Maneuver* |
| **Ownership claro** | Un equipo = un *bounded context* = *ownership* end-to-end (código, BD, despliegue, on-call) |
| **Plataforma interna (Internal Developer Platform)** | Abstraer infra común (CI/CD, observabilidad, secretos, plantillas) → equipo de plataforma habilita a equipos de producto |
| **Cognitive load management** | Limitar *cognitive load* por equipo (< 7±2 servicios, < 3 *bounded contexts*) |
| **Documentación viva** | *Architecture Decision Records (ADR)*, *Runbooks*, *On-call guides* versionados con código |

## Métricas clave para dashboards

```mermaid
flowchart LR
    subgraph Código[Métricas de Código]
        CC[Ciclomática\n>10 ⚠️ >20 🔴]
        Cog[Cognitiva\n>15 ⚠️ >30 🔴]
        Ca[Ca (Aferente)\n>20 ⚠️]
        Ce[Ce (Eferente)\n>20 ⚠️]
        I[Inestabilidad\n>0.8 🔴]
        Cycles[Ciclos de dep.\n>0 🔴]
    end
    
    subgraph Arquitectura[Arquitectura]
        Prop[Propagación cambios\n>30% ⚠️]
        API[Superficie API pública\n>50% ⚠️]
        CyclesA[Ciclos arquitectura\n>0 🔴]
        Coh[Cohesión LCOM4\n>1 ⚠️]
    end
    
    subgraph Proceso[Proceso / DORA]
        LT[Lead Time\n>1d ⚠️ >1w 🔴]
        FD[Freq Deploy\n<1/sem ⚠️]
        CFR[Change Fail Rate\n>15% ⚠️]
        MTTR[MTTR\n>1h ⚠️]
        Debt[Deuda técnica\n>20% cap 🔴]
    end
    
    subgraph Org[Organización]
        Load[Carga cognitiva/equipo\n>7 servicios ⚠️]
        Ownership[Ownership difuso 🔴]
        Handoffs[Handoffs/change\n>2 ⚠️]
    end
```

## Trade-offs en la gestión de complejidad

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Medir todo (muchas métricas)** | Visibilidad completa | Ruido, *alert fatigue*, mantenimiento de tooling, *gaming* de métricas |
| **Pocas métricas clave (North Star)** | Foco, accionabilidad | Puntos ciegos, *gaming* de la métrica elegida |
| **Quality Gates estrictos en CI** | Previene regresiones, fuerza calidad | *False positives*, fricción en PRs, *workarounds* |
| **Quality Gates permisivos + revisión posterior** | Flujo rápido, menos fricción | Deuda técnica se acumula, revisión manual costosa |
| **Refactor continuo (Boy Scout)** | Deuda baja sostenida | Tiempo en cada PR, riesgo de *scope creep* |
| **Refactor dedicado (sprints de deuda)** | Foco, cambios grandes | Deuda se acumula entre sprints, *big bang* risk |
| **Arquitectura emergente (evolutiva)** | Adapta a realidad, *YAGNI* | Riesgo de *architectural drift*, deuda arquitectónica |
| **Arquitectura upfront (planificada)** | Visión coherente, menos *rework* | *Over-engineering*, rigidez, *analysis paralysis* |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Complejidad = líneas de código** | LOC es proxy pobre; 10k LOC bien estructurados < 5k LOC espagueti. Métricas estructurales > LOC. |
| **Complejidad = difícil de entender** | La complejidad es *propiedad del sistema*; la dificultad de entender es *carga cognitiva* del observador. Relacionadas pero distintas. |
| **Simplicidad = poca funcionalidad** | *Simple ≠ simplista*. Un sistema simple hace cosas complejas con partes simples y composables. *Simple is hard*. |
| **Métricas = calidad** | Métricas son *indicadores*, no veredicto. Un código con CC=5 puede ser incomprensible; otro con CC=20 puede ser legible si es *switch* sobre tipo algebraico. |
| **Gestión de complejidad = burocracia** | Buena gobernanza *reduce* fricción (gates automatizados, plantillas, *defaults* sensatos). Mala gobernanza añade residuo. |
| **Arquitectura simple = monolito** | Monolito bien modularizado puede ser más simple que microservicios mal cortados. Simplicidad = *baja complejidad accidental*, no *pocos procesos*. |

## Ejemplo: reducir complejidad en un sistema legado

**Contexto**: Monolito Java/Spring de 12 años, 500k LOC, 12 equipos, 3 meses lead time, 40% change fail rate, 0 deployments/día, 15 ciclos de dependencia, 40% código duplicado.

**Diagnóstico** (herramientas: SonarQube, Structure101, `madge`, *dependency analysis*):
- 23 ciclos de dependencia entre módulos
- 40% código duplicado (validaciones, DTOs, utilidades)
- 12 módulos con Ce > 30 (acoplados a todo)
- 0 tests de integración, 12% cobertura unitaria
- 0 deployments automatizados, deploy manual + checklist de 50 pasos

**Plan de reducción (18 meses, iterativo)**:

| Fase | Acción | Métrica objetivo | Resultado a 18 meses |
|------|--------|------------------|----------------------|
| **1. Estabilizar (0-3m)** | CI obligatorio, *quality gates* (CC<20, 0 ciclos nuevos), tests de humo | 0 ciclos nuevos, CC<20 en código nuevo | 0 ciclos nuevos, CI verde |
| **2. Desenredar (3-9m)** | Romper ciclos (extraer shared kernel, invertir deps), extraer shared libs, *strangler fig* | 0 ciclos, Ca/Ce < 15 | 0 ciclos, acoplamiento < 15 |
| **3. Desduplicar (6-12m)** | Extraer shared kernels (validación, DTOs, money, dates), *feature toggle* para migración | Duplicación < 5% | Duplicación < 3% |
| **4. Modularizar (9-15m)** | Extraer *bounded contexts* como módulos Gradle/Maven, *internal* visibility, *archunit* tests | 0 ciclos arquitectura, módulos < 20 | 5 *bounded contexts* modulares |
| **5. Automatizar (12-18m)** | Pipeline CI/CD completo, *quality gates* (CC<10, cov>80%, 0 ciclos), *canary deploy* | Lead time < 1h, CFR < 5%, deploy/día | 10+ deploy/día, CFR < 2% |

**Resultados a 18 meses**:
- Lead time: 3 meses → 45 min
- Change fail rate: 40% → 1.8%
- Deployments: 0/día → 12/día
- Ciclos de dependencia: 15 → 0
- Duplicación: 40% → 2%
- Equipos: 12 equipos en monolito → 5 equipos en 5 *bounded contexts* + 1 equipo plataforma
- On-call: 1 rotación de 12 → 5 rotaciones de 3-4 por contexto

**Clave del éxito**: *Incremental*, *medible*, *reversible* (feature toggles), *ownership* claro por contexto, equipo plataforma habilitando (CI/CD, observabilidad, plantillas).

## Idea clave

**La complejidad es el costo oculto de cada decisión de ingeniería.** No se ve en el *commit* de hoy, se paga en los *cambios de mañana*: más tiempo para entender, más riesgo de romper, más coordinación, más difícil testear, más lento para deployar. Gestionar la complejidad no es "hacer las cosas bonitas"; es **proteger la capacidad de cambio del sistema** —que es el único valor sostenible del software a largo plazo. Medir, estructurar, automatizar y gobernar la complejidad es la única forma de mantener la velocidad de entrega a medida que el sistema y la organización crecen.

## Enlaces

- [[MOC - Fundamentos]]
- [[Software e Ingeniería del Software]]
- [[Ciclo de vida y proceso de desarrollo]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[Cohesión y acoplamiento]]
- [[Legibilidad y mantenibilidad del código]]
- [[Deuda técnica]]
- [[Refactorización]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Decisiones arquitectónicas y ADR]]
- [[Métricas de calidad y DORA]]
- [[Atributos de calidad y restricciones]]
- [[Priorización y trazabilidad]]