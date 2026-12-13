---
tipo: architecture
ambitos: [arquitectura, distribuidos]
estado: draft
fuentes:
  - "[[Google SRE Book - Reliability]]"
  - "[[AWS Well-Architected - Reliability Pillar]]"
  - "[[Chaos Engineering - Principles]]"
---


# Fiabilidad, Disponibilidad y Recuperación

## Objetivo

Diseñar el sistema para que funcione dentro de condiciones especificadas, mantenga la disponibilidad requerida y pueda recuperarse tras fallos.

## Fiabilidad (Reliability)

### Métricas de Fiabilidad

- **MTBF (Mean Time Between Failures)**: Tiempo promedio entre fallos
- **MTTR**: tiempo medio hasta una condición de recuperación definida. Especificar si significa repair, recovery o resolution y documentar los eventos de inicio y fin.
- **Disponibilidad aproximada**: MTBF / (MTBF + MTTR) × 100% bajo un modelo de sistema reparable en régimen estable, con periodos de funcionamiento y reparación definidos. Para servicios reales suele ser más útil medir disponibilidad observada mediante SLI y ventanas explícitas.

### Niveles de Disponibilidad ("Nueves")

| Nivel | Disponibilidad | Tiempo inactivo por año |
|-------|---------------|------------------------|
| 1 nine | 90% | 36.5 días |
| 2 nines | 99% | 3.65 días |
| 3 nines | 99.9% | 8.76 horas |
| 4 nines | 99.99% | 52.56 minutos |
| 5 nines | 99.999% | 5.26 minutos |
| 6 nines | 99.9999% | 31.5 segundos |

## Estrategias de Alta Disponibilidad

### Redundancia

#### Redundancia Activa-Activa
- En una configuración activa-activa, varios nodos procesan tráfico simultáneamente.
- Balanceador de carga distribuye entre nodos
- Si un nodo falla, los demás pueden continuar atendiendo si conservan capacidad suficiente, el fallo se detecta y el tráfico se redirige correctamente.
- Requiere estado sincronizado o estado sin estado (stateless)

#### Redundancia Activa-Pasiva
- Un nodo primario recibe todo el tráfico
- Nodo secundario en espera (standby).
- Si el primario falla, un mecanismo de failover automático o manual puede transferir el servicio al secundario; hay que considerar detección, fencing, consistencia y riesgo de split-brain.

### Balanceo de Carga
- Distribuye tráfico entre múltiples instancias
- Puede ser L4 (TCP/UDP) o L7 (HTTP)
- Health checks para detectar instancias no saludables
- Ejemplos: NGINX, HAProxy, AWS ALB, Azure Load Balancer, Kubernetes Service

### Escalado Horizontal
- Agregar más instancias para aumentar capacidad
- Cada instancia es independiente (stateless)
- Auto-scaling basado en métricas (CPU, memoria, cola de mensajes)

## Recuperación ante Desastres (DR)

### RPO (Recovery Point Objective)
- Cantidad máxima de datos que se pueden perder
- Medido en tiempo (ej. "perder como máximo 1 hora de datos")
- En estrategias basadas en copias de seguridad, influye en la frecuencia y el tipo de respaldo; con replicación, journaling u otros mecanismos, el RPO depende también de su configuración y de la pérdida de datos tolerable.

### RTO (Recovery Time Objective)
- Tiempo máximo para restaurar el servicio tras un desastre
- Medido en tiempo (ej. "restaurar en menos de 4 horas")
- Determina la complejidad del plan de recuperación

### Estrategias de DR

| Estrategia | RTO | Costo | Descripción |
|------------|-----|-------|-------------|
| Backup and Restore | Generalmente mayor | Relativamente bajo | Restauración desde respaldos; depende del volumen de datos y de la automatización. |
| Pilot Light | Variable, normalmente mayor que warm standby | Medio | Recursos esenciales preparados en una región secundaria; requiere aprovisionar capacidad adicional. |
| Warm Standby | Variable, potencialmente menor | Medio-alto | Entorno reducido pero funcional en región secundaria que debe escalarse durante la recuperación. |
| Multi-Site Active-Active | Puede ser bajo, pero no cero | Alto | Servicio activo en varias regiones; exige resolver consistencia, enrutamiento, capacidad y fallos correlacionados. |

## Caos Engineering

### Qué es

Práctica de experimentar intencionalmente con fallos en un sistema para construir confianza en su capacidad para resistir condiciones turbulentas.

### Principios

1. **Construir un estado estable hipotético**: Definir cómo se ve el sistema cuando funciona normalmente
2. **Hipótesis**: El sistema continuará funcionando cuando inyectamos un fallo específico
3. **Inyectar fallos del mundo real**: Fallos de instancia, latencia de red, errores de servicio, etc.
4. **Validar o refutar**: Comparar el comportamiento real con el estado estable esperado
5. **Automatizar con límites**: programar experimentos repetibles después de validar hipótesis, alcance, blast radius, observabilidad, abort conditions y procedimientos de recuperación. No ejecutar experimentos en producción sin autorización y controles adecuados.

### Herramientas
- **Chaos Mesh**: Inyección de fallos en Kubernetes
- **Litmus**: Ingeniería del caos para Kubernetes
- **AWS Fault Injection Simulator**: Inyección de fallos en AWS
- **Gremlin**: Plataforma comercial de ingeniería del caos

## Patrones de Resiliencia

### Circuit Breaker
- Cuando un servicio falla repetidamente, el circuito se "abre" y las llamadas fallan rápidamente
- Después de un tiempo de espera, el circuito se "medio-abre" para probar si el servicio se recuperó
- Evita cascada de fallos y permite tiempo de recuperación

### Bulkhead
- Aislamiento de recursos para evitar que un fallo en un componente afecte a otros
- Separar pools de conexiones, hilos, memoria por servicio o tenant

### Timeout
- Límites de tiempo para llamadas a servicios externos
- Evita que una llamada lenta bloquee todo el sistema

### Retry con Backoff Exponencial
- Reintentar solo fallos transitorios y operaciones seguras para reintento (idempotentes o protegidas con claves de idempotencia).
- Aplicar espera creciente, límites de intentos y jitter para no sobrecargar un servicio degradado ni generar tormentas de reintentos.

### Fallback
- Proporcionar respuesta alternativa cuando el servicio principal falla
- Datos en caché, respuesta por defecto, servicio alternativo simplificado

### Rate Limiting
- Limitar número de solicitudes por cliente o tiempo
- Limita el consumo de recursos y complementa los controles de protección DDoS en el borde; no sustituye mitigaciones volumétricas.

## Referencias

- [Google SRE Book - Reliability](https://sre.google/sre-book/embracing-risk/)
- [Google SRE Book - Distributed Systems](https://sre.google/sre-book/distributed-systems/)
- [AWS Well-Architected Framework - Reliability](https://docs.aws.amazon.com/wellarchitected/latest/framework/reliability.html)
- [Microsoft Azure Well-Architected - Reliability](https://learn.microsoft.com/en-us/azure/architecture/framework/reliability/)
- [Chaos Engineering - Principles](https://principlesofchaos.org/)
- [Release It! - Michael T. Nygard](https://pragprog.com/titles/mnee2/release-it-second-edition/)

## Ejemplo de aplicación

Sistema de e-commerce con alta disponibilidad:

1. **Arquitectura**: microservicios en Kubernetes distribuidos entre varias zonas de disponibilidad, si la región y el servicio seleccionado las ofrecen.
2. **Balanceo**: AWS ALB distribuye tráfico entre instancias en diferentes AZs
3. **Base de datos**: despliegue Amazon RDS Multi-AZ con failover gestionado; comprobar el comportamiento de replicación y los objetivos de RPO/RTO de la modalidad concreta elegida.
4. **Caché**: Redis con replicación y failover configurados mediante el servicio o mecanismo elegido; la recuperación automática no debe asumirse por defecto.
5. **Mensajería**: RabbitMQ en clúster con colas replicadas y política de quorum/failover configurada según la topología.
6. **Circuit breaker**: Entre servicios para evitar cascadas de fallo
7. **Respaldos**: Snapshots diarios de BD, respaldos semanales de configuración
8. **RTO objetivo**: menos de 30 minutos ante un fallo de zona completa.
9. **RPO objetivo**: menos de 15 minutos de pérdida de datos.
10. **Chaos engineering**: pruebas de inyección de fallos en staging con una cadencia definida por riesgo y capacidad de recuperación.

Estos valores son objetivos de diseño del ejemplo, no garantías. Deben comprobarse mediante ejercicios de recuperación que incluyan dependencias, capacidad, integridad de datos y tiempos reales.

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Contenedores e infraestructura como código]]
- [[Incidentes y aprendizaje operativo]]
- [[Observabilidad logs, métricas y trazas]] — sin telemetría no se detecta la degradación ni se mide la disponibilidad real.
- [[Gestión de cambios y releases]] — muchos incidentes de disponibilidad proceden de despliegues; el control de cambios y el rollback reducen ese riesgo.
- [[Transacciones y consistencia]] — la recuperación tras un fallo debe preservar la consistencia de los datos.
