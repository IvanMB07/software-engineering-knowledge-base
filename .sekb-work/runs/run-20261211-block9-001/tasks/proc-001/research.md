# Research: Ciclo de desarrollo y modelos de proceso (proc-001)

**Concepto**: Ciclo de desarrollo y modelos de proceso
**ID**: proc-001
**Tipo**: methodology
**Ámbitos**: [gestion, metodologias]
**Estado**: researching
**Dependencias**: ninguna
**Ruta del borrador final**: `02-conocimiento/metodologias/Ciclo de desarrollo y modelos de proceso.md`

---

## 1. Qué es el concepto y por qué es importante

Un **ciclo de desarrollo de software** es la secuencia de actividades que lleva una idea desde el concepto hasta su retirada, incluyendo requisitos, diseño, construcción, verificación, despliegue, operación y mantenimiento. Un **modelo de proceso** es la forma de organizar, secuenciar y repetir esas actividades en un proyecto u organización.

Es importante porque:

- Define **quién hace qué, cuándo y con qué criterios de entrada/salida**, reduciendo improvisación y trabajo duplicado.
- Establece **puntos de control (gates)** donde se verifica calidad, alcance y riesgos antes de avanzar.
- Permite **adaptar el rigor al contexto**: un sistema médico crítico no se construye igual que un MVP de consumidor.
- Proporciona un **lenguaje común** entre equipo, stakeholders, auditores y proveedores, clave para trazabilidad y cumplimiento (ISO/IEC 12207, IEEE 1074, CMMI).

Sin un modelo de proceso explícito, los proyectos caen en caos, *scope creep*, entregas tardías y calidad impredecible ([SWEBOK Guide v4.0 - IEEE Computer Society], [ISO-IEC 12207 - Ciclo de vida del software]).

---

## 2. Principios clave y mejores prácticas

### Principios clave

1. **Definir antes de ejecutar**: elegir el modelo de ciclo de vida y documentarlo en el *Software Development Plan (SDP)* o *Team Working Agreement* antes de escribir código ([IEEE 1074 - Procesos de ciclo de vida del software]).
2. **Adaptar al riesgo y contexto** (*tailoring*): la profundidad de cada proceso es proporcional al riesgo del proyecto ([ISO-IEC 12207 - Ciclo de vida del software]).
3. **Criterios de entrada y salida explícitos**: cada fase tiene *entry criteria* y *exit criteria* (Definition of Ready / Definition of Done) que impiden avanzar sin calidad ([IEEE 1074 - Procesos de ciclo de vida del software]).
4. **Retroalimentación y mejora continua**: inspeccionar el proceso y adaptarlo (retrospectivas, gate reviews, *process improvement* en CMMI).
5. **Trazabilidad bidireccional**: requisitos ↔ diseño ↔ código ↔ pruebas ↔ operación ([ISO/IEC 12207 - Ciclo de vida del software]).

### Mejores prácticas

- Elegir el modelo según volatilidad de requisitos, criticidad, tamaño del equipo y regulación.
- Usar *gates* o *Definition of Done* entre fases para evitar arrastrar defectos.
- Mantener el *SDP* vivo: revisarlo en cada hito, no como documento estático.
- Automatizar lo repetible (build, tests, despliegue) para reducir variabilidad del proceso.
- Medir el proceso (lead time, defectos, cumplimiento de hitos) para mejorarlo con datos.

---

## 3. Modelos de proceso relevantes

| Modelo | Tipo | Secuencia | Cuándo aplicar | Referencia |
|--------|------|-----------|----------------|------------|
| **Cascada (Waterfall)** | Predictivo | Lineal, fases sin solapamiento | Requisitos estables, regulado, bajo cambio | [IEEE 1074], [ISO-IEC 12207] |
| **V-Modelo** | Predictivo | Línea en V: verificación y validación paralelas a desarrollo | Sistemas críticos, seguridad, alta calidad requerida | [IEEE 1074] |
| **Espiral** | Iterativo + riesgo | Ciclos repetidos con análisis de riesgo en cada uno | Proyectos grandes, alto riesgo, prototipado | [SWEBOK Guide v4.0] |
| **Iterativo/Incremental** | Iterativo | Ciclos que entregan funcionalidad parcial creciente | Requisitos parcialmente conocidos | [SWEBOK Guide v4.0] |
| **Ágil (Scrum/Kanban)** | Adaptativo | Iteraciones cortas o flujo continuo | Requisitos volátiles, tiempo de mercado crítico | [PMBOK], [Cohn - User Stories Applied (2004)] |
| **Híbrido** | Mixto | Predictivo a nivel release + ágil a nivel sprint | Empresas con regulación y necesidad de agilidad | [PMBOK] |

---

## 4. Ejemplo de aplicación

**Escenario**: Startup desarrolla una app de gestión de pedidos para restaurantes. Requisitos iniciales claros pero se esperan cambios frecuentes por feedback de usuarios.

**Modelo elegido**: Scrum (iteraciones de 2 semanas).

**Aplicación del ciclo**:

1. **Sprint 0 (preparación)**: definir *Product Backlog* inicial, arquitectura base, *Definition of Done*.
2. **Sprint Planning**: equipo selecciona historias del *Product Backlog* para el *Sprint Backlog*.
3. **Desarrollo (días 1-9)**: codificación, pruebas unitarias, revisión de código.
4. **Sprint Review (día 10)**: demo al *Product Owner* y stakeholders; feedback se anota como nuevas historias.
5. **Sprint Retrospective**: equipo inspecciona su proceso y acota mejoras para el siguiente sprint.
6. **Release tras 4 sprints**: incremento acumulado se despliega a producción.

**Por qué no cascada**: los requisitos cambiarían tras el primer contacto con usuarios, obligando a rehacer fases ya cerradas. Con Scrum el cambio se absorbe en el siguiente sprint sin invalidar el trabajo previo.

---

## 5. Referencias y fuentes trazables

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA "Software Engineering Management" y "Software Engineering Process"; modelos de ciclo de vida.
- [[ISO-IEC 12207 - Ciclo de vida del software]] — procesos del ciclo de vida, independencia del modelo, *tailoring*, trazabilidad bidireccional.
- [[IEEE 1074 - Procesos de ciclo de vida del software]] — 17 procesos, 5 grupos, actividades/entradas/salidas/criterios por fase.
- [[CMMI v2.0 - Marco de madurez]] — áreas de práctica PP (planificación), MC (monitoreo y control), OPD (definición de proceso).
- [[PMBOK - Guía de los fundamentos para la dirección de proyectos]] — enfoques predictivo vs adaptativo, *tailoring*, dominios de desempeño.

---

**Nota para el writer**: este research.md contiene la evidencia suficiente para redactar la nota final en `02-conocimiento/metodologias/Ciclo de desarrollo y modelos de proceso.md`. Las fuentes entre `[[ ]]` son notas source existentes en `03-fuentes/`.