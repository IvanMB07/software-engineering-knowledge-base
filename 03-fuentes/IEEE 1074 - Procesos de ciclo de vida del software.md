---
tipo: source
ambitos:
  - fundamentos
  - metodologias
estado: draft
---

# IEEE 1074 - Procesos de ciclo de vida del software

**Referencia completa**: IEEE 1074-2006 (R2017) *IEEE Standard for Developing Software Life Cycle Processes*

**Organismo**: IEEE Computer Society

**Versión**: 2006 (reafirmado 2017)

**Alcance**: Estándar IEEE que detalla las actividades, entradas, salidas, roles y criterios de cada proceso del ciclo de vida del software, proporcionando una guía operativa para implementar ISO/IEC 12207.

## Contenido principal

Define 17 procesos organizados en 5 grupos:

### 1. Procesos de acuerdo (2)
- **Adquisición**: Definir necesidades, seleccionar proveedor, gestionar contrato
- **Suministro**: Responder a RFP, proponer solución, entregar producto

### 2. Procesos organizacionales (5)
- **Gestión del ciclo de vida**: Definir, mantener y mejorar el modelo de ciclo de vida de la organización
- **Infraestructura**: Proveer entorno, herramientas, repositorios, entornos de prueba
- **Gestión de cartera**: Priorizar, autorizar, financiar proyectos
- **Gestión de recursos humanos**: Competencias, formación, asignación
- **Gestión de calidad**: Política, objetivos, auditorías, mejora continua

### 3. Procesos de proyecto (7)
- **Planificación**: WBS, estimación, cronograma, presupuesto, plan de calidad, plan de riesgos
- **Evaluación y control**: Seguimiento, *earned value*, métricas, reporting, *gate reviews*
- **Gestión de requisitos**: Elicitación, análisis, especificación, validación, trazabilidad, cambios
- **Gestión de configuración**: Identificación, control de cambios, *baselines*, auditorías
- **Gestión de problemas**: Registro, análisis, resolución, seguimiento de defectos
- **Gestión de cambios**: *Change Control Board (CCB)*, evaluación impacto, implementación
- **Gestión de datos**: Repositorios, respaldo, acceso, retención

### 4. Procesos técnicos (11)
- **Análisis de requisitos del sistema**: Contexto, *stakeholders*, casos de uso, requisitos no funcionales
- **Definición de arquitectura**: Estilos, patrones, *trade-offs*, *quality attributes*, ADR
- **Diseño**: Descomposición, interfaces, algoritmos, estructuras de datos, *design rationale*
- **Implementación**: Codificación, estándares, *peer review*, análisis estático, pruebas unitarias
- **Integración**: Estrategia (*big bang*, incremental, *bottom-up*, *top-down*), *stubs/drivers*, pruebas de integración
- **Verificación**: Revisiones, inspecciones, *walkthroughs*, análisis estático, pruebas dinámicas
- **Transición**: Despliegue, migración de datos, formación, *cutover*, *rollback*
- **Validación**: Pruebas de aceptación, *alpha/beta*, *usability*, *operational readiness*
- **Operación**: Monitoreo, *incident management*, *capacity*, *backup*, *security*
- **Mantenimiento**: Correctivo, adaptativo, perfectivo, preventivo, *reengineering*
- **Eliminación**: Migración, archivo, *sunset*, cumplimiento legal

### 5. Procesos de apoyo (8)
- **Documentación**: Planes, especificaciones, manuales, *records*, *living docs*
- **Gestión de configuración** (ver arriba)
- **Aseguramiento de calidad**: Auditorías de proceso, *process compliance*, métricas de calidad
- **Verificación**: ¿Construimos el producto bien? (cumple especificación)
- **Validación**: ¿Construimos el producto correcto? (cumple necesidad real)
- **Auditoría**: *Configuration audit*, *functional audit*, *physical audit*
- **Resolución de problemas**: *Root cause analysis*, *corrective/preventive actions (CAPA)*
- **Gestión de cambios** (ver arriba)

## Aportes diferenciales vs ISO/IEC 12207

| Aspecto | ISO/IEC 12207 | IEEE 1074 |
|---------|---------------|-----------|
| Nivel | *Qué* procesos | *Cómo* ejecutar cada proceso |
| Detalle | Principios, propósito, resultados | Actividades, entradas/salidas, roles, criterios |
| Uso | Marco contractual, *tailoring* | Guía operativa, *checklists*, plantillas |
| Métricas | Principios generales | Métricas específicas por proceso (ej: *defect density*, *requirements volatility*) |

## Uso en la práctica

- Base para **Software Development Plan (SDP)** detallado
- Guía para **Quality Gates** y *Definition of Done* por fase
- Fuente para **auditorías de proceso** (CMMI, SPICE, ISO 9001)
- Referencia para **herramientas ALM** (Jira, Azure DevOps, Polarion) — mapeo de *workflows* a procesos
- Referencia en contratos de defensa/aeroespacial (EE. UU., OTAN)

## Enlaces

- [[Ciclo de vida y proceso de desarrollo]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[CMMI v2.0 - Marco de madurez]]