---
tipo: source
ambitos:
  - requisitos
  - metodologias
  - analisis
estado: draft
---

# Cockburn - Writing Effective Use Cases (2000)

**Referencia completa**: Cockburn, A. (2000). *Writing Effective Use Cases*. Addison-Wesley Professional. (ISBN: 978-0201702255). 2ª edición: Cockburn, A. (2001). *Writing Effective Use Cases* (Crystal Series). Addison-Wesley.

**Autor**: Alistair Cockburn (co-firmante Manifiesto Ágil, creador metodología Crystal, experto en casos de uso y procesos ágiles)

**Año**: 2000 (2ª ed. 2001; sigue siendo referencia canónica para casos de uso)

**Alcance**: Libro definitivo sobre **casos de uso** (*use cases*) como técnica para capturar, estructurar y comunicar requisitos funcionales. Define niveles de granularidad, estructura estándar, estilos de escritura, trampas comunes y relación con desarrollo iterativo/ágil.

## Contenido principal

### 1. Qué es un caso de uso

> *"Un caso de uso es una secuencia de interacciones entre un sistema y uno o más actores, que produce un resultado de valor observable para un actor."*

**Elementos clave**:
- **Actor**: Quien interactúa con el sistema (humano, sistema externo, dispositivo, tiempo)
- **Sistema**: El "sujeto" del caso de uso (caja negra)
- **Objetivo de valor**: Resultado observable que el actor quiere lograr
- **Escenario**: Una instancia concreta de ejecución (camino principal o alternativo)

### 2. Niveles de granularidad (Goal Levels) — La "jerarquía del marisco"

| Nivel | Nombre (Cockburn) | Horizonte | Ejemplo | Uso típico |
|-------|-------------------|-----------|---------|------------|
| **Muy alto** | **Cloud (Nube)** | Estratégico, años | "Gestionar cartera de seguros" | Visión, *portfolio*, *roadmap* |
| **Alto** | **Kite (Cometa)** | Programa, meses | "Renovar póliza" | *Release planning*, *epics* |
| **Nivel de usuario** | **Sea Level (Nivel del mar)** ⭐ | Sprint/iteración, días | "Calcular prima renovación" | **Historias de usuario**, *sprint backlog* |
| **Bajo** | **Fish (Pez)** | Función, horas | "Validar fecha vencimiento" | *Tasks*, diseño detallado |
| **Muy bajo** | **Clam (Almeja)** | Sub-función, minutos | "Comprobar formato fecha" | Código, tests unitarios |

> **Regla de oro**: Escribir casos de uso en **Sea Level (nivel de usuario)**. Son los que entregan valor observable al actor y caben en una iteración. Los demás niveles sirven para contexto (arriba) o desglose técnico (abajo).

### 3. Estructura estándar de un caso de uso (Plantilla Cockburn)

```
Caso de uso: <Nombre: verbo + objeto + contexto>
Ámbito: <Sistema / Subsistema>
Nivel: <Cloud / Kite / Sea Level / Fish / Clam>
Actor principal: <Rol que inicia>
Stakeholders e intereses: <Lista>
Precondiciones: <Qué debe ser verdad antes>
Garantías de éxito (Postcondiciones): <Qué será verdad al final>
Gatillo: <Evento que inicia el caso de uso>

--- Flujo principal (Happy Path) ---
1. Actor hace X
2. Sistema responde Y
3. Actor hace Z
... hasta lograr objetivo

--- Extensiones (Alternativos / Excepciones) ---
2a. Si Y falla → Sistema muestra error → Actor corrige → Volver a 2
3a. Si Z inválido → Sistema rechaza → Actor notificado → Fin caso de uso
...

--- Variaciones de datos / Reglas de negocio ---
- Regla: Prima mínima = 50€
- Dato: Fecha vencimiento ≤ 30 días

--- Prioridad / Frecuencia / Riesgo ---
Prioridad: Alta | Frecuencia: 500/día | Riesgo: Medio
```

### 4. Estilos de escritura (Cockburn)

| Estilo | Descripción | Cuándo usar |
|--------|-------------|-------------|
| **Narrativo (prosa)** | Texto fluido, párrafos | Casos simples, comunicación con negocio |
| **Pasos numerados** (recomendado) | Acciones secuenciales, actor/sistema alternados | **Estándar para Sea Level**; claro, testeable, trazable |
| **Tabular** | Columnas: Actor / Acción / Sistema / Respuesta | Casos con muchas alternativas, validación formal |
| **Ifd (Ivar Jacobson)** | *Use Case Diagram* + *Use Case Specification* | Modelado UML formal, herramientas CASE |

### 5. Actores — Tipos y descubrimiento

| Tipo de actor | Descripción | Ejemplos |
|---------------|-------------|----------|
| **Principal (Primary)** | Inicia el caso de uso para lograr su objetivo | Cliente, Operador, Administrador |
| **Secundario (Secondary)** | Participa pero no inicia; provee servicio al sistema | Pasarela pagos, Servicio correo, BD externa |
| **Off-stage** | Interesado en resultado pero no interactúa | Auditor, Regulador, Dirección |
| **Sistema (System actor)** | Otro sistema que invoca API/servicio | ERP, CRM, Microservicio interno |

**Descubrimiento**: *Actor-Goal List* — Lista de (Actor, Objetivo) antes de escribir casos de uso. Evita casos de uso "técnicos" sin valor de usuario.

### 6. Precondiciones, Postcondiciones y Garantías

| Elemento | Qué expresa | Ejemplo |
|----------|-------------|---------|
| **Precondición** | Estado del sistema *antes* de iniciar (no acción del actor) | "Usuario autenticado", "Póliza en estado VIGENTE" |
| **Gatillo (Trigger)** | Evento que *inicia* la interacción | "Usuario pulsa 'Renovar'", "Batch nocturno a las 02:00" |
| **Garantía de éxito (Success Guarantee)** | Estado *tras* completar flujo principal | "Póliza renovada", "Prima calculada", "PDF generado" |
| **Garantía mínima (Minimal Guarantee)** | Estado *si falla* (rollback, log, notificación) | "Sin cambios en BD", "Error logado", "Usuario notificado" |

### 7. Extensiones: Alternativas vs Excepciones

| Tipo | Cuándo | Ejemplo |
|------|--------|---------|
| **Alternativa (Alternate flow)** | Variante válida del objetivo principal | "Pagar con tarjeta" vs "Pagar con transferencia" |
| **Excepción (Exception flow)** | Algo falla; objetivo no se logra | "Tarjeta rechazada", "Timeout pasarela", "BD caída" |
| **Regla de negocio (Business rule)** | Restricción que aplica en múltiples pasos | "Prima ≥ 50€", "Edad ≤ 75 años" |

> **Notación**: `2a.` = extensión en paso 2 (alternativa); `2*` = extensión en cualquier momento (excepción global).

### 8. Casos de uso vs Historias de usuario (Cohn vs Cockburn)

| Aspecto | Casos de uso (Cockburn) | Historias de usuario (Cohn) |
|---------|------------------------|----------------------------|
| **Granularidad** | Sea Level ≈ Historia + flujo completo | Historia = 1-3 días (puede ser parte de caso de uso) |
| **Estructura** | Formal: actor, pre/post, flujo principal, extensiones | Ligera: "Como... Quiero... Para..." + ACs |
| **Foco** | Interacción completa actor-sistema | Valor de usuario + conversación |
| **Testing** | Escenarios = casos de prueba completos | ACs = tests unitarios/aceptación |
| **Cambio** | Moderado (revisar flujos) | Bajo (dividir, re-priorizar) |
| **Mejor para** | Flujos complejos, múltiples alternativas, trazabilidad contractual | Backlog ágil, priorización continua, entrega incremental |

> **Recomendación Cockburn + Cohn**: Usar **casos de uso en Sea Level para flujos complejos** (checkout, onboarding, renovación) y **historias de usuario para backlog ágil**. Los casos de uso alimentan las historias (1 caso de uso → varias historias por escenario).

### 9. Errores frecuentes (Anti-patrones Cockburn)

| Anti-patrón | Problema | Solución |
|-------------|----------|----------|
| **Casos de uso "técnicos"** ("Validar email", "Guardar en BD") | No entregan valor al actor; son *Fish/Clam* | Subir a Sea Level: "Registrarse", "Actualizar perfil" |
| **Actores sistema como principales** ("Sistema envía email") | El sistema no tiene objetivos de negocio | Actor principal = humano; sistema = actor secundario |
| **Flujos principales larguísimos** (> 15-20 pasos) | Inmanejables, no caben en iteración | Dividir en múltiples casos de uso Sea Level |
| **Precondiciones accionables** ("Usuario inicia sesión") | Confunden precondición con paso | Precondición = estado; paso = acción |
| **Sin extensiones** (solo happy path) | Ignora errores, alternativas, reglas | Escribir *al menos* 1-2 extensiones por caso |
| **Casos de uso como specs de UI** ("Pantalla X tiene botón Y") | Acoplan a UI; no son requisitos funcionales | Enfocar en *intención* y *resultado*, no en UI |

### 10. Métricas y heurísticas de calidad

| Métrica / Heurística | Objetivo |
|---------------------|----------|
| **% Casos de uso en Sea Level** | > 80% del total |
| **Pasos por flujo principal** | 3-12 (ideal 5-8) |
| **Extensiones por caso de uso** | 2-6 (cubre alternativas + excepciones clave) |
| **Actores por caso de uso** | 1 principal + 0-3 secundarios |
| **Trazabilidad** | 100% caso de uso → historias → tests → código |
| **Revisión "Three Amigos"** | PO + Dev + QA validan cada caso de uso antes de sprint |

## Relación con otros estándares y marcos

| Estándar / Marco | Relación |
|------------------|----------|
| **UML (OMG)** | *Use Case Diagram* + *Use Case Specification* = notación gráfica + texto Cockburn |
| **IEEE 830 (SRS)** | Casos de uso Sea Level ≈ "Requisitos funcionales" detallados en SRS |
| **IEEE 1074** | Proceso "Análisis de requisitos" produce casos de uso |
| **RUP (Kruchten)** | Casos de uso son artefacto central de *Requirements* y *Analysis & Design* |
| **SWEBOK KA "Software Requirements"** | Casos de uso = técnica principal de *elicitation* y *specification* |
| **ISO/IEC 12207** | Proceso "Análisis de requisitos del sistema" → casos de uso |
| **BDD / Gherkin** | Escenarios caso de uso → *Given/When/Then* → tests ejecutables |
| **Impact Mapping** | *Actores* + *Impactos* → *Entregables* (casos de uso/historias) |

## Uso en esta biblioteca

- Base para: *Historias de usuario y casos de uso*, *Descubrimiento, análisis y especificación de requisitos*, *Validación de requisitos*, *Priorización y trazabilidad*
- Vocabulario: *Sea Level*, *Actor-Goal List*, *Happy Path*, *Extensiones (Alternativas/Excepciones)*, *Precondiciones/Postcondiciones*, *Garantías*, *Three Amigos*
- Métricas: *Pasos por flujo*, *Extensiones por caso*, *Trazabilidad caso→historia→test*

## Enlaces

- [[Historias de usuario y casos de uso]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Validación de requisitos]]
- [[Priorización y trazabilidad]]
- [[Cohn - User Stories Applied (2004)]]
- [[IEEE 830 - Especificación de requisitos de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[Definition of Done y Quality Gates]]