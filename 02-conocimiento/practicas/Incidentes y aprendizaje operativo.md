---
tipo: practice
ambitos:
  - devops
  - gestion
estado: draft
fuentes:
  - "[[NIST SP 800-61 Rev. 3]]"
  - "[[ISO-IEC 27035]]"
  - "[[Google SRE Book - Postmortem Culture]]"
  - "[[GDPR - Reglamento General de Protección de Datos]]"
---


# Incidentes y Aprendizaje Operativo

## Objetivo

Detectar, responder, resolver y aprender de incidentes de seguridad o operacionales, convirtiendo cada evento en una oportunidad de mejora del sistema y de los procesos.

## Clasificación de Incidentes

### Por severidad

Los niveles SEV-1 a SEV-4 y sus tiempos de respuesta son un ejemplo de política interna, no una escala universal ni una exigencia de NIST. Cada organización debe definir umbrales, impacto, alcance, horarios de cobertura y escalado para sus servicios.

| Severidad | Definición | Objetivo de respuesta ilustrativo | Ejemplo |
|-----------|-----------|-------------------|---------|
| Crítica (SEV-1) | Servicio completamente caído o riesgo grave para datos/personas | Inmediato, según cobertura y plan de guardia (p. ej. 15 min) | Caída de producción, brecha de datos |
| Alta (SEV-2) | Funcionalidad crítica degradada, muchos usuarios afectados | Prioritario (p. ej. 1 hora) | API de pagos con errores intermitentes |
| Media (SEV-3) | Funcionalidad menor afectada, pocos usuarios | Según horario de soporte (p. ej. 4 horas) | Reporte de exportación fallando |
| Baja (SEV-4) | Problema cosmético o de bajo impacto | Planificado (p. ej. 24 horas) | Error tipográfico en UI |

### Por Tipo

- **Incidente de seguridad**: Brecha de datos, acceso no autorizado, malware, DDoS
- **Incidente de disponibilidad**: Caída de servicio, lentitud, corte de red
- **Incidente de integridad**: Datos corruptos, configuración incorrecta, despliegue fallido
- **Incidente de cumplimiento**: Violación de regulación, auditoría fallida

## Respuesta a Incidentes y NIST SP 800-61 Rev. 3

NIST SP 800-61 Rev. 3 es la referencia vigente y sustituye a la Rev. 2, integrando la respuesta a incidentes en la gestión del riesgo del Cybersecurity Framework 2.0. El siguiente flujo de cuatro fases se presenta como un modelo operativo práctico inspirado en el ciclo clásico de la Rev. 2; no debe interpretarse como una reproducción literal de la estructura de Rev. 3.

### Fase 1: Preparación
- **Plan de respuesta a incidentes**: Documento con procedimientos, roles, responsabilidades
- **Equipo de respuesta (CSIRT/SIRT)**: Roles definidos, lista de contactos, escalamiento
- **Herramientas**: Acceso a sistemas de monitoreo, logging, forense, comunicación
- **Comunicación**: Plantillas de notificación, contactos de stakeholders, canales de alerta
- **Capacitación**: Simulacros regulares, entrenamiento del equipo

### Fase 2: Detección y Análisis
- **Detección**: Monitoreo, alertas, reportes de usuarios, detección automática
- **Triaje**: Clasificar severidad, determinar alcance, asignar prioridad
- **Análisis**: Recopilar evidencias, determinar causa raíz, identificar sistemas afectados
- **Notificación**: Informar a stakeholders según plan de comunicación

### Fase 3: Contención, Erradicación y Recuperación

#### Contención
- Acciones inmediatas para limitar el daño
- Aislar sistemas afectados, bloquear IPs maliciosas, deshabilitar cuentas comprometidas
- Preservar evidencias para análisis forense

#### Erradicación
- Identificar y remover la causa raíz
- Aplicar parches, eliminar malware, corregir configuraciones

#### Recuperación
- Restaurar sistemas a operación normal
- Validar integridad de datos y funcionalidad
- Monitoreo intensivo post-recuperación

### Fase 4: Actividad Post-Incidente

#### Reunión de Post-Mortem (Blameless Post-Mortem)
- **Objetivo**: Aprender, no culpar
- **Participantes**: Todo el equipo involucrado, stakeholders relevantes
- **Enfoque**: Factores contribuyentes, no individuos
- **Resultado**: Lista de acciones de mejora con propietarios y fechas

#### Documentación del Incidente
- Cronología de eventos
- Impacto en usuarios y negocio
- Acciones tomadas y resultados
- Causa raíz y factores contribuyentes
- Lecciones aprendidas y acciones correctivas

## Comunicación durante Incidentes

### Canales de Comunicación
- **Interno**: Slack/Teams canal dedicado, llamadas de conferencia, email
- **Externo a usuarios**: Página de estado (status page), email, notificaciones in-app
- **Externo a regulators/partners**: Según requisitos legales y contractuales

### Plantillas de Comunicación

#### Notificación Inicial
- Qué está pasando, impacto en usuarios, qué se está haciendo, cuándo se dará la siguiente actualización

#### Actualización Periódica
- Estado actual del incidente, acciones en curso, estimación de tiempo de resolución, nuevo impacto

#### Resolución
- Incidente resuelto, resumen de causa raíz, acciones de seguimiento planeadas, disculpa por el impacto

## Runbooks y Playbooks

### Ejemplo Runbook: Base de datos no responde

```
Título: Base de datos no responde
Severidad: Crítica (SEV-1)

Síntomas:
- Errores 503 en todas las llamadas a API
- Consultas a BD tardan > 30s o fallan

Pasos de respuesta:
1. Verificar estado de la instancia RDS en consola AWS
2. Revisar CloudWatch métricas: CPU, conexiones, IOPS
3. Verificar si hay proceso bloqueado en BD
4. Si la instancia está caída, comprobar el estado de la réplica, su retraso, la consistencia de los datos y las condiciones del proveedor antes de ejecutar el failover autorizado.
5. Si hay procesos bloqueados, identificar las consultas y evaluar su impacto; terminarlas solo siguiendo el procedimiento y la autorización definidos para el servicio.
6. Monitorear recuperación y validar con tests de smoke

Contactos:
- DBA de guardia: +XX XXX XXX XXX
- Equipo de infraestructura: canal #infra-alertas

Escalamiento:
- Si no se resuelve en 30 min, escalar a CTO
- Si impacto > 1 hora, notificar a dirección de producto
```

## Aprendizaje Operativo

### Métricas de Incidentes

- **MTTD (Mean Time To Detect)**: Tiempo promedio para detectar un incidente
- **Tiempo de resolución**: tiempo desde la declaración del incidente hasta que se considera resuelto según criterios documentados. Si se usa MTTR, indicar explícitamente si significa repair, response, resolve o recovery y mantener esa definición.
- **Frecuencia de incidentes**: Número de incidentes por período
- **Tasa de repetición**: % de incidentes que se repiten por misma causa

### Ciclo de Mejora Continua

1. **Detectar**: Incidente ocurre y se detecta
2. **Responder**: Equipo responde y resuelve el incidente
3. **Analizar**: Post-mortem identifica causa raíz y factores contribuyentes
4. **Mejorar**: Acciones correctivas se implementan
5. **Reducir la probabilidad de recurrencia**: implementar cambios correctivos y comprobar su eficacia.

### Cultura de Aprendizaje

- **Blameless**: No buscar culpables, enfocarse en sistemas y procesos
- **Transparencia**: Compartir post-mortems dentro de la organización
- **Seguridad psicológica**: Los equipos pueden reportar errores sin miedo
- **Documentación**: Todo incidente deja un registro y acciones de mejora

## Notificación de Brechas de Seguridad (GDPR)

- **Notificación a la autoridad**: cuando la violación pueda entrañar un riesgo para los derechos y libertades, notificar sin dilación indebida y, cuando sea posible, dentro de las 72 horas desde que el responsable tenga constancia.
- **Comunicación a las personas afectadas**: si es probable que la violación entrañe un alto riesgo, comunicarla sin dilación indebida, salvo las excepciones previstas en el RGPD.
- **Contenido de notificación**: Naturaleza del breach, datos afectados, medidas tomadas, información de contacto

## Referencias

- [NIST SP 800-61 Rev. 2 - Computer Security Incident Handling Guide](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r2.pdf)
- [ISO/IEC 27035 - Information security incident management](https://www.iso.org/standard/62201.html)
- [Google SRE Book - Postmortem Culture](https://sre.google/sre-book/postmortem-culture/)
- [Incident Response - SANS Institute](https://www.sans.org/incident-handler-diary/)
- [GDPR Article 33 - Breach Notification](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0679)

## Ejemplo de aplicación

Plataforma SaaS con incidente de salida:

**Incidente**: API Gateway devolviendo errores 502 durante 45 minutos

**Detección**: Alertas de Prometheus (tasa de error > 5%) + reporte de usuarios

**Respuesta**:
1. Ingeniero de guardia recibe alerta a las 14:03
2. Abre canal #incidentes en Slack, declara SEV-2
3. Identifica que el problema es en el servicio de autenticación
4. Hace rollback a versión anterior del servicio de auth a las 14:18
5. Servicio se recupera gradualmente, tasa de error vuelve a cero a las 14:25

**Post-mortem**:
- Causa raíz: Cambio de configuración de tiempo de conexión a base de datos de auth
- Factor contribuyente: Falta de validación de configuración en CI
- Factor contribuyente: No había alerta específica para el servicio de auth
- Acciones:
  1. Agregar validación de configuración en pipeline CI (equipo de plataforma, 2 semanas)
  2. Crear alerta dedicada para servicio de auth (SRE, 1 semana)
  3. Documentar procedimiento de rollback en runbook (equipo de backend, 3 días)
  4. Simulacro de respuesta a incidentes trimestral (CTO, próximo trimestre)

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Fiabilidad, disponibilidad y recuperación]]
- [[Gestión de cambios y releases]]
- [[Registro seguro y respuesta a incidentes]] — procedimiento operativo de respuesta a incidentes.
- [[Revisiones y retrospectivas]] — las revisiones posteriores a incidentes son una forma de aprendizaje.
- [[Observabilidad logs, métricas y trazas]] — la telemetría es la fuente de evidencia para analizar un incidente.
