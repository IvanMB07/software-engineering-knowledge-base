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

Los principios de seguridad son directrices universales y verdades fundamentales que guían el diseño, implementación y evaluación de sistemas de software seguros. A diferencia de las prácticas específicas que pueden variar por contexto, los principios son atemporales y aplicables independientemente de la tecnología, dominio o dominio de aplicación. Sirven como base para tomar decisiones de diseño que priorizan la seguridad como propiedad intrínseca del sistema.

## Principios Fundamentales

### 1. Principio de Mínimo Privilegio (PoLP)
- Los componentes del sistema deben tener solo los permisos necesarios para funcionar
- Reduce la superficie de ataque y el impacto de una compromisión
- Aplicar a usuarios, procesos, cuentas de servicio y permisos de acceso

### 2. Fallo seguro (Fail Secure / Fail Closed)
- Los componentes deben fallar de forma segura, no insegura
- Cuando falla un componente, debería entrar en un estado seguro o seguro por defecto
- Evitar revelar información sensible durante fallos

### 3. Profundidad en Capas (Defense in Depth)
- Implementar múltiples capas de seguridad para protección
- Si una capa falla, otras proporcionan defensa residual
- Incluir seguridad perimetral, de red, de aplicación y de datos

### 4. Seguridad por Defecto (Secure by Default)
- El sistema debe ser seguro "out of the box"
- Configuraciones inseguras deben requerir esfuerzo explícito para habilitar
- Los valores seguros deben ser los valores predeterminados

### 5. Diseño para Fallar Seguro
- Los mecanismos de recuperación deben mantener la seguridad
- Los sistemas degradados deben mantener protecciones básicas
- Evitar "fail-open" que abran acceso cuando fallan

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

### 9. Obscuridad No es Seguridad
- No confiar en la secreto del diseño como medida de seguridad
- La seguridad debe sostenerse incluso cuando el diseño es conocido
- La obscuridad puede complementar pero nunca reemplazar controles reales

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
- **Fail-Secure**: Fallo en servicio de sesión cierra sesión en lugar de mantener acceso
- **Defense in Depth**: Firewall de red + WAF + validación entrada + encriptación datos
- **Secure by Default**: Nueva cuenta tiene configuración privada por defecto, no pública