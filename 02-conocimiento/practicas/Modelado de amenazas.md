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
---


# Modelado de Amenazas

## Objetivo

El modelado de amenazas es un proceso estructurado para identificar, comprender y abordar las amenazas de seguridad a un sistema de software. Es una técnica de evaluación proactiva que ayuda a los equipos a pensar como un atacante y identificar vectores de ataque potenciales antes de que se exploiten. El objetivo es proporcionar una comprensión sistemática de las amenazas y vulnerabilidades del sistema, sus posibles impactos y las mitigaciones recomendadas.

## Alcance y Conceptos Clave

### Metodologías Principales

- **STRIDE**: Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege
- **PASTA**: Process, Attack Surface, Security and Compliance, Threat Identification, Attack Modeling, Analysis
- **Trike**: Enfoque basado en riesgos con tres capas: zonas de confianza, activos, y vulnerabilidades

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
5. **Documentar hallazgos**: Registros claros de amenazas e identificadas mitigaciones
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
- Mitigaciones: MFA, integridad/autenticidad de mensajes donde corresponda, cifrado en tránsito, límites de tasa y mínimo privilegio