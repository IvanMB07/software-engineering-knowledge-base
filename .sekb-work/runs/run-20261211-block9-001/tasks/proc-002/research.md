# Research: Ágil, Scrum, Kanban y cuándo aplican (proc-002)

**Concepto**: Ágil, Scrum, Kanban y cuándo aplican
**ID**: proc-002
**Tipo**: methodology
**Ámbitos**: [gestion, metodologias]
**Estado**: researching
**Dependencias**: proc-001 (Ciclo de desarrollo y modelos de proceso)
**Ruta del borrador final**: `02-conocimiento/metodologias/Ágil Scrum Kanban y cuándo aplican.md`

---

## 1. Qué es el concepto y por qué es importante

**Ágil (Agile)** es un conjunto de valores y principios plasmados en el *Manifiesto Ágil* (2001): individuos e interacciones sobre procesos y herramientas; software funcionando sobre documentación extensiva; colaboración con el cliente sobre negociación de contratos; respuesta al cambio sobre seguimiento de un plan.

**Scrum** es un framework ágil ligero basado en iteraciones fijas llamadas *sprints* (típicamente 1-4 semanas), con roles definidos (*Product Owner*, *Scrum Master*, equipo de desarrollo), eventos (*Sprint Planning*, *Daily Scrum*, *Sprint Review*, *Sprint Retrospective*) y artefactos (*Product Backlog*, *Sprint Backlog*, *Incremento*).

**Kanban** es un método de gestión de trabajo basado en visualizar el flujo (*kanban board*), limitar el trabajo en curso (*WIP limits*) y mejorar continuamente el *lead time* y *cycle time*, sin iteraciones fijas ni roles obligatorios.

Es importante porque:

- Permite **entregar valor temprano y frecuentemente**, reduciendo el riesgo de construir lo incorrecto ([Cohn - User Stories Applied (2004)], [PMBOK - Guía de los fundamentos para la dirección de proyectos]).
- Acepta el **cambio de requisitos** como algo normal, no como excepción costosa ([PMBOK]).
- Mejora la **visibilidad y previsibilidad** del flujo de trabajo (Kanban) y el **compromiso del equipo** (Scrum).
- Es el enfoque de desarrollo dominante en software moderno ([PMBOK], dominio "Enfoque de desarrollo").

Sin un marco ágil explícito, los equipos entregan valor tarde, resisten el cambio y carecen de visibilidad sobre el progreso real.

---

## 2. Principios clave y mejores prácticas

### Principios del Manifiesto Ágil (2001)

1. Individuos e interacciones sobre procesos y herramientas.
2. Software funcionando sobre documentación extensiva.
3. Colaboración con el cliente sobre negociación de contratos.
4. Respuesta al cambio sobre seguimiento de un plan.

### Principios clave de Scrum

- **Transparencia**: artefactos visibles para todos (*Product Backlog*, *Sprint Backlog*, *Incremento*).
- **Inspección**: revisar el progreso y el producto en *Sprint Review* y *Retrospective*.
- **Adaptación**: ajustar el backlog y el proceso según lo inspeccionado.
- **Time-boxing**: todos los eventos tienen duración máxima fija.
- **Autoorganización**: el equipo decide cómo hacer el trabajo, no se le asignan tareas.

### Principios clave de Kanban

- **Visualizar el flujo**: todo el trabajo en un tablero con columnas (por ejemplo: *To Do*, *Doing*, *Review*, *Done*).
- **Limitar el WIP**: máximo de ítems por columna para evitar multitarea y cuellos de botella.
- **Gestionar el flujo**: medir *lead time* y *cycle time*; identificar y eliminar cuellos de botella.
- **Hacer explícitas las políticas de proceso**: Definition of Done por columna, reglas de entrada/salida.
- **Mejorar de forma colaborativa y evolutiva**: cambios pequeños y medibles, no grandes bangs.

### Mejores prácticas transversales

- *Definition of Ready* antes de entrar al sprint (historia INVEST, ACs claros).
- *Definition of Done* antes de considerar un ítem completo (tests pasados, revisión de código, mergeado).
- *Daily Scrum* de 15 min: sincronización, no resolución de problemas.
- *Sprint Review* con stakeholders reales para validar valor entregado.
- *Retrospective* al final de cada sprint para mejorar el proceso.
- *WIP limits* en Kanban: empezar a terminar antes de empezar algo nuevo.
- *Replenishment* (reabastecimiento) del backlog Kanban cuando hay capacidad.

---

## 3. Scrum vs Kanban: cuándo aplicar cada uno

| Dimensión | Scrum | Kanban | Scrumban (híbrido) |
|-----------|-------|--------|--------------------|
| **Cadencia** | Sprints fijos (1-4 sem) | Flujo continuo, sin iteraciones | Sprints opcionales + flujo Kanban |
| **Roles** | PO, SM, Equipo (obligatorios) | No hay roles obligatorios | Roles Scrum opcionales |
| **Cambios mid-sprint** | No (backlog del sprint congelado) | Sí, en cualquier momento | Según política del equipo |
| **Métrica principal** | Velocity (SP por sprint) | Lead time, Cycle time, Throughput | Combinación |
| **Planning** | Sprint Planning al inicio de cada sprint | Bajo demanda (cuando hay capacidad) | Híbrido |
| **Mejor indicado para** | Productos con objetivo por iteración, equipos nuevos al ágil | Operaciones, soporte, mantenimiento, flujo continuo | Equipos que transitan de Scrum a Kanban o viceversa |

### Cuándo aplicar Ágil (en general)

- Requisitos volátiles o mal conocidos inicialmente.
- Tiempo de mercado crítico (necesidad de entregas incrementales).
- Stakeholders disponibles para feedback frecuente.
- Equipo con autonomía y madurez para autoorganizarse.

### Cuándo NO aplicar Ágil puro

- Requisitos fijos y regulatorios estrictos (validación upfront obligatoria): usar V-modelo o híbrido.
- Equipo distribuido con husos horarios incompatibles para ceremonias síncronas: usar Kanban asíncrono.
- Proyecto muy corto (1-2 semanas): el overhead de ceremonias no se amortiza.

---

## 4. Ejemplo de aplicación

**Escenario**: Equipo de 6 desarrolladores crea una plataforma de reservas de citas médicas. Requisitos iniciales definidos pero se espera evolución rápida por normativa sanitaria y feedback de clínicas.

**Elección**: Scrum para los primeros 3 meses (estructura y compromiso), luego Kanban para operación y mantenimiento (flujo continuo de correcciones y mejoras pequeñas).

**Aplicación Scrum**:

1. *Product Owner* define el *Product Backlog* con historias de usuario (INVEST) y las prioriza por WSJF.
2. *Sprint Planning* (semanal): equipo compromete 8 historias para el sprint de 2 semanas.
3. *Daily Scrum* (15 min): sincronización diaria; impedimentos se anotan y el *Scrum Master* los gestiona.
4. *Sprint Review* (fin de sprint): demo a clínicas piloto; se recogen 5 nuevas historias de cambio.
5. *Sprint Retrospective*: el equipo detecta que las pruebas de integración son cuello de botella; acuerda automatizarlas.

**Transición a Kanban (mes 4)**:

- El producto está en producción; llegan tickets de soporte y mejoras pequeñas.
- Tablero Kanban con columnas: *Backlog*, *Análisis*, *Desarrollo*, *QA*, *Despliegue*, *Done*.
- WIP limit de 3 en "Desarrollo" y 2 en "QA".
- No hay sprints; se va completando según prioridad y capacidad.
- Se mide *cycle time* por ticket; objetivo < 3 días para correcciones de prioridad alta.

---

## 5. Referencias y fuentes trazables

- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]] — dominio "Enfoque de desarrollo" (predictivo, adaptativo, híbrido), *tailoring*, Scrum/Kanban/SAFe/LeSS/Scrumban.
- [[Cohn - User Stories Applied (2004)]] — historias de usuario, estimación ágil, planificación, división de historias.
- [[Cockburn - Writing Effective Use Cases (2000)]] — casos de uso Sea Level, *Actor-Goal List*, relación con historias ágiles.
- [[ISO-IEC 12207 - Ciclo de vida del software]] — independencia del modelo de ciclo de vida, *tailoring*.
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA de procesos ágiles e iterativos.
- [[CMMI v2.0 - Marco de madurez]] — áreas de práctica aplicables en contextos ágiles (PP, MC, REQM).

---

**Nota para el writer**: este research.md contiene la evidencia suficiente para redactar la nota final en `02-conocimiento/metodologias/Ágil Scrum Kanban y cuándo aplicar.md`. Las fuentes entre `[[ ]]` son notas source existentes en `03-fuentes/`.