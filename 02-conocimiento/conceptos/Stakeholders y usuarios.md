---
tipo: concept
ambitos:
  - requisitos
  - gestion
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
---


# Stakeholders y usuarios

Un **stakeholder** es cualquier individuo, grupo u organización que afecta o es afectado por el sistema de software. El **usuario** es el stakeholder que interactúa directamente con el sistema para alcanzar sus objetivos.

La idea central es que **el software no se construye "para el usuario" en abstracto, sino para un ecosistema de stakeholders con objetivos, incentivos y poder distintos**. Identificar, entender y gestionar a todos los stakeholders —no solo al usuario final— es condición necesaria para que el software resuelva el problema correcto y sea adoptado.

## Qué entendemos por stakeholder y usuario

### Stakeholder (parte interesada)

Cualquier persona, grupo u organización que:

| Criterio | Descripción |
|----------|-------------|
| **Afecta al sistema** | Define requisitos, aprueba presupuesto, decide arquitectura, regula, mantiene |
| **Es afectado por el sistema** | Lo usa, lo opera, lo soporta, lo audita, compite con él, depende de sus datos |

> **Definición IEEE 1074**: "Individuo, grupo u organización que afecta o es afectado por el sistema."

### Usuario

Subconjunto de stakeholders que **interactúa directamente** con la interfaz del sistema para alcanzar sus objetivos.

| Distinción | Stakeholder | Usuario |
|------------|-------------|---------|
| **Interacción** | Directa o indirecta | Siempre directa (UI, API, CLI) |
| **Objetivo** | Múltiples (negocio, regulación, técnica) | Tareas concretas (jobs-to-be-done) |
| **Ejemplos** | Cliente, regulador, inversor, ops, seguridad, marketing | Operador, cliente final, admin, analista |

> **Regla**: Todo usuario es stakeholder. No todo stakeholder es usuario.

## Clasificación de stakeholders (matriz poder-interés)

### Tipología por rol

| Categoría | Stakeholders típicos | Objetivos principales | Artefactos que consumen |
|-----------|---------------------|----------------------|-------------------------|
| **Patrocinadores / Dueños de negocio** | Product Owner, Business Sponsor, CXO | ROI, time-to-market, alineación estratégica | Business Case, Roadmap, Métricas de valor |
| **Usuarios finales** | Operadores, clientes, ciudadanos, empleados | Eficiencia, usabilidad, productividad | UI, Manuales, Training, Soporte |
| **Equipo de desarrollo** | Devs, QA, Architects, DevOps, UX | Calidad técnica, mantenibilidad, flujo | Código, ADR, Tests, CI/CD, Docs técnicas |
| **Operaciones / Infra** | SRE, SysAdmin, Platform Team | Disponibilidad, latencia, coste, seguridad | Runbooks, Alertas, Dashboards, IaC |
| **Seguridad / Cumplimiento** | CISO, DPO, Auditores, Legal | Confidencialidad, integridad, GDPR, PCI, ISO | Políticas, Auditorías, Reportes, DPIA |
| **Soporte / Atención al cliente** | Helpdesk, CSM, Success | Resolución rápida, escalado claro | Runbooks, Base conocimiento, Logs |
| **Marketing / Ventas** | PMM, Sales Engineers, Growth | Adopción, conversión, expansión | Demo, Landing, Casos de uso, API docs |
| **Reguladores / Auditores** | Banco central, Hacienda, Certificadores | Cumplimiento normativo, evidencia | Certificados, Auditorías, Trazabilidad |
| **Mantenimiento / Evolución** | Equipo futuro, Contractors | Comprensibilidad, testabilidad, deuda baja | ADR, Docs arquitectura, Tests, Código limpio |

### Stakeholders ocultos (frecuentemente olvidados)

| Stakeholder | Por qué importa | Riesgo si se ignora |
|-------------|-----------------|---------------------|
| **Futuro equipo de mantenimiento** | Hereda código, deuda, decisiones | Coste de cambio exponencial, rotación |
| **API consumers / Integradores** | Dependencia de contratos, versionado | Breaking changes, churn de partners |
| **Equipo de datos / BI / Analytics** | Esquemas, eventos, calidad dato | Decisiones erróneas, data debt |
| **Equipo de seguridad ofensiva (Red Team)** | Superficie de ataque, threat modeling | Vulnerabilidades no detectadas |
| **Cliente del cliente (B2B2C)** | Usuario real del cliente de tu cliente | Requisitos mal traducidos, UX rota |
| **Comunidad open source / proveedores** | Dependencias, licencias, roadmap | Vulnerabilidades, breaking changes, lock-in |

## Identificación y análisis de stakeholders

### Técnicas de identificación

| Técnica | Descripción | Cuándo usar |
|---------|-------------|-------------|
| **Brainstorming + Checklist** | Lista inicial con checklist de categorías | Inicio proyecto |
| **Análisis de documentación** | Contratos, organigramas, RFPs, leyes | Inicio, proyectos contractuales |
| **Entrevistas en cascada** | "¿Quién más debería hablar?" | Stakeholders iniciales conocidos |
| **Análisis de procesos/flujos** | ¿Quién toca cada paso? | Procesos operativos complejos |
| **Conway's Law inverso** | Arquitectura deseada → equipos → stakeholders | Diseño arquitectura/equipos |

### Análisis: Matriz Poder-Interés

```mermaid
flowchart TB
    subgraph Alto_Poder[Alto Poder]
        direction TB
        AltoInteres[Alto Interés\nGESTIONAR CERCANAMENTE\n- Patrocinadores\n- Usuarios clave\n- Reguladores]
        BajoInteres[Bajo Interés\nMANTENER SATISFECHOS\n- CxOs\n- Junta directiva\n- Auditores]
    end
    
    subgraph Bajo_Poder[Bajo Poder]
        direction TB
        AltoInteres2[Alto Interés\nMANTENER INFORMADOS\n- Usuarios finales\n- Soporte\n- Dev Team]
        BajoInteres2[Bajo Interés\nMONITOREAR\n- Comunidad OSS\n- Futuros mantenedores\n- Analistas mercado]
    end
    
    Alto_Poder --> AltoInteres
    Alto_Poder --> BajoInteres
    Bajo_Poder --> AltoInteres2
    Bajo_Poder --> BajoInteres2
```

| Cuadrante | Acción | Ejemplos |
|-----------|--------|----------|
| **Alto Poder / Alto Interés** | **Gestionar cercanamente** | Co-creación, validación continua, decisiones conjuntas |
| **Alto Poder / Bajo Interés** | **Mantener satisfechos** | Reportes ejecutivos, hitos clave, *no spam* |
| **Bajo Poder / Alto Interés** | **Mantener informados** | Newsletters, demos, foros, feedback loops |
| **Bajo Poder / Bajo Interés** | **Monitorear** | Radar pasivo, revisar si cambia poder/interés |

## Análisis de usuarios: más allá de "usuario"

### Jobs-to-be-Done (JTBD)

Enfoque que centra el diseño en el **progreso** que el usuario quiere lograr, no en sus características demográficas.

| Elemento | Pregunta |
|----------|----------|
| **Job** | ¿Qué progreso busca el usuario? |
| **Circunstancia** | ¿Cuándo/ dónde surge la necesidad? |
| **Motivación** | ¿Por qué es importante *ahora*? |
| **Alternativas actuales** | ¿Cómo lo resuelve *hoy*? (workarounds, competidores) |
| **Criterios de éxito** | ¿Cómo sabe que el job está "hecho"? |

> **Ejemplo JTBD**: "Cuando tengo una factura vencida de un cliente moroso, quiero enviar un recordatorio automático con enlace de pago inmediato, para cobrar sin llamar ni enviar emails manuales."

### Personas vs JTBD

| Aspecto | Personas | Jobs-to-be-Done |
|---------|----------|-----------------|
| **Foco** | Quién (demografía, rol, personalidad) | Qué progreso busca (contexto, motivación) |
| **Estabilidad** | Cambia con mercado/demografía | Estable (el "job" persiste décadas) |
| **Utilidad** | Empatía, comunicación, marketing | Diseño de Features, priorización, arquitectura |
| **Riesgo** | Estereotipos, falsos supuestos | Requiere investigación cualitativa profunda |

> **Recomendación**: Usa **JTBD para diseño de Features y arquitectura**; usa **Personas para comunicación, marketing, UX writing**.

## Técnicas de elicitation con stakeholders

| Técnica | Stakeholders ideales | Qué descubre | Tiempo |
|---------|---------------------|--------------|--------|
| **Entrevistas semiestructuradas** | Patrocinadores, usuarios clave, expertos dominio | Necesidades, contexto, restricciones, lenguaje | 45-60 min c/u |
| **Talleres colaborativos (Event Storming, Impact Mapping)** | Grupo mixto (negocio + tech) | Consenso, visión compartida, riesgos, scope | 2-4 horas |
| **Observación / Shadowing** | Usuarios operativos | Workarounds, dolor real, flujo real | 2-4 horas c/u |
| **Análisis de tickets / logs / analytics** | Usuarios pasivos, soporte | Patrones reales, frecuencia, errores | Continuo |
| **Prototipado / Wizard of Oz** | Usuarios finales | Validación necesidad, usabilidad, vocabulario | 1-2 semanas |
| **Revisión de contratos / RFPs / leyes** | Patrocinadores, legal, compliance | Restricciones duras, criterios de aceptación | Inicio |

## Gestión continua de stakeholders

| Práctica | Frecuencia | Responsable |
|----------|------------|-------------|
| **Stakeholder register actualizado** | Continuo / cada sprint | PO / PM |
| **RACI matrix** por decisión/entregable | Inicio + cambios | PO / Arquitecto |
| **Communication plan** (qué, a quién, cuándo, canal) | Inicio + revisión mensual | PM |
| **Feedback loops formales** (demos, reviews, surveys) | Cada sprint / release | PO / Equipo |
| **Escalation path** claro para bloqueos | Inicio | PM / Arquitecto |
| **Retrospectiva de stakeholders** | Cada release / trimestre | PM + PO |

## Trade-offs en la gestión de stakeholders

| Decisión | Ventaja | Coste / Riesgo |
|----------|---------|----------------|
| **Muchos stakeholders involucrados** | Visión completa, buy-in amplio | Lento, conflictos, análisis-parálisis, scope creep |
| **Pocos stakeholders clave** | Velocidad, foco, decisiones rápidas | Sesgo, necesidades no representadas, rechazo posterior |
| **Usuarios en el equipo (embedded)** | Feedback continuo, empatía real | Coste, sesgo de proximidad, pérdida perspectiva |
| **Usuarios solo en validación (UAT)** | Velocidad desarrollo | Validación tardía, rework costoso, rechazo |
| **Stakeholders técnicos vs negocio separados** | Especialización, lenguaje propio | Silos, traducción perdida, *us vs them* |
| **Stakeholders mezclados (cross-funcional)** | Alineación, shared understanding | Requiere facilitación, tiempo, madurez |

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|------------|
| **Stakeholder = usuario** | Usuario ⊂ Stakeholder. Ignorar stakeholders no-usuarios causa fallos en operación, seguridad, compliance, evolución. |
| **Cliente = usuario** | En B2B, el *comprador* (cliente) ≠ *usuario final*. Objetivos distintos (ROI vs usabilidad). |
| **Stakeholder = "quien paga"** | Quien paga tiene poder, pero no es el único. Reguladores, ops, seguridad, futuros mantenedores no pagan pero pueden bloquear. |
| **Identificar stakeholders = lista inicial** | Es proceso *continuo*. Stakeholders aparecen, cambian de poder/interés, se van. |
| **Gestionar = "contentar a todos"** | Imposible. Gestionar = *decidir con evidencia*, comunicar *por qué*, gestionar expectativas, escalar conflictos. |
| **Usuario = persona que usa la UI** | Usuario también = admin (consola), API consumer (integración), script automático, auditor (logs). |

## Ejemplo: stakeholders en plataforma de facturación SaaS

| Stakeholder | Poder | Interés | Acción | Artefactos clave |
|-------------|-------|---------|--------|------------------|
| **CEO / Fundador** | Alto | Alto | Gestionar cercano | Business Case, Roadmap, Métricas valor |
| **PYME dueña (usuario final)** | Medio | Alto | Gestionar cercano + Informar | Entrevistas, Usability tests, Demo sprint |
| **Asesor fiscal (usuario API)** | Medio | Alto | Gestionar cercano | Contrato API, Tests de contrato, Changelog |
| **Desarrollador equipo** | Bajo | Alto | Informar | ADR, Code Review, Definition of Done |
| **SRE / Platform Team** | Alto | Medio | Satisfacer | SLOs, Runbooks, Alertas, Capacity planning |
| **DPO / Legal (GDPR)** | Alto | Medio | Satisfacer | DPIA, Records of processing, DPA |
| **Inversores / Board** | Alto | Bajo | Satisfacer | Board deck, KPIs, Risk register |
| **Equipo futuro mantenimiento** | Bajo | Bajo | Monitorear | ADR, Docs arquitectura, Tests, Bus factor |

## Idea clave

**El software no tiene un "usuario", tiene un ecosistema de stakeholders.** Cada stakeholder trae objetivos, restricciones, poder y conocimiento parcial. La ingeniería de requisitos consiste en **descubrir, negociar y documentar** las necesidades de este ecosistema —no en adivinar lo que "el usuario quiere"— y en establecer **mecanismos de gobernanza** para tomar decisiones cuando los objetivos chocan (que siempre chocan).

## Enlaces

- [[MOC - Requisitos]]
- [[MOC - Fundamentos]]
- [[Problema, necesidad y oportunidad]]
- [[Requisitos funcionales y no funcionales]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Sistemas, componentes e interfaces]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[IEEE 1074 - Procesos de ciclo de vida del software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
