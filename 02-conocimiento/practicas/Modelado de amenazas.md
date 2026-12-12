---
tipo: practice
ambitos:
  - seguridad
  - metodologias
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 27001]]"
  - "[[NIST SP 800-30]]"
  - "[[OWASP Threat Modeling Cheat Sheet]]"
  - "[[Microsoft Threat Modeling Tool Documentation]]"
---


# Modelado de Amenazas

## Objetivo

El modelado de amenazas es un proceso estructurado para identificar y analizar amenazas, superficies de ataque, activos, posibles impactos y opciones de tratamiento de riesgo de un sistema. Ayuda al equipo a examinar cómo podría abusarse del diseño y a decidir mitigaciones, responsables y riesgo residual. Es una actividad iterativa que debe revisarse cuando cambian la arquitectura, los flujos de datos, las dependencias o el contexto de amenazas.

## Alcance y Conceptos Clave

### Metodologías Principales

- **STRIDE**: Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege
- **PASTA**: *Process for Attack Simulation and Threat Analysis*, enfoque de modelado orientado al riesgo que analiza objetivos de negocio, alcance técnico, descomposición de la aplicación, amenazas, vulnerabilidades, escenarios de ataque e impacto/riesgo.
- **Trike**: marco de modelado de amenazas orientado al riesgo que relaciona requisitos de seguridad, actores, activos y amenazas; su aplicación concreta depende de la versión y del método utilizado.

### Principios Fundamentales

1. Enfoque en el sistema completo, no solo el código
2. Pensamiento del atacante para anticipar vectores
3. Considerar amenazas físicas, lógicas, humanas y de la cadena de suministro según el alcance y el contexto
4. Proceso iterativo que evoluciona con el sistema
5. Accionable: registrar mitigaciones, responsables, riesgo residual y decisiones de aceptación

## Mejores Prácticas

1. **Involucrar partes interesadas**: Desarrolladores, arquitectos, equipos de operaciones y personal de seguridad
2. **Early start**: Comenzar en fases de arquitectura/diseño
3. **Usar plantillas**: Aplicar marcos establecidos (STRIDE, PASTA, Trike)
4. **Enfocarse en activos críticos**: Priorizar protección de los más valiosos
5. **Documentar hallazgos**: registrar amenazas, escenarios, mitigaciones, responsables, riesgo residual y decisiones de aceptación
6. **Revisar periódicamente**: Actualizar cuando hay cambios significativos

## Referencias

- [[OWASP Threat Modeling Cheat Sheet]]
- [[Microsoft Threat Modeling Tool Documentation]]
- [[NIST SP 800-30]] — evaluación de riesgos
- [[ISO-IEC 27001]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — seguridad del software

## Ejemplo de Aplicación

Para una aplicación web de comercio electrónico:
- Amenazas identificadas: spoofing en autenticación, tampering en datos de pedidos, information disclosure en detalles de tarjetas
- Mitigaciones: MFA, integridad/autenticidad de mensajes donde corresponda, cifrado en tránsito, límites de tasa y mínimo privilegio