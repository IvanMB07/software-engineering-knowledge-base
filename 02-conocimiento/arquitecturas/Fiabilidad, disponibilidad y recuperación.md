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
- **MTTR (Mean Time To Repair)**: Tiempo promedio para reparar tras un fallo
- **Disponibilidad**: MTBF / (MTBF + MTTR) × 100%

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

#### Redundanza Activa-Activa
- En una configuración activa-activa, varios nodos procesan tráfico simultáneamente.
- Balanceador de carga distribuye entre nodos
- Si un nodo falla, los otros continúan atendiendo
- Requiere estado sincronizado o estado sin estado (stateless)

#### Redundanza Activa-Pasiva
- Un nodo primario recibe todo el tráfico
- Nodo secundario en espera (standby)
- Si el primario falla, el secundario toma el control (failover)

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
- Determina la frecuencia de respaldos

### RTO (Recovery Time Objective)
- Tiempo máximo para restaurar el servicio tras un desastre
- Medido en tiempo (ej. "restaurar en menos de 4 horas")
- Determina la complejidad del plan de recuperación

### Estrategias de DR

| Estrategia | RTO | Costo | Descripción |
|------------|-----|-------|-------------|
| Backup and Restore | Alto | Bajo | Respaldos regulares, restauración en caso de desastre |
| Pilot Light | Medio | Medio | Conjunto mínimo de recursos esenciales preparado en una región secundaria |
| Warm Standby | Bajo | Medio-alto | Versión reducida pero funcional en región secundaria |
| Multi-Site Active-Active | Casi cero | Alto | Sistema completo en múltiples regiones simultáneamente |

## Caos Engineering

### Qué es

Práctica de experimentar intencionalmente con fallos en un sistema para construir confianza en su capacidad para resistir condiciones turbulentas.

### Principios

1. **Construir un estado estable hipotético**: Definir cómo se ve el sistema cuando funciona normalmente
2. **Hipótesis**: El sistema continuará funcionando cuando inyectamos un fallo específico
3. **Inyectar fallos del mundo real**: Fallos de instancia, latencia de red, errores de servicio, etc.
4. **Validar o refutar**: Comparar el comportamiento real con el estado estable esperado
5. **Automatizar**: Ejecutar experimentos de caos continuamente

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
- Reintentar operaciones fallidas con espera creciente entre intentos
- Evitar sobrecargar un servicio ya degradado
- Jitter para evitar retry storms

### Fallback
- Proporcionar respuesta alternativa cuando el servicio principal falla
- Datos en caché, respuesta por defecto, servicio alternativo simplificado

### Rate Limiting
- Limitar número de solicitudes por cliente o tiempo
- Protege contra sobrecarga y ataques de denegación de servicio

## Referencias

- [Google SRE Book - Reliability](https://sre.google/sre-book/embracing-risk/)
- [Google SRE Book - Distributed Systems](https://sre.google/sre-book/distributed-systems/)
- [AWS Well-Architected Framework - Reliability](https://docs.aws.amazon.com/wellarchitected/latest/framework/reliability.html)
- [Microsoft Azure Well-Architected - Reliability](https://learn.microsoft.com/en-us/azure/architecture/framework/reliability/)
- [Chaos Engineering - Principles](https://principlesofchaos.org/)
- [Release It! - Michael T. Nygard](https://pragprog.com/titles/mnee2/release-it-second-edition/)

## Ejemplo de aplicación

Sistema de e-commerce con alta disponibilidad:

1. **Arquitectura**: Microservicios en Kubernetes en 3 zonas de disponibilidad (AZs)
2. **Balanceo**: AWS ALB distribuye tráfico entre instancias en diferentes AZs
3. **Base de datos**: Amazon RDS Multi-AZ con replicación síncrona
4. **Caché**: Redis con replicación y failover automático
5. **Mensajería**: RabbitMQ en clúster con colas replicadas
6. **Circuit breaker**: Entre servicios para evitar cascadas de fallo
7. **Respaldos**: Snapshots diarios de BD, respaldos semanales de configuración
8. **RTO**: < 30 minutos para recuperar de fallo de zona completa
9. **RPO**: < 15 minutos para pérdida de datos
10. **Chaos engineering**: Pruebas mensuales de inyección de fallos en staging

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Contenedores e infraestructura como código]]
- [[Observabilidad: logs, métricas y trazas]]
- [[Incidentes y aprendizaje operativo]]