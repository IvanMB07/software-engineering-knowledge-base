---
tipo: source
ambitos:
  - fundamentos
  - calidad
  - gestion
estado: draft
---

# Cunningham - The WyCash Portfolio Management System (1992)

**Referencia completa**: Cunningham, W. (1992). *The WyCash Portfolio Management System*. OOPSLA '92 Experience Report. ACM SIGPLAN Notices, 27(10), 29–30. (También citado como origen de la metáfora en: Cunningham, W. (1992). *The WyCash Portfolio Management System*. En *OOPSLA '92 Addendum to the Proceedings*, 29–30.)

**Autor**: Ward Cunningham (pionero de Wiki, CRC cards, Extreme Programming, Fit/FitNesse).

**Año**: 1992.

**Alcance**: Informe de experiencia (*experience report*) presentado en OOPSLA 1992 donde Cunningham describe el desarrollo de **WyCash**, un sistema de gestión de carteras para una compañía de seguros, desarrollado en **Smalltalk**. En este documento **acuña por primera vez la metáfora de "deuda técnica"** (*technical debt*).

## Contenido principal

### Contexto del proyecto

- **Cliente**: Compañía de seguros (portfolio management).
- **Lenguaje/Entorno**: Smalltalk-80 (paradigma OO puro, reflexión, live coding).
- **Equipo**: Pequeño, iterativo, cercano al usuario.
- **Duración**: Varios años de evolución continua.

### La metáfora original (traducción libre)

> *"Shipping first time code is like going into debt. A little debt speeds development so long as it is paid back promptly with a rewrite... The danger occurs when the debt is not repaid. Every minute spent on not-quite-right code counts as interest on that debt. Entire engineering organizations can be brought to a stand-still under the debt load of an unconsolidated implementation, object-oriented or otherwise."*

> *"Entregar código la primera vez es como endeudarse. Un poco de deuda acelera el desarrollo siempre que se pague pronto con una reescritura... El peligro ocurre cuando la deuda no se paga. Cada minuto dedicado a código no-del-todo-correcto cuenta como interés de esa deuda. Organizaciones enteras de ingeniería pueden paralizarse bajo la carga de una implementación no consolidada, sea orientada a objetos o no."*

### Puntos clave del informe

1. **Deuda como decisión deliberada**: El equipo *eligió* entregar funcionalidad rápido sabiendo que el diseño no era perfecto, con la intención explícita de refactorizar después.
2. **Interés de la deuda**: El coste de trabajar sobre código subóptimo se acumula (más tiempo para añadir features, más bugs, más miedo a cambiar).
3. **Pago de la deuda**: *Refactoring* (reestructuración preservando comportamiento) es el mecanismo para "pagar el principal". En Smalltalk, el refactoring era natural por la herramienta (browser, refactorings automáticos tempranos).
4. **Consolidación**: Periódicamente, el equipo dedicaba tiempo a "consolidar" — limpiar, generalizar, eliminar duplicación — para reducir la carga de intereses.
5. **Advertencia**: Si la deuda no se paga, la organización se detiene (*stand-still*).

### Diferencias con la interpretación moderna

| Aspecto | Cunningham (1992) | Interpretación moderna extendida |
|---------|-------------------|----------------------------------|
| **Origen** | Decisión consciente de entregar rápido + refactorizar después | Incluye también: deuda inadvertida, deuda de arquitectura, tests, docs, infra, conocimiento |
| **Mecanismo de pago** | Refactoring en Smalltalk (herramientas potentes) | Refactoring + re-architecture + rewrite selectivo + actualización dependencias + docs + tests |
| **Visibilidad** | Conocimiento tácito del equipo | Registro explícito, métricas (TDR, DORA), backlog priorizado |
| **Gobernanza** | Equipo pequeño, auto-gestionado | Políticas organizativas, Definition of Done, Quality Gates, % capacidad dedicado |

## Principios derivados

| Principio | Formulación moderna |
|-----------|---------------------|
| **Deuda deliberada ≠ mala** | Endeudarse *a propósito* para validar hipótesis de negocio es buena gestión de riesgo. |
| **Interés compuesto** | Cuanto más esperas, más caro es pagar (código que depende de código frágil). |
| **Refactoring = pago de principal** | No añade features; reduce coste futuro. Es inversión, no gasto. |
| **Visibilidad = control** | Deuda invisible = deuda incontrolable. Registrarla la hace gestionable. |
| **Cultura de pago continuo** | "Boy Scout Rule" + % capacidad dedicado evita acumulación tóxica. |

## Relación con obras y estándares posteriores

- **Martin Fowler (2009)**: *Technical Debt Quadrant* (Deliberado/Inadvertido × Prudente/Imprudente) — formaliza la distinción de intención.
- **Avgeriou et al. (2016)**: *Managing Technical Debt* — taxonomía canónica (10 tipos), procesos de gestión, métricas.
- **SWEBOK v4.0 (KA "Software Maintenance", "Software Quality")**: Incluye deuda técnica como tema de mantenimiento y calidad.
- **ISO/IEC 25010**: Deuda técnica afecta *Mantenibilidad* (modularidad, reutilizabilidad, analiticidad, modificabilidad, testabilidad).
- **DORA / Accelerate (Forsgren et al., 2018)**: Deuda técnica correlaciona con *lead time*, *change failure rate*, *MTTR*.
- **SonarQube / CodeClimate / CAST**: Operacionalizan "Technical Debt Ratio" como métrica proxy basada en code smells.

## Uso en la práctica

- **Explicar a negocio**: La metáfora financiera (principal, interés, bancarrota) permite conversar con *stakeholders* no técnicos sobre por qué invertir en calidad interna.
- **Justificar refactoring**: "Este módulo tiene 3 semanas de deuda acumulada; si no pagamos 2 días ahora, el próximo feature costará 5 días extra."
- **Definir políticas**: "No se mergea a main si Technical Debt Ratio > 5%" / "15% de cada sprint a deuda".
- **Priorizar**: WSJF aplicado a ítems de deuda (valor = reducción de interés futuro + reducción de riesgo + habilitación de features).

## Críticas y limitaciones

| Crítica | Respuesta / Matiz |
|---------|-------------------|
| **Metáfora imperfecta** | La deuda financiera tiene contrato, tipo de interés fijo, vencimiento. La técnica es difusa, interés variable, sin vencimiento. Útil como *comunicación*, no como *modelo cuantitativo exacto*. |
| **SonarQube "deuda" ≠ deuda real** | La métrica automatizada solo cubre *code smells* detectables estáticamente. No ve deuda de arquitectura, tests, docs, infra, conocimiento. |
| **Puede usarse para justificar mala calidad** | "Es deuda deliberada" → excusa para no hacer las cosas bien. Contrapeso: **Definition of Done** + **Quality Gates** + **revisión de arquitectura**. |
| **Difícil de cuantificar en €** | Modelos como *Cost of Delay* + *WSJF* ayudan, pero sigue siendo estimación. Mejor: métricas de flujo (DORA) como proxy de salud. |

## Enlaces

- [[Deuda técnica]]
- [[Avgeriou et al. - Managing Technical Debt (2016)]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Refactoring]]
- [[Definition of Done y Quality Gates]]
- [[Métricas de calidad de código]]
- [[Gestión de riesgos en proyectos de software]]