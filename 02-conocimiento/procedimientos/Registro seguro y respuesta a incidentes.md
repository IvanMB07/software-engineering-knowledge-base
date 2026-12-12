---
tipo: procedure
ambitos:
  - devops
  - infraestructura
  - seguridad
estado: validated
revisado: 2026-12-12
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
- **CRITICAL/FATAL**: fallos graves que requieren atención inmediata; los nombres y umbrales de severidad dependen del sistema de logging y de la política operativa.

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
- Números de tarjetas de pago y números de documento o identificadores nacionales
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
const { v4: uuidv4 } = require('uuid');

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  defaultMeta: { service: 'api-service' },
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

// Middleware: genera un identificador propio y registra metadatos minimizados.
app.use((req, res, next) => {
  const correlationId = uuidv4();
  const startedAt = Date.now();
  req.correlationId = correlationId;

  res.on('finish', () => {
    logger.info('http_request_completed', {
      correlationId,
      method: req.method,
      path: req.path, // Evita registrar query strings que pueden contener datos sensibles.
      statusCode: res.statusCode,
      durationMs: Date.now() - startedAt
    });
  });

  res.setHeader('X-Correlation-ID', correlationId);
  next();
});

// Middleware de errores: registra una categoría, no el mensaje potencialmente sensible.
app.use((err, req, res, next) => {
  logger.error('request_failed', {
    correlationId: req.correlationId,
    errorType: err.name
  });

  if (res.headersSent) return next(err);
  return res.status(500).json({ error: 'Internal server error' });
});
```

El ejemplo genera el identificador en el servidor. Registrar este middleware antes de las rutas y el middleware de errores después de ellas. Si se decide aceptar un identificador recibido en una cabecera de un proxy de confianza, debe validarse su formato y longitud y el proxy debe eliminar valores enviados directamente por clientes. Para trazas distribuidas, propagar contexto W3C Trace Context/OpenTelemetry en lugar de generar un identificador independiente en cada salto. No registrar cuerpos, query strings ni cabeceras completas por defecto.

### Ejemplo en Python/FastAPI

```python
import json
import logging
import time
import uuid

from fastapi import Request

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("secure-service")

@app.middleware("http")
async def logging_middleware(request: Request, call_next):
    correlation_id = str(uuid.uuid4())
    request.state.correlation_id = correlation_id
    started_at = time.perf_counter()

    try:
        response = await call_next(request)
    except Exception as exc:
        logger.error(json.dumps({
            "event": "request_failed",
            "correlation_id": correlation_id,
            "path": request.url.path,
            "error_type": type(exc).__name__
        }))
        raise

    logger.info(json.dumps({
        "event": "http_request_completed",
        "correlation_id": correlation_id,
        "method": request.method,
        "path": request.url.path,
        "status_code": response.status_code,
        "duration_ms": round((time.perf_counter() - started_at) * 1000, 2)
    }))
    response.headers["X-Correlation-ID"] = correlation_id
    return response
```

El ejemplo evita registrar el cuerpo de la petición, la cadena de consulta y la dirección IP del cliente. La configuración de producción debe definir además el destino, la rotación, el control de acceso y la retención de los logs.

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
- El analista revisa las alertas y descarta falsos positivos con criterios documentados.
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
- Revisión posterior dentro del plazo definido por la política de incidentes, cuando la contención y preservación de evidencias permitan un análisis útil.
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
- **Tiempo medio hasta la respuesta (MTTA o métrica equivalente definida por la organización)**.
- **Tiempo medio hasta la contención** y **tiempo medio hasta la erradicación**, con eventos de inicio y fin definidos.
- **Tiempo medio de recuperación (MTTR)**. Evitar reutilizar la misma sigla para responder, reparar y recuperar; documentar la definición utilizada.

### Métricas de Calidad
- Tasa de incidentes recurrentes
- Efectividad de acciones correctivas
- Satisfacción de stakeholders

## Herramientas Comunes

### Plataformas SIEM
- **Splunk**: Análisis y correlación de logs a gran escala
- **ELK Stack** (Elasticsearch, Logstash, Kibana): Código abierto
- **Microsoft Sentinel**: servicio SIEM/SOAR de Microsoft.
- **QRadar**: IBM Security QRadar
- **Splunk SOAR**: Automatización de respuestas

### Tools de Análisis Forense
- **Volatility**: Análisis de memoria volátil
- **Wireshark**: Análisis de tráfico de red
- **Sleuth Kit**: Análisis de sistemas de archivos
- **ProcDump (Sysinternals)**: captura de volcados de proceso para análisis controlado.

### Plataformas de Automatización
- **Splunk SOAR (antes Phantom)** y **Cortex XSOAR (antes Demisto)**: plataformas de automatización y orquestación de respuestas.
- **Swimlane**: Workflow de seguridad
- **TheHive**: Open source platform de incidentes

## Referencias

- NIST SP 800-61 Rev. 3 - Incident Response Recommendations and Considerations for Cybersecurity Risk Management: https://csrc.nist.gov/pubs/sp/800/61/r3/final
- NIST SP 800-61 Rev. 2 - Computer Security Incident Handling Guide (referencia histórica): https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r2.pdf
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
4. **Alerting (valores ilustrativos)**: definir umbrales para errores 500, fallos de login y exportaciones inusuales a partir del volumen, la línea base, el riesgo y la capacidad del equipo; las cifras deben calibrarse y no copiarse como umbrales universales.

### Plan de respuesta a incidentes

1. **Preparación**: equipo CSIRT definido, playbooks documentados, lista de contactos actualizada y ejercicios de simulación con una cadencia proporcional al riesgo (por ejemplo, trimestral).
2. **Identificación**: SIEM detecta patrón de exfiltración de datos, alerta generada
3. **Contención**: bloquear o limitar el origen cuando la evidencia y la arquitectura lo permitan, invalidar tokens comprometidos y aislar componentes afectados mediante una decisión coordinada; no depender únicamente del bloqueo de IP.
4. **Erradicación**: identificar la vulnerabilidad explotada, aplicar la corrección y rotar o revocar credenciales afectadas y otras que puedan haberse expuesto.
5. **Recuperación**: seleccionar un punto de restauración que satisfaga el RPO y sea anterior a la posible persistencia del atacante; validar integridad y consistencia, recuperar de forma gradual y monitorizar según el plan de recuperación.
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