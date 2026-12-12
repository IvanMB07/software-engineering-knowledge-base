---
tipo: procedure
ambitos:
  - devops
  - infraestructura
  - seguridad
estado: draft
fuentes:
  - [[NIST SP 800-61 Rev. 2 - Computer Security Incident Handling Guide]]
  - [[ISO/IEC 27035 - Information security incident management]]
  - [[CIS Critical Security Controls - Control 17: Incident Response]]
---


# Registro Seguro y Respuesta a Incidentes

## Qué es

El registro seguro (secure logging) y la respuesta a incidentes son componentes críticos de la estrategia de seguridad de un sistema de software. El registro seguro consiste en capturar eventos y actividades del sistema de manera que proporcionen información útil para diagnóstico, monitoreo y seguridad, sin exponer datos sensibles. La respuesta a incidentes es el proceso estructurado para detectar, analizar y mitigar incidentes de seguridad de manera efectiva.

## Registro Seguro (Secure Logging)

### Objetivos del Registro Seguro

1. **Detectar actividades sospechosas**: Identificar patrones que indiquen intentos de ataque
2. **Diagnosticar fallos**: Proporcionar información para debugging y resolución de problemas
3. **Cumplimiento normativo**: Mantener registros para auditorías y requisitos legales
4. **Monitoreo operativo**: Visibilidad del estado y comportamiento del sistema

### Principios Fundamentales

#### 1. No Exponer Datos Sensibles en Logs
- Nunca logar contraseñas, tokens, claves API, PII (Personally Identifiable Information)
- Filtrar o masked datos sensibles antes de escribir en logs
- Usar placeholders genéricos en lugar de valores reales

#### 2. Formato Estructurado
- Logs en formato JSON para facilitar parsing y análisis
- Campos consistentes en toda la aplicación
- Incluir metadatos útiles: timestamp, nivel, servicio, request ID

#### 3. Niveles de Severidad
- **DEBUG**: Información detallada para desarrollo (nunca en producción con datos sensibles)
- **INFO**: Eventos normales de operación
- **WARN**: Situaciones inusuales pero no críticas
- **ERROR**: Fallos de operación que afectan funcionalidad
- **CRITICAL/FATAL**: Fallos graves que requieren atención inmediata

#### 4. Consistencia y Ubicación
- Logging centralizado cuando sea posible
- Múltiples destinos: archivos, syslog, servicios externos (ELK, Splunk, Datadog)
- Rotación de logs para gestión de espacio
- Retención adecuada según requisitos regulatorios

#### 5. Hora y Identificación
- Timestamps en formato ISO 8601 con zona horaria UTC
- Identificadores de request/correlation ID para rastrear flujos distribuidos
- Identificación de servicio/instancia para microservicios

### Qué Nunca Debe Ir en un Log

- Contraseñas y credenciales en texto plano
- Números de tarjetas de crédito o CNPJ/CPF
- Direcciones completas, teléfonos, emails de usuarios
- Tokens de acceso, refresh tokens, secretos cryptográficos
- Datos de tarjetas de credenciales de servicio
- Información de diagnóstico del sistema que revele vulnerabilidades

### Qué Debe Incluir

- Timestamp, nivel, nombre del logger, mensaje
- ID de request (correlation ID) para traceabilidad
- Usuario o servicio identificado (o "anonymous" si no autenticado)
- Endpoint o operación realizada
- Resultado: éxito, fallo, excepción
- Información suficiente para diagnóstico sin exponer secreto

## Implementación Práctica

### Ejemplo en Node.js/Express

```javascript
const winston = require('winston');
const { uuidv4 } = require('uuid');

// Configuration de logger estructurado
const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  defaultMeta: { service: 'api-service' },
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

// Middleware de logging seguro
app.use((req, res, next) => {
  const correlationId = req.headers['x-correlation-id'] || uuidv4();
  req.correlationId = correlationId;
  
  // Log de entrada de request (sin body sensible)
  logger.info({
    level: 'request',
    correlationId,
    method: req.method,
    url: req.originalUrl,
    ip: req.ip,
    userAgent: req.get('User-Agent')
  }, 'Request received');
  
  // Interceptar respuesta para logging seguro
  const originalSend = res.send;
  res.send = function(body) {
    logger.info({
      level: 'response',
      correlationId,
      method: req.method,
      url: req.originalUrl,
      statusCode: res.statusCode,
      responseTime: Date.now() - req.startTime
    }, 'Request completed');
    return originalSend.call(this, body);
  };
  
  next();
});

// Manejo de errores con logging seguro
app.use((err, req, res, next) => {
  logger.error({
    level: 'error',
    correlationId: req.correlationId,
    message: err.message,
    stack: process.env.NODE_ENV === 'development' ? err.stack : undefined
  }, 'Error occurred');
  
  // Nunca enviar stack trace al cliente
  res.status(500).json({ error: 'Internal server error' });
  next();
});
```

### Ejemplo en Python/FastAPI

```python
import logging
import uuid
import time
from fastapi import Request, HTTPException
from typing import Dict

# Configuración de logger estructurado
logger = logging.getLogger("secure-service")
logger.setLevel(logging.INFO)

formatter = logging.Formatter(json.dumps({
    "timestamp": "%(asctime)s",
    "level": "%(levelname)s",
    "correlation_id": "%(correlation_id)s",
    "service": "%(service_name)s",
    "message": "%(message)s"
}))

handler = logging.StreamHandler()
handler.setFormatter(formatter)
logger.addHandler(handler)

# Middleware de logging
@app.middleware("http")
async def logging_middleware(request: Request, call_next):
    correlation_id = str(uuid.uuid4())
    request.state.correlation_id = correlation_id
    
    # Procesar request
    start_time = time.time()
    response = await call_next(request)
    
    # Log estructurado
    process_time = time.time() - start_time
    logger.info(
        json.dumps({
            "correlation_id": correlation_id,
            "method": request.method,
            "path": request.url.path,
            "status_code": response.status_code,
            "process_time_ms": round(process_time * 1000, 2),
            "client_host": request.client.host
        })
    )
    
    return response
```

## Respuesta a Incidentes (Incident Response)

### Marco Estructurado (NIST SP 800-61 Rev. 2)

El marco NIST define cuatro fases principales:

#### 1. Preparation (Preparación)
- Políticas y procedimientos de respuesta a incidentes
- Capacitación del equipo de respuesta
- Herramientas y acceso necesario pre-configurado
- Mapas de activos y dependencias críticas
- Listas de contacto establecidas

#### 2. Identification (Identificación)
- Detección y reconocimiento de incidentes
- Clasificación por severidad e impacto
- Determinación del alcance y afectados
- Preservación de evidencias forenses
- Activación del plan de respuesta

#### 3. Containment (Contención)
- Acciones inmediatas para limitar el daño
- Aislamiento de sistemas afectados
- Preservación de evidencias durante el containment
- Decisión: containment a corto plazo vs. largo plazo
- Comunicación interna y externa según sea necesario

#### 4. Eradicación (Erradicación)
- Identificar causa raíz
- Remover componentes maliciosos o vulnerables
- Aplicar parches y actualizaciones
- Limpiar registros y restablecer sistemas afectados
- Verificar que la amenaza ha sido removida

#### 5. Recovery (Recuperación)
- Restablecer sistemas operativos de manera segura
- Monitorear para confirmar estabilidad
- Validar que funcionalidades regresan al normal
- Transición gradual de vuelos de recuperación a producción
- Validación posterior a recuperación

#### 6. Lessons Learned (Lecciones Aprendidas)
- Análisis post-incidente (Post-mortem)
- Documentar qué funcionó y qué no
- Actualizar políticas y procedimientos
- Mejorar detección y prevención
- Compartir información con comunidad/ISACs si aplica

### Equipo de Respuesta a Incidentes (CSIRT/SOC)

#### Roles y Responsabilidades

1. **Incident Commander**: Lidera la respuesta, toma decisiones estratégicas
2. **Technical Lead**: Análisis técnico, contención, erradicación
3. **Communications**: Comunicación interna/externas, relaciones públicas, legal
4. **Documentation**: Lleva registro de acciones, decisiones, evidencia
5. **Legal/Compliance**: Asesoramiento legal, notificaciones regulatorias
6. **HR**: Coordinación si el incidente involucra empleados internos

### Fases Operativas Típicas

#### Fase 1: Detección y Alerta
- Sistemas de monitoreo alertan sobre actividad sospechosa
- Analyst review alerts for false positives
- Confirmar que es un incidente real vs. ruido

#### Fase 2: Análisis Inicial
- Determinar qué sistemas/ dato están afectados
- Evaluar el vector de ataque
- Clasificar severidad (low, medium, high, critical)
- Asignar prioridad al incidente

#### Fase 3: Contención Temporal
- Aplicar parches temporales si es necesario
- Cambiar credenciales comprometidas
- Desactivar funcionalidades afectadas
- Aislar segmentos de red

#### Fase 4: Contención Permanente
- Decisión de mantener sistemas offline vs. restore
- Implementar soluciones permanentes
- Migración a sistemas alternativos si es necesario

#### Fase 5: Recuperación
- Restore desde backups conocidos-limpios
- Validar integridad de datos post-restore
- Monitorear durante ventana de recuperación
- Gradual retorno a operación normal

#### Fase 6: Post-Incidente
- Reunión de post-mortem (within 1-2 weeks)
- Documentación completa del incidente
- Actualización de planes de respuesta
- Comunicación a stakeholders afectados
- Notificaciones regulatorias si es requerido

## Métricas y KPIs

### Métricas de Detección
- **Tiempo medio para detectar (MTTD - Mean Time to Detect)**
- Número de alertas falsas positivas
- Cobertura de monitoreo

### Métricas de Respuesta
- **Tiempo medio para responder (MTTR - Mean Time to Respond)**
- **Tiempo medio para erradicar (MTTE - Mean Time to Eradicate)**
- **Tiempo medio para recuperar (MTTR - Mean Time to Recover, different context)**

### Métricas de Calidad
- Tasa de incidentes recurrentes
- Efectividad de acciones correctivas
- Satisfacción de stakeholders

## Herramientas Comunes

### Plataformas SIEM
- **Splunk**: Análisis y correlación de logs a gran escala
- **ELK Stack** (Elasticsearch, Logstash, Kibana): Código abierto
- **Sentinel**: Azure native SIEM
- **QRadar**: IBM Security QRadar
- **Splunk SOAR**: Automatización de respuestas

### Tools de Análisis Forense
- **Volatility**: Análisis de memoria volátil
- **Wireshark**: Análisis de tráfico de red
- **Sleuth Kit**: Análisis de sistemas de archivos
- **Procdump**: Volcado de memoria para análisis

### Plataformas de Automatización
- **Phantom / Demisto (Cortex XSOAR)**: Playbooks de respuesta automatizada
- **Swimlane**: Workflow de seguridad
- **TheHive**: Open source platform de incidentes

## Referencias

- NIST SP 800-61 Rev. 2 - Computer Security Incident Handling Guide: https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r2.pdf
- ISO/IEC 27035: https://www.iso.org/standard/62201.html - Information security incident management
- CIS Critical Security Controls, Control 17: Incident Response: https://www.ciscontrols.org/
- OWASP Incident Response: https://owasp.org/www-project-incident-response/
- SANS Institute Incident Response: https://www.sans.org/incident-handler-diary/
- GDPR Breach Notification Requirements: https://www.eugdpr.org/article-33.html

## Ejemplo de Aplicación

Para una plataforma SaaS empresarial:

### Configuración de logging seguro

1. **Log structure**: Todos los logs en JSON con campos: timestamp, level, service, correlation_id, message, user_id (hashteado), endpoint
2. **Sensitive data filtering**: Middleware que busca y enmascara patrones de tarjetas, tokens, passwords antes de logar
3. **Log retention**: 90 días en archivos, 1 año en archivo frío (S3 Glacier), indefinitely en SIEM para seguridad
4. **Alerting**: Umbrales automáticos: >5 errores 500 en 1 min, tasa de login fallida >100/hr, exportación de datos inusual

### Plan de respuesta a incidentes

1. **Preparación**: Equipo CSIRT trimestral, playbooks documentados, lista de contactos actualizada
2. **Identificación**: SIEM detecta patrón de exfiltración de datos, alerta generada
3. **Contención**: Bloquear IP sospechosa, invalidar tokens API, aislar base de datos
4. **Erradicación**: Identificar vulnerabilidad explotada, aplicar parche, rotar todas las credenciales
5. **Recuperación**: Restaurar desde backup del día anterior, validar integridad, monitorear 48h
6. **Lecciones learned**: Post-mortem con equipo, actualizar reglas de detección, mejorar logging

### Dashboard de operaciones

```
+-------------------------------------------+
| Security Operations Dashboard             |
|                                           |
| Alerts: 5 critical | 12 high | 34 medium |
|                                           |
| MTTD: 8 minutes | MTTR: 2.5 hours    |
|                                           |
| Active Incidents: 1 (in containment)    |
|                                           |
| Top Vectors: Phishing 40%, Brute Force 25%|
+-------------------------------------------+
```

## Mejores Prácticas Resumidas

### Registro Seguro
- [ ] Nunca logar contraseñas/tokens/secretos
- [ ] Formato estructurado (JSON) en todos lados
- [ ] Filtrar datos sensibles antes de logar
- [ ] Usar correlation IDs para traceabilidad distribuida
- [ ] Rotación y retención según política
- [ ] Logs centrales con acceso auditado

### Respuesta a Incidentes
- [ ] Plan documentado y probado regularmente
- [ ] Roles y responsabilidades claros
- [ ] Comunicación establecida (internal/external)
- [ ] Evidencia preservada durante todo el proceso
- [ ] Post-mortem con acciones concretas
- [ ] Actualización continua basada en lecciones aprendidas