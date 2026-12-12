---
tipo: procedure
ambitos:
  - devops
  - infraestructura
  - seguridad
estado: draft
fuentes:
  - "[[NIST SP 800-61 Rev. 3]]"
  - "[[NIST SP 800-61 Rev. 2]]"
  - "[[ISO-IEC 27035]]"
  - "[[GDPR - Reglamento General de Protección de Datos]]"
  - "[[CIS Critical Security Controls - Control 17: Incident Response]]"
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
- No registrar contraseñas, tokens de autenticación, claves API, claves privadas ni secretos.
- Minimizar los datos personales en los logs; cuando exista una necesidad justificada, utilizar identificadores seudónimos y controles de acceso, retención y auditoría.
- Filtrar o enmascarar datos sensibles antes de escribirlos en logs y evitar incluir payloads completos por defecto.

#### 2. Formato Estructurado
- Preferir logs estructurados (JSON es una opción habitual) para facilitar su procesamiento.
- Mantener campos y niveles consistentes en toda la aplicación.
- Incluir metadatos útiles y minimizados: timestamp, nivel, servicio y request/correlation ID.

#### 3. Niveles de Severidad
- **DEBUG**: Información detallada para diagnóstico; si se habilita en producción, limitar alcance, acceso y retención, y excluir secretos y datos sensibles.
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

### Datos que deben excluirse de los logs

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
  
  // No exponer stack traces ni detalles internos al cliente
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

### Referencia vigente: NIST SP 800-61 Rev. 3

NIST SP 800-61 Rev. 3 sustituye a la Rev. 2 e integra la respuesta a incidentes en la gestión del riesgo de ciberseguridad del NIST Cybersecurity Framework 2.0. Es la referencia principal para orientación vigente; el ciclo clásico de la Rev. 2 se conserva a continuación como modelo histórico y operativo.

### Ciclo clásico de cuatro fases (NIST SP 800-61 Rev. 2, histórico)

#### 1. Preparation (Preparación)
- Definir políticas, procedimientos, roles y criterios de escalado.
- Capacitar al equipo y preparar herramientas, accesos y contactos.
- Mantener inventarios de activos, servicios y dependencias críticas.

#### 2. Detection and Analysis (Detección y análisis)
- Detectar y validar señales de actividad sospechosa.
- Clasificar el incidente según impacto, alcance y criticidad.
- Preservar evidencias y documentar la cronología de decisiones.
- Determinar sistemas, identidades y datos potencialmente afectados.

#### 3. Containment, Eradication and Recovery (Contención, erradicación y recuperación)
- Contener el impacto mediante aislamiento, segmentación o revocación de credenciales.
- Erradicar la causa y la persistencia maliciosa; aplicar correcciones y validar su eficacia.
- Recuperar desde estados conocidos y confiables, comprobar integridad y monitorizar la vuelta al servicio.
- Preservar logs y evidencias durante todo el proceso; no eliminarlos como parte de la limpieza del sistema.

#### 4. Post-Incident Activity (Actividad posterior al incidente)
- Realizar una revisión posterior sin enfoque punitivo y documentar lecciones aprendidas.
- Actualizar controles, detecciones, planes y formación.
- Compartir información con comunidades o ISACs cuando proceda y esté autorizado.

### Equipo de Respuesta a Incidentes (CSIRT/SOC)

#### Roles y Responsabilidades

1. **Incident Commander**: Lidera la respuesta, toma decisiones estratégicas
2. **Technical Lead**: Análisis técnico, contención, erradicación
3. **Communications**: Comunicación interna/externas, relaciones públicas, legal
4. **Documentation**: Lleva registro de acciones, decisiones, evidencia
5. **Legal/Compliance**: Asesoramiento legal, notificaciones regulatorias
6. **HR**: Coordinación si el incidente involucra empleados internos

## Flujo Operativo de Ejemplo

Los pasos siguientes son una secuencia operativa ilustrativa que una organización puede adaptar; no constituyen una taxonomía adicional definida por NIST.

#### Paso 1: Detección y Alerta
- Sistemas de monitoreo alertan sobre actividad sospechosa
- Analyst review alerts for false positives
- Confirmar que es un incidente real vs. ruido

#### Paso 2: Análisis Inicial
- Determinar qué sistemas/ dato están afectados
- Evaluar el vector de ataque
- Clasificar severidad (low, medium, high, critical)
- Asignar prioridad al incidente

#### Paso 3: Contención Temporal
- Aplicar parches temporales si es necesario
- Cambiar credenciales comprometidas
- Desactivar funcionalidades afectadas
- Aislar segmentos de red

#### Paso 4: Contención Permanente
- Decisión de mantener sistemas offline vs. restore
- Implementar soluciones permanentes
- Migración a sistemas alternativos si es necesario

#### Paso 5: Recuperación
- Restore desde backups conocidos-limpios
- Validar integridad de datos post-restore
- Monitorear durante ventana de recuperación
- Gradual retorno a operación normal

#### Paso 6: Post-Incidente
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
- RGPD, artículos 33 y 34 (notificación de violaciones de seguridad): [[GDPR - Reglamento General de Protección de Datos]]

## Ejemplo de Aplicación

Para una plataforma SaaS empresarial:

### Configuración de logging seguro

1. **Log structure**: En este ejemplo se utilizan logs estructurados con timestamp, level, service, correlation_id, message, un identificador de usuario seudónimo y endpoint.
2. **Sensitive data filtering**: Middleware que excluye secretos y minimiza o enmascara datos personales y financieros antes de registrar eventos.
3. **Log retention**: Definir plazos diferenciados según finalidad, sensibilidad, requisitos legales y necesidad operativa; evitar retención indefinida sin una base y justificación documentadas.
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