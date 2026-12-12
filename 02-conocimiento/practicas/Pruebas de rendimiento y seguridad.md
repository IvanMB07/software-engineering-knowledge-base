---
tipo: practice
ambitos: [calidad, seguridad, rendimiento]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[NIST SP 800-53]]"
  - "[[OWASP ZAP Documentation]]"
---


# Pruebas de rendimiento y seguridad

## Objetivo

Validar que el software cumple con los requisitos no funcionales de rendimiento (tiempo de respuesta, capacidad de carga, consumo de recursos, escalabilidad) y seguridad (autenticación, autorización, validación de entradas, protección de datos, resistencia a ataques) antes de llegar a producción. Estas pruebas se ejecutan de forma continua en entornos controlados para detectar regresiones y vulnerabilidades de forma temprana (*shift-left* en rendimiento y seguridad).

## Cuándo aplicarla

- **Pruebas de rendimiento:** antes de releases relevantes y tras cambios en rutas críticas, consultas de base de datos, integraciones o arquitectura. Pueden ejecutarse comprobaciones ligeras en CI y pruebas de carga completas en entornos representativos con una cadencia definida por riesgo y volumen. No ejecutar pruebas de estrés sobre producción sin un plan autorizado, límites de impacto y coordinación operativa.
- **Pruebas de seguridad:** integrar controles durante el desarrollo, antes de releases y tras cambios sensibles (control de acceso, secretos, validación de entradas o dependencias). La frecuencia de análisis recurrentes debe definirse según exposición, criticidad y obligaciones aplicables.

Ambas se aplican especialmente en sistemas que manejan datos sensibles, tienen requisitos de SLA de latencia o disponibilidad, o están expuestos a usuarios externos o Internet.

## Cómo aplicarla

**Pruebas de rendimiento:**

1. **Definir requisitos y SLA:** tiempo de respuesta por transacción, capacidad de solicitudes por segundo, volumen de usuarios concurrentes, consumo máximo de CPU/memoria/red.
2. **Seleccionar el tipo de prueba:** pruebas de carga (carga esperada), de estrés (más allá de la capacidad), de pico (cargas repentinas), de resistencia (*soak*, carga sostenida) y de escalabilidad.
3. **Preparar entorno representativo:** hardware, red y configuración similares a producción; datos realistas y volumen proporcional.
4. **Ejecutar y medir:** usar herramientas como JMeter, Gatling, k6, Locust o Artillery; recopilar tiempos de respuesta, percentiles (p95, p99), tasas de error y uso de recursos.
5. **Analizar cuellos de botella:** identificar consultas lentas, bloqueos de base de datos, fugas de memoria, serialización excesiva o llamadas en cadena a servicios externos.
6. **Establecer umbrales de no-regresión:** fallar el build si el tiempo de respuesta medio o el percentil p99 supera el umbral definido.

**Pruebas de seguridad:**

1. **Análisis estático de seguridad (*SAST*):** escanear código fuente en busca de vulnerabilidades comunes (inyección SQL, cross-site scripting, exposición de secretos, uso de funciones inseguras).
2. **Análisis de dependencias (*SCA*):** revisar librerías y paquetes en busca de vulnerabilidades conocidas (CVE) con herramientas como Dependabot, Snyk o OWASP Dependency-Check.
3. **Pruebas dinámicas (*DAST*):** lanzar ataques controlados contra la aplicación en ejecución (inyección, autenticación rota, configuración insegura de cabeceras HTTP).
4. **Pruebas de autenticación y autorización:** verificar que los controles de acceso se aplican en todos los endpoints, que las sesiones se invalidan correctamente y que no hay escalada de privilegios.
5. **Validación de entradas y salida:** comprobar saneamiento de datos de usuario, codificación de salida y protección contra ataques de inyección.
6. **Revisar configuración y secretos:** comprobar que no hay credenciales en el código ni en las imágenes; inyectar secretos desde un gestor aprobado o el almacén seguro de CI. Las variables de entorno pueden ser un mecanismo de entrega, pero no sustituyen la gestión de secretos y deben protegerse frente a exposición en procesos y logs. Revisar también las cabeceras de seguridad.

Las herramientas automatizadas de SAST, SCA y DAST aportan señales parciales; no sustituyen el modelado de amenazas, la revisión de diseño ni las pruebas manuales especializadas cuando el riesgo lo requiere.

## Señales de que funciona

- Las comprobaciones de rendimiento adecuadas al alcance del cambio se ejecutan en PR o release; las pruebas de carga completas siguen una cadencia basada en riesgo y capacidad del entorno.
- Los tiempos de respuesta y el consumo de recursos se mantienen dentro de los SLA definidos bajo carga esperada.
- Los avisos de dependencias se detectan, evalúan y priorizan antes de la release según exposición y criticidad; las excepciones y mitigaciones quedan documentadas.
- Los controles de detección no identifican secretos conocidos en el repositorio ni en los artefactos; se mantienen mecanismos de respuesta ante posibles exposiciones.
- Los hallazgos de seguridad tienen dueño, fecha de resolución y estado visible en el backlog del equipo.
- Los tests de seguridad cubren los flujos de autenticación, autorización y validación de entradas de los endpoints críticos.

## Enlaces

- [[MOC - Calidad y Testing]]
- [[MOC - Seguridad]]
- [[Diseño para la comprobabilidad]]
- [[Cobertura y límites de las métricas]]
- [[Revisión de código]]
- [[Integración continua y calidad automatizada]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[AWS Well-Architected - Reliability Pillar]]
