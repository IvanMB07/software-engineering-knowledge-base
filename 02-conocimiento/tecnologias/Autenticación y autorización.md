---
tipo: technology
ambitos: [tecnologias, seguridad]
estado: draft
fuentes:
  - "[[RFC 6749 - The OAuth 2.0 Framework]]"
  - "[[RFC 9700 - Best Current Practice for OAuth 2.0 Security]]"
  - "[[OWASP Authentication Cheat Sheet]]"
  - "[[NIST SP 800-63B - Digital Identity Guidelines]]"
---

# Autenticación y Autorización

## Introducción

La autenticación y la autorización son dos pilares fundamentales de la seguridad del software, a menudo confundidos pero con roles distintivos. La autenticación responde a "¿Quién eres?", mientras que la autorización responde a "¿Qué estás autorizado a hacer?". Juntas, forman el sistema de control de acceso que determina quién puede interactuar con el sistema y qué operaciones puede realizar.

## Autenticación

### Qué es

La autenticación es el proceso de verificar la identidad de un usuario, proceso o dispositivo que intenta acceder a un sistema. Es el mecanismo mediante el cual el sistema confirma que el sujeto es quien dice ser.

### Mecanismos Principales

#### Autenticación Basada en Conocimiento
- **Contraseñas/PINs**: El método más común, vulnerable a phishing, reuse y fuerza bruta
- **Patrones y respuestas de seguridad**: Menos seguras, a menudo como factor secundario

#### Autenticación Basada en Poseción
- **Tokens físicos**: Tarjetas inteligente, llaves USB (YubiKey, etc.)
- **Dispositivos móviles**: Autenticación a través de SMS, notificaciones push
- **Biometría física**: Huellas dactilares, reconocimiento facial, iris

#### Autenticación Basada en Característica
- **Biometría comportamental**: Patrón de escritura, dinámica de mouse
- **Señales contextuales**: ubicación aproximada, dispositivo y patrones de uso como señales de riesgo; no sustituyen un factor de autenticación independiente.

### Mejores Prácticas

1. **Password Hashing**: Usar bcrypt, scrypt o Argon2; nunca almacenar en texto plano
2. **Multi-Factor Authentication (MFA)**: Combinar al menos dos factores de categorías diferentes
3. **Protección contra intentos automatizados**: rate limiting, demoras progresivas, detección de patrones y recuperación segura; evitar bloqueos permanentes que faciliten denegación de servicio.
4. **Session Management**: IDs de sesión seguros, rotación, invalidación al logout
5. **Política de contraseñas**: longitud adecuada, comparación con listas de contraseñas comprometidas y ausencia de reglas de composición arbitrarias; aplicar cambios forzados cuando exista evidencia de compromiso o lo exija la política.
6. **Mitigación de automatización**: rate limiting, monitorización y controles adaptativos; CAPTCHA puede añadirse como señal o barrera complementaria.

### Errores Comunes

- Almacenar contraseñas en texto plano o con hashing débil
- No aplicar controles de velocidad, detección de automatización ni alertas ante intentos anómalos.
- Session fixation vulnerabilities
- Revelar mensajes de error que indiquen si el usuario existe
- Elegir almacenamiento de tokens según la arquitectura y el modelo de amenazas; evitar exponer tokens de larga duración al JavaScript del navegador y valorar cookies HttpOnly, Secure y SameSite junto con mitigaciones CSRF o un patrón BFF.

## Autorización

### Qué es

La autorización es el proceso de determinar si un usuario autenticado está permitido realizar una acción específica o acceder a un recurso en particular. Ocurre después de la autenticación exitosa.

### Modelos Principales

#### Control de Acceso Basado en Roles (RBAC)
- Los usuarios se asignan a roles
- Los roles tienen permisos asociados
- Simplifica gestión en sistemas con muchos usuarios y roles bien definidos

#### Control de Acceso Basado en Atributos (ABAC)
- Las decisiones se basan en atributos de usuario, recurso, entorno y acción
- Más flexible que RBAC para casos complejos y dinámicos
- Atributos pueden incluir: departamento, hora del día, ubicación, nivel de clearance

#### Control de Acceso Discretionario (DAC)
- El propietario del recurso decide quién puede acceder
- Común en sistemas de archivos tradicionales

#### Control de Acceso Obligatorio (MAC)
- Las decisiones basadas en etiquetas de clasificación y niveles de clearance
- Altamente restrictivo, usado en sistemas gubernamentales y militares

#### Control de Acceso Basado en Relaciones (ReBAC)
- Las decisiones se basan en relaciones entre entidades
- Común en aplicaciones modernas con relaciones jerárquicas

### Mejores Prácticas

1. **Verify on the server**: Nunca confiar en datos del cliente para autorización
2. **Deny by default**: Acceso denegado a menos que se conceda explícitamente
3. **Principle of Least Privilege**: Los usuarios tienen solo los permisos necesarios
4. **Fine-grained control**: Controlar accesos a nivel de recurso/operación, no solo pantalla
5. **Audit logging**: Registrar todos los intentos de acceso y decisiones
6. **Regular review**: Revisar y actualizar permisos periódicamente

### Patternes de Implementación

- **Authorization Middleware**: Capa centralizada que verifica permisos en todas las rutas
- **Policy-Based Access Control**: Definir políticas reutilizables para decisiones
- **Resource-Based Permissions**: Permisos asociados directamente al recurso

## Flujos Comunes

### Flujo de Autenticación + Autorización

1. Usuario presenta credenciales
2. Sistema verifica autenticidad (authentication)
3. Sistema determina qué puede hacer el usuario (authorization)
4. Sistema otorga o niega acceso al recurso solicitado
5. Se registra la acción para auditoría

### OAuth 2.0 y OpenID Connect

- **OAuth 2.0**: Framework para autorización delegada
- **OpenID Connect**: Capa de autenticación sobre OAuth 2.0
- **Flujos comunes**: Authorization Code con PKCE para clientes interactivos; Client Credentials para comunicación servicio a servicio; Device Authorization cuando el dispositivo no puede realizar un login web convencional. El grant Resource Owner Password Credentials no debe utilizarse en diseños nuevos según la guía de seguridad vigente.

## Referencias

- OWASP Authentication Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html
- OWASP Authorization Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html
- RFC 6749 - The OAuth 2.0 Framework
- RFC 8414 - The OAuth 2.0 Authorization Server-Directed Identity Protocol
- NIST SP 800-63B - Digital Identity Guidelines
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)

## Ejemplo de Aplicación

Sistema de gestión de proyectos empresarial:

**Autenticación**:
- Usuario ingresa usuario + contraseña
- Sistema verifica contra LDAP/Active Directory
- MFA opcional para administradores: token + huella dactilar

**Autorización**:
- **Usuario estándar**: Puede crear y editar sus propios proyectos
- **Gerente**: Puede ver y editar proyectos de su equipo
- **Administrador**: Puede gestionar todos los proyectos, usuarios y configuración
- **RBAC implementation**: Roles asignados al onboarding, revisados trimestralmente

**Control de acceso a recurso específico**:
- Proyecto ID 42: Solo miembros del equipo y gerente pueden editar
- Cualquier usuario autenticado puede ver resumen del proyecto