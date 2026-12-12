---
tipo: technology
ambitos: [tecnologias, seguridad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[RFC 6749 - The OAuth 2.0 Framework]]"
  - "[[RFC 9700 - Best Current Practice for OAuth 2.0 Security]]"
  - "[[OWASP Authentication Cheat Sheet]]"
  - "[[OWASP Password Storage Cheat Sheet]]"
  - "[[OpenID Connect Core 1.0]]"
  - "[[NIST SP 800-63B - Digital Identity Guidelines]]"
---

# Autenticación y Autorización

## Introducción

La autenticación y la autorización son dos pilares fundamentales de la seguridad del software, a menudo confundidos pero con roles distintivos. La autenticación responde a "¿Quién eres?", mientras que la autorización responde a "¿Qué estás autorizado a hacer?". Juntas, forman el sistema de control de acceso que determina quién puede interactuar con el sistema y qué operaciones puede realizar.

## Autenticación

### Qué es

La autenticación es el proceso de verificar la identidad de un usuario, proceso o dispositivo que intenta acceder a un sistema. Es el mecanismo mediante el cual el sistema confirma que el sujeto es quien dice ser.

### Mecanismos Principales

#### Autenticación basada en conocimiento
- **Contraseñas y secretos memorizados**: factor de conocimiento vulnerable a phishing, reutilización y fuerza bruta. Un PIN local puede actuar como secreto de activación de un autenticador, no necesariamente como credencial remota.
- **Preguntas y respuestas de seguridad (KBA):** no utilizarlas como factor de autenticación; las respuestas suelen ser adivinables o investigables. La recuperación de cuenta requiere un proceso independiente y robusto.

#### Autenticación basada en posesión
- **Autenticadores físicos**: tarjetas inteligentes y llaves de seguridad, por ejemplo FIDO2.
- **Dispositivos o aplicaciones autenticadoras**: dispositivos registrados que generan códigos OTP o aprueban desafíos criptográficos, según el protocolo.
- **SMS/PSTN**: canal restringido y menos resistente a phishing y ataques de redirección; no debe tratarse como equivalente a una llave de seguridad o a un autenticador criptográfico resistente al phishing.

#### Autenticación basada en inherencia
- **Biometría física:** huellas dactilares, reconocimiento facial o iris.
- **Biometría comportamental:** patrones de escritura u otras características de comportamiento, cuando se evalúen con controles apropiados.
- La biometría no debe tratarse como secreto compartido ni como autenticador remoto independiente; puede activar localmente un autenticador físico criptográfico, según el perfil de garantía aplicable, y debe existir una alternativa adecuada ([[NIST SP 800-63B]]).

#### Señales contextuales
- Ubicación aproximada, dispositivo y patrones de uso pueden alimentar una evaluación de riesgo adaptativa; por sí solos no constituyen un factor de autenticación independiente.

### Mejores Prácticas

1. **Almacenamiento de contraseñas**: preferir Argon2id; considerar scrypt si no está disponible; reservar bcrypt para sistemas heredados y PBKDF2 para entornos que requieran implementaciones validadas FIPS. Utilizar una sal única y parámetros de coste medidos en el entorno objetivo; no almacenar contraseñas en texto plano ni usar hashes rápidos genéricos ([[OWASP Password Storage Cheat Sheet]]).
2. **Multi-Factor Authentication (MFA):** combinar factores de categorías diferentes y priorizar autenticadores resistentes al phishing para accesos de alto riesgo.
3. **Protección contra intentos automatizados**: rate limiting, demoras progresivas, detección de patrones y recuperación segura; evitar bloqueos permanentes que faciliten denegación de servicio.
4. **Session Management**: IDs de sesión seguros, rotación, invalidación al logout
5. **Política de contraseñas:** cuando se adopta NIST SP 800-63B-4 como referencia, exigir al menos 15 caracteres para contraseña como único factor y al menos 8 cuando forma parte de MFA; permitir longitudes máximas amplias, bloquear contraseñas comunes o comprometidas y no imponer reglas arbitrarias de composición ni cambios periódicos rutinarios. Adaptar el perfil a las obligaciones aplicables ([[NIST SP 800-63B]]).
6. **Mitigación de automatización**: rate limiting, monitorización y controles adaptativos; CAPTCHA puede añadirse como señal o barrera complementaria.

### Errores Comunes

- Almacenar contraseñas en texto plano o con hashing débil
- No aplicar controles de velocidad, detección de automatización ni alertas ante intentos anómalos.
- Vulnerabilidades de fijación de sesión (*session fixation*)
- Revelar mensajes de error que indiquen si el usuario existe
- Elegir almacenamiento de tokens según la arquitectura y el modelo de amenazas; evitar exponer tokens de larga duración al JavaScript del navegador y valorar cookies HttpOnly, Secure y SameSite junto con mitigaciones CSRF o un patrón BFF.

## Autorización

### Qué es

La autorización es el proceso de decidir si un sujeto puede realizar una acción sobre un recurso. Suele evaluarse después de establecer la identidad del sujeto, que puede ser una persona, servicio o carga de trabajo; no depende necesariamente de un inicio de sesión humano.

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

1. **Verificar en el servidor**: no confiar en datos enviados por el cliente para decidir autorizaciones.
2. **Deny by default**: Acceso denegado a menos que se conceda explícitamente
3. **Principle of Least Privilege**: Los usuarios tienen solo los permisos necesarios
4. **Fine-grained control**: Controlar accesos a nivel de recurso/operación, no solo pantalla
5. **Registro de auditoría**: registrar decisiones de autorización y operaciones sensibles según el riesgo, sin incluir contraseñas, tokens ni otros secretos.
6. **Regular review**: Revisar y actualizar permisos periódicamente

### Patrones de implementación

- **Authorization Middleware**: Capa centralizada que verifica permisos en todas las rutas
- **Policy-Based Access Control**: Definir políticas reutilizables para decisiones
- **Resource-Based Permissions**: Permisos asociados directamente al recurso

## Flujos Comunes

### Flujo de Autenticación + Autorización

1. El sujeto presenta un autenticador o una identidad de servicio
2. El sistema verifica la identidad (authentication)
3. Sistema determina qué puede hacer el usuario (authorization)
4. Sistema otorga o niega acceso al recurso solicitado
5. Se registra la acción para auditoría

### OAuth 2.0 y OpenID Connect

- **OAuth 2.0**: marco de autorización delegada para obtener acceso limitado a recursos.
- **OpenID Connect (OIDC)**: capa de identidad y autenticación construida sobre OAuth 2.0; utiliza un ID Token para comunicar el resultado de autenticación ([[OpenID Connect Core 1.0]]).
- **Flujos comunes**: Authorization Code con PKCE para clientes interactivos; Client Credentials para comunicación servicio a servicio; Device Authorization cuando el dispositivo no puede realizar un login web convencional. El grant Resource Owner Password Credentials no debe utilizarse en diseños nuevos según la guía de seguridad vigente.

## Referencias

- OWASP Authentication Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html
- OWASP Authorization Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html
- RFC 6749 - The OAuth 2.0 Framework
- OpenID Connect Core 1.0
- NIST SP 800-63B - Digital Identity Guidelines
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)

## Ejemplo de Aplicación

Sistema de gestión de proyectos empresarial:

**Autenticación**:
- Usuario ingresa usuario + contraseña
- Sistema verifica contra LDAP/Active Directory
- MFA exigido para administradores: autenticador criptográfico de posesión, activado localmente mediante biometría del dispositivo cuando el perfil lo permita. La biometría no se envía al servidor como contraseña.

**Autorización**:
- **Usuario estándar**: Puede crear y editar sus propios proyectos
- **Gerente**: Puede ver y editar proyectos de su equipo
- **Administrador**: Puede gestionar todos los proyectos, usuarios y configuración
- **RBAC implementation**: Roles asignados al onboarding, revisados trimestralmente

**Control de acceso a recurso específico**:
- Proyecto ID 42: Solo miembros del equipo y gerente pueden editar
- Cualquier usuario autenticado puede ver resumen del proyecto