---
tipo: practice
ambitos:
  - seguridad
  - metodologias
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 27001]]"
  - "[[NIST SP 800-30]]"
  - "[[OWASP Threat Modeling Cheat Sheet]]"
  - "[[UcedaVelez y Morana 2015 - Risk Centric Threat Modeling]]"
---


# Modelado de Amenazas

## Objetivo

El modelado de amenazas es un proceso estructurado para identificar y analizar amenazas, superficies de ataque, activos, posibles impactos y opciones de tratamiento de riesgo de un sistema. Ayuda al equipo a examinar cómo podría abusarse del diseño y a decidir mitigaciones, responsables y riesgo residual. Es una actividad iterativa que debe revisarse cuando cambian la arquitectura, los flujos de datos, las dependencias o el contexto de amenazas.

## Alcance y Conceptos Clave

### Metodologías Principales

- **STRIDE**: Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege
- **PASTA**: *Process for Attack Simulation and Threat Analysis*, enfoque de modelado orientado al riesgo que analiza objetivos de negocio, alcance técnico, descomposición de la aplicación, amenazas, vulnerabilidades, escenarios de ataque e impacto/riesgo.

### Principios Fundamentales

1. Enfoque en el sistema completo, no solo el código
2. Pensamiento del atacante para anticipar vectores
3. Considerar amenazas físicas, lógicas, humanas y de la cadena de suministro según el alcance y el contexto
4. Proceso iterativo que evoluciona con el sistema
5. Accionable: registrar mitigaciones, responsables, riesgo residual y decisiones de aceptación

## Mejores Prácticas

1. **Involucrar partes interesadas**: Desarrolladores, arquitectos, equipos de operaciones y personal de seguridad
2. **Early start**: Comenzar en fases de arquitectura/diseño
3. **Usar plantillas**: aplicar marcos establecidos como STRIDE para clasificar amenazas y PASTA para un análisis orientado al riesgo.
4. **Enfocarse en activos críticos**: Priorizar protección de los más valiosos
5. **Documentar hallazgos**: registrar amenazas, escenarios, mitigaciones, responsables, riesgo residual y decisiones de aceptación
6. **Revisar periódicamente**: Actualizar cuando hay cambios significativos

## Referencias

- OWASP Threat Modeling: https://owasp.org/www-community/Threat_Modeling
- Microsoft Threat Modeling Tool: https://learn.microsoft.com/en-us/azure/security/fundamentals/threat-modeling
- NIST SP 800-30: Guide for Risk Assessments
- ISO/IEC 27001
- SWEBOK Section 13: Software Security

## Ejemplo de Aplicación

Para una aplicación web de comercio electrónico:
- Amenazas identificadas: spoofing en autenticación, tampering en datos de pedidos, information disclosure en detalles de tarjetas
- Mitigaciones: MFA, autorización por recurso, controles de integridad, tokenización/minimización de datos sensibles, cifrado cuando corresponda, límites de tasa y mínimo privilegio