---
tipo: source
ambitos: [fundamentos, evolucion, gestion]
estado: draft
---

# Lehman 1985 - Laws of Software Evolution

**Referencia completa**: Lehman, M. M. & Belady, L. A. (1985). *Program Evolution: Processes of Software Change*. London: Academic Press. (Artículos originales: Lehman, M. M. (1980). *Programs, Life Cycles, and Laws of Software Evolution*. Proceedings of the IEEE, 68(9), 1060–1076. Lehman, M. M. (1996). *Laws of Software Evolution Revisited*. En *European Workshop on Software Process Technology*, 108–124.)

**Autores**: Meir M. Lehman (pionero en evolución de software, profesor en Imperial College) y Laszlo A. Belady (investigador en algoritmos de reemplazo de caché, IBM).

**Año**: 1985 (libro), 1980 (primeras leyes), 1996 (revisión).

**Alcance**: Formulación empírica de **8 leyes de la evolución del software** basadas en observación longitudinal de sistemas de tipo **E** (incrustados en organizaciones humanas, ej: sistemas operativos, editores, sistemas de negocio). Describen regularidades inevitables, no prescripciones.

## Contenido principal

### Tipos de sistemas (Clasificación de Lehman)

| Tipo | Descripción | Ejemplo | Leyes aplicables |
|---|---|---|---|
| **S (Strict)** | Especificación formal completa, solución exacta | Compilador, calculadora, algoritmo matemático | No evolucionan (o muy poco) |
| **P (Practical)** | Especificación clara, pero implementación tiene opciones | Utilidades, librerías bien definidas | Evolución limitada |
| **E (Embedded)** | Incrustados en organización humana, requisitos emergentes, entorno cambiante | **Sistemas de negocio, OS, editores, ERP, plataformas** | **Todas las leyes** |

> **Clave**: Casi todo software profesional real es **Tipo E**.

### Las 8 Leyes de la Evolución (versión 1996)

| Ley | Enunciado | Implicación práctica |
|---|---|---|
| **1. Cambio continuo** (Continuing Change) | Un sistema E debe adaptarse continuamente o se vuelve progresivamente menos útil. | No existe "terminado"; planificar capacidad de evolución continua. |
| **2. Complejidad creciente** (Increasing Complexity) | La complejidad aumenta a menos que se dedique esfuerzo activo a reducirla. | Refactoring y gestión de deuda técnica son obligatorios, no opcionales. |
| **3. Autorregulación** (Self-Regulation) | El proceso de evolución se autorregula con distribución de cambios cercana a Poisson. | Métricas de flujo (lead time, batch size) son predictivas de salud. |
| **4. Invarianza organizativa** (Organizational Invariance) | La productividad global del equipo evolutor tiende a ser constante. | Añadir gente no acelera linealmente (Ley de Brooks); invertir en herramientas/plataforma. |
| **5. Conservación de familiaridad** (Conservation of Familiarity) | El conocimiento del sistema debe conservarse pese a rotación. | Documentación viva, ADRs, onboarding, *bus factor* > 1. |
| **6. Crecimiento continuo** (Continuing Growth) | El contenido funcional crece para satisfacer demanda de usuarios. | Planificar capacidad de crecimiento (datos, usuarios, features). |
| **7. Calidad decreciente** (Declining Quality) | La calidad percibida decrece salvo esfuerzo activo de mantenimiento preventivo. | Quality gates, refactoring, actualización de dependencias son inversión, no gasto. |
| **8. Retroalimentación** (Feedback System) | La evolución es un sistema de retroalimentación multi-nivel (usuario → dev → arquitectura). | Ciclos cortos, métricas DORA, observabilidad, *feedback loops* cortos. |

### Evidencia empírica

- **Proyecto FEBRL** (IBM OS/360, 1970s–1990s): Métricas de tamaño, cambios, defectos, esfuerzo durante 20+ años
- **Estudios posteriores** (Kitchenham, Godfrey, Herraiz, Israeli, etc.): Confirmaron leyes en Linux, Apache, Eclipse, Mozilla, sistemas comerciales
- **Métricas validadas**: *SLOC growth*, *change frequency*, *defect density*, *developer productivity*, *module coupling*, *architectural decay*

### Críticas y matices

| Crítica | Respuesta / Matiz |
|---|---|
| **Leyes = determinismo** | Son **regularidades estadísticas**, no leyes físicas. Equipos excelentes pueden *violar* tendencias (ej: refactor continuo rompe Ley 2) |
| **Solo sistemas E** | Correcto. Para S/P, leyes no aplican (o aplican débilmente) |
| **Datos antiguos (mainframes)** | Validados en OSS moderno (Linux, 20+ años), SaaS, microservicios |
| **No prescriptivas** | Exacto: *describen qué pasa si no haces nada*. La ingeniería es **contrarrestarlas activamente** |

## Relación con otros estándares

- **ISO/IEC 14764** — Mantenimiento de software; cita leyes de Lehman como fundamento
- **ISO/IEC 12207** — Proceso de *Mantenimiento* y *Evolución* alineado
- **SWEBOK KA "Software Engineering Management"** — *Software Evolution* cita a Lehman
- **CMMI v2.0** — *Process Management* + *Product Integration* reflejan autorregulación y retroalimentación

## Uso en esta biblioteca

- Base empírica para: *Evolución y mantenimiento del software*, *Arquitectura evolutiva y fitness functions*, *Gestión de dependencias y obsolescencia*, *Complejidad y gestión de la complejidad*, *Deuda técnica*
- Vocabulario: *sistema tipo E*, *cambio continuo*, *complejidad creciente*, *autorregulación*, *invarianza organizativa*, *conservación de familiaridad*, *crecimiento continuo*, *calidad decreciente*, *sistema de retroalimentación*
- Métricas: *lead time*, *deployment frequency*, *change failure rate*, *MTTR*, *code churn*, *architectural debt index*, *bus factor* — todas derivadas de leyes de Lehman