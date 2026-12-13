---
tipo: principle
ambitos:
  - arquitectura
  - calidad
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 27001]]"
  - "[[NIST SP 800-53]]"
  - "[[Saltzer and Schroeder 1975]]"
aliases:
  - "OWASP - Open Web Application Security Project"
---


# Principios de Seguridad

## Qué son

Los principios de seguridad son directrices generales que orientan el diseño, implementación y evaluación de sistemas de software. Ofrecen criterios reutilizables para tomar decisiones, pero su aplicación concreta depende del contexto, el modelo de amenazas, las obligaciones y los trade-offs del sistema.

## Principios Fundamentales

### 1. Principio de Mínimo Privilegio (PoLP)
- Los componentes del sistema deben tener solo los permisos necesarios para funcionar
- Reduce la superficie de ataque y el impacto de un compromiso de seguridad
- Aplicar a usuarios, procesos, cuentas de servicio y permisos de acceso

### 2. Fallo seguro y denegación por defecto (Fail Secure / Fail Closed)
- En controles de acceso, si no es posible verificar una autorización, la decisión habitual debe ser denegar el acceso.
- Los errores no deben revelar información sensible ni dejar operaciones parcialmente autorizadas.
- La respuesta ante fallos debe analizarse según el contexto: un cierre indiscriminado también puede crear riesgos de disponibilidad o seguridad física en sistemas críticos.

### 3. Profundidad en Capas (Defense in Depth)
- Implementar múltiples capas de seguridad para protección
- Si una capa falla, otras proporcionan defensa residual
- Incluir seguridad perimetral, de red, de aplicación y de datos

### 4. Seguridad por Defecto (Secure by Default)
- El sistema debería ofrecer una configuración inicial segura ("secure by default")
- Configuraciones inseguras deben requerir esfuerzo explícito para habilitar
- Los valores seguros deben ser los valores predeterminados

### 5. Recuperación y degradación segura
- Los mecanismos de recuperación deben conservar los controles esenciales y limitar privilegios.
- Los sistemas degradados deben definir qué funciones siguen disponibles y qué operaciones se suspenden.
- Las excepciones de disponibilidad deben diseñarse explícitamente, registrarse y someterse al análisis de amenazas.

### 6. Aislamiento y Separación de Deberes
- Separar funciones críticas para prevenir acciones maliciosas únicas
- Dividir responsabilidades entre diferentes roles/usuarios
- Usar zonas de confianza y segmentación de red

### 7. Uso adecuado de la criptografía
- Seleccionar algoritmos y protocolos criptográficos estandarizados y adecuados al riesgo y al caso de uso
- Gestionar claves, certificados y secretos mediante controles de ciclo de vida y acceso
- Evitar diseñar algoritmos criptográficos propios; revisar la configuración y las dependencias criptográficas

### 8. Principio de Economía de Mecanismo
- Mantener el sistema simple y mínimo
- Menos código y componentes significa menos superficie de ataque
- Evitar funcionalidades innecesarias

### 9. La oscuridad del diseño no sustituye la seguridad
- No depender del secreto del diseño como control principal.
- Los controles deben seguir siendo eficaces aunque el diseño y la arquitectura sean conocidos.
- Reducir la exposición de información operativa puede complementar otros controles, pero no sustituye autenticación, autorización, criptografía ni gestión de vulnerabilidades.

### 10. Mantenimiento y gestión de vulnerabilidades
- La seguridad es un proceso, no un estado final
- Evaluar y priorizar vulnerabilidades según exposición, explotabilidad e impacto
- Aplicar actualizaciones dentro de plazos definidos por la política de riesgo
- Mantener mecanismos de actualización y recuperación seguros

## Aplicación en el Ciclo de Vida

### Análisis de Requisitos
- Definir requisitos de seguridad claros y medibles
- Identificar activos que requieren protección
- Establecer tolerancias de riesgo

### Diseño
- Aplicar principios en decisiones de arquitectura
- Diseñar zonas de confianza y flujos de datos
- Definir controles de seguridad requeridos

### Implementación
- Aplicar principios en codificación y configuración
- Revisar código en busca de violaciones de principios
- Validar configuraciones contra principios

### Validación
- Probar que los principios están implementados
- Verificar que los controles funcionen como se espera
- Evaluar resistencia ante amenazas identificadas

## Referencias

- OWASP Software Security Initiative - Principles: https://owasp.org/www-project-software-security/
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)
- NIST SP 800-53 Rev. 5 - Security and Privacy Controls
- ISO/IEC 27002
- SWEBOK Section 13: Software Security

## Ejemplo de Aplicación

Sistema de banca en línea:
- **PoLP**: Microservicios de solo lectura tienen permisos solo lectura a BD
- **Fail-secure**: si el servicio de autorización no puede validar una sesión, la operación protegida se deniega; el comportamiento de recuperación se define según el riesgo y la disponibilidad requerida
- **Defense in Depth**: Firewall de red + WAF + validación entrada + cifrado de datos
- **Secure by Default**: Nueva cuenta tiene configuración privada por defecto, no pública

## Enlaces

- [[Autenticación y autorización]]
- [[Modelado de amenazas]]
- [[Gestión de secretos]]
- [[Validación de entradas]]
- [[Seguridad de dependencias y cadena de suministro]]
- [[Registro seguro y respuesta a incidentes]]
- [[Privacidad y minimización de datos]]
- [[MOC - Seguridad]]
- [[MOC - Arquitectura]]
- [[MOC - Calidad y Testing]]
