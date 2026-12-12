---
tipo: practice
ambitos:
  - ia
  - devops
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[AWS Well-Architected - Reliability Pillar]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
  - "[[ISO-IEC 42001 2023 - AI Management Systems]]"
aliases:
  - "Métricas DORA y SPACE"
  - "Métricas de calidad y DORA"
---


# DevOps, observabilidad y operaciones

## Objetivo

Unir desarrollo y operaciones en una cultura y conjunto de prácticas que automatizan la entrega de software (CI/CD), gestionan infraestructura como código y operan sistemas en producción con fiabilidad y velocidad, aplicando IA (AIOps y LLMs) para automatizar el análisis de telemetría, la detección de anomalías, el diagnóstico de causa raíz y la ejecución de runbooks. La observabilidad permite inferir el estado interno de un sistema a partir de sus salidas externas (logs, métricas y trazas distribuidas).

Desplegar rápido, detectar fallos antes que los usuarios y recuperarse en minutos se correlaciona directamente con el desempeño organizacional (métricas DORA) y con la experiencia del usuario.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Haya que reducir el tiempo de entrega de cambios y el *lead time* de despliegues.
- Los equipos necesiten detectar fallos antes de que los usuarios los reporten.
- Existan sistemas en producción sin instrumentación suficiente para inferir su estado interno.
- Se requiera automatizar tareas operativas repetitivas (*toil*) como despliegues, parcheo y copias de seguridad.
- Haya incidentes recurrentes con diagnóstico lento y alta fatiga de alertas.
- Sea necesario establecer SLO/SLI y presupuestos de error para priorizar fiabilidad sobre nuevas funcionalidades.

No aplicar esta práctica sin validación humana en el bucle (*human-in-the-loop*) para acciones de remediación, ni enviar telemetría con datos sensibles a modelos públicos sin anonimización y revisión legal.

## Cómo aplicarla

### Principios clave

1. **Automatiza todo lo repetible:** build, tests, despliegues, aprovisionamiento de infraestructura, parcheo y copias de seguridad.
2. **Entrega continua y pequeñas:** despliegues frecuentes de bajo tamaño reducen el radio de impacto y el riesgo de cada release.
3. **Infraestructura como código (IaC):** define infraestructura, redes y recursos con versión, revisables y testeables.
4. **Responsabilidad compartida:** el equipo que construye opera; los desarrolladores participan en guardia y post-mortems.
5. **SLO/SLI y presupuestos de error:** define objetivos de nivel de servicio; si se agota el presupuesto de error, detén el despliegue de nuevas features para priorizar fiabilidad.
6. **Despliegues seguros:** feature flags, despliegues canary/blue-green, rollback rápido y health checks (liveness/readiness/startup).
7. **Cultura blameless:** post-mortems sin culpas, enfocados en sistemas y procesos, no en personas.

### Mejores prácticas de observabilidad

- **Instrumenta con OpenTelemetry:** captura logs, métricas y trazas con un estándar vendor-neutral, con propagación de contexto (traceId/spanId) entre servicios.
- **Logs estructurados en JSON:** excluir contraseñas, tokens, secretos y datos de pago; minimizar los datos personales y seudonimizar identificadores cuando exista una necesidad operativa justificada. Incluir campos como `correlationId`, `userId` seudónimo, `service`, `level` y `message`.
- **Cuatro señales de oro (SRE):** latencia, tráfico, errores y saturación.
- **SLA/SLO/SLI:** SLI = indicador (ej. tasa de requests exitosos), SLO = objetivo (ej. 99.9% mensual), SLA = acuerdo contractual con consecuencias.
- **Alertas con umbrales significativos:** alerta sobre síntomas que afectan al usuario, no sobre métricas de infraestructura sin contexto; evita la fatiga de alertas.
- **Health checks:** endpoints `/health`, `/ready`, `/live` para que el orquestador gestione tráfico y reinicios.

### Mejores prácticas de operaciones

- **Runbooks y playbooks documentados** para incidentes comunes (base de datos no responde, despliegue fallido, certificado expirado).
- **Gestión de incidentes:** detección, triaje, contención, erradicación, recuperación y post-mortem (NIST SP 800-61).
- **MTTD/MTTR:** mide tiempo medio de detección y resolución; mejora continuamente.
- **FinOps:** visibilidad y control de costes de cloud; alertas de anomalía de gasto.
- **Seguridad operativa:** parcheo, gestión de secretos (no en código), control de acceso y auditoría.

### Enfoques de IA (AIOps y LLMs)

- **Detección de anomalías:** modelos de ML sobre series temporales de métricas para detectar desviaciones del comportamiento normal (estacionalidad incluida).
- **Correlación de incidentes:** agrupar alertas relacionadas y reducir ruido (*alert clustering*), vinculando trazas, logs y métricas de un mismo incidente.
- **Diagnóstico de causa raíz:** análisis de dependencias y trazas para sugerir el componente raíz probable.
- **Resumen de logs con LLM:** grandes volúmenes de logs se resumen en lenguaje natural; identificación de patrones de error recurrentes.
- **ChatOps / asistente de operaciones:** LLM integrado en Slack/Teams que responde sobre estado del sistema, ejecuta comandos de solo lectura y sugiere runbooks.
- **Remediación automatizada:** ejecución de acciones aprobadas (reiniciar servicio, escalar pods, rollback) con validación humana en el bucle.
- **Predicción de capacidad y escalado:** pronóstico de demanda para autoescalado proactivo y planificación de costes.
- **Generación de runbooks y documentación:** LLM redacta runbooks a partir de post-mortems y cambios de configuración.

### Herramientas de telemetría y operaciones

- **Recopilación/exportación:** OpenTelemetry (SDKs, Collector), Prometheus, Grafana Agent, Telegraf, AWS CloudWatch Agent, Azure Monitor, Google Cloud Operations.
- **Almacenamiento y visualización:** Prometheus + Grafana, Elastic Stack (Elasticsearch, Logstash, Kibana), Loki, Jaeger, Tempo, Datadog, New Relic, Dynatrace.
- **Alertas y respuesta:** Alertmanager (Prometheus), PagerDuty, Opsgenie, VictorOps, ServiceNow.
- **CI/CD y despliegue:** GitHub Actions, GitLab CI/CD, Jenkins, Azure DevOps, ArgoCD, Flux, Spinnaker.
- **Infraestructura como código:** Terraform, Pulumi, AWS CloudFormation, Bicep, Ansible, Helm, Kustomize.
- **AIOps:** Datadog Watchdog, Dynatrace Davis, New Relic AI, Splunk ITSI, Moogsoft, BigPanda, AWS DevOps Guru, Azure Monitor Autoscale/ML, Google Cloud Operations anomaly detection.

### Ejemplo de aplicación

**Escenario:** plataforma SaaS de pagos con microservicios (API Gateway, Payment Service, Fraud Service, base de datos, pasarela externa).

1. **Instrumentación:** OpenTelemetry instrumenta cada servicio; trazas atraviesan Gateway → Payment → Fraud → Pasarela → BD con `traceId` propagado.
2. **Telemetría:** métricas Prometheus (`payments_total`, `payments_errors_total`, `payment_duration_seconds`), logs JSON estructurados, dashboards Grafana con las cuatro señales de oro.
3. **SLO:** tasa de pagos exitosos ≥ 99.9% mensual; presupuesto de error consume alertas.
4. **Incidente:** AIOps detecta un pico de latencia p99 en Payment Service y correlaciona logs de errores de conexión a BD; el asistente de operaciones resume el suceso en Slack y sugiere el runbook "Base de datos lenta".
5. **Respuesta:** ingeniero de guardia revisa la sugerencia, hace failover a réplica (aprobación humana), y el servicio se recupera en minutos (MTTR bajo).
6. **Post-mortem:** post-mortem blameless documentado; se añade validación de configuración en CI y una alerta dedicada para Payment Service; LLM redacta el borrador del runbook actualizado.

## Señales de que funciona

- Despliegues pequeños y frecuentes con bajo *lead time* de cambios.
- Menor tasa de fallos en cambios y recuperación más rápida (menor MTTR).
- Problemas detectados antes del usuario mediante métricas de servicio y alertas basadas en SLO/SLI.
- Reducción del *toil* operativo: tareas repetitivas automatizadas con CI/CD, IaC y runbooks.
- Post-mortems blameless con acciones concretas y runbooks actualizados.
- Equipos con métricas DORA de élite: despliegues bajo demanda con tiempos de recuperación en minutos, no semanas.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[AWS Well-Architected - Reliability Pillar]]
