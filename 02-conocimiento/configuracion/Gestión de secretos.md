---
tipo: configuration
ambitos: [herramientas, calidad]
estado: draft
fuentes:
  - "[[HashiCorp Vault Documentation]]"
  - "[[AWS Secrets Manager Documentation]]"
  - "[[OWASP Secrets Management Cheat Sheet]]"
aliases:
  - "Gestión de secretos"
---

# Gestión de Secretos

## Qué son

La gestión de secretos se refiere al proceso de manejar de manera segura información sensible, credenciales, claves criptográficas, tokens y otros datos confidenciales que los sistemas de software necesitan para autenticarse y comunicarse. Los "secretos" incluyen contraseñas, claves API, certificados digitales, tokens de acceso, cadenas de conexión a bases de datos y cualquier otro dato que, si se expone, podría comprometer la seguridad del sistema.

## Por qué es crítica

- **Superficie de ataque**: Las credenciales hardcodeadas son una de las vulnerabilidades más comunes
- **Rotación y ciclo de vida**: algunos secretos tienen caducidad; la frecuencia de rotación debe responder al tipo de credencial, la exposición, la política y la capacidad de transición segura. Ante una filtración sospechada o confirmada, revocar o rotar con prioridad.
- **Acceso distribuido**: Los microservicios y aplicaciones en la nube necesitan acceder a secretos de manera segura
- **Conformidad:** marcos como GDPR, HIPAA y PCI DSS pueden imponer obligaciones sobre protección y acceso a información sensible, según su ámbito de aplicación.
- **Prevención de filtraciones**: Secretos expuestos en repositorios, logs o variables de entorno

## Desafíos Comunes

1. **Hardcoding**: Contraseñas y claves escritas directamente en el código fuente
2. **Variable de entorno insegura**: Secretos en archivos .env que se commitean accidentalmente
3. **Gestión manual**: Rotación manual que se olvida o retrasa
4. **Acceso amplio**: Un servicio con acceso a todos los secretos en lugar de solo los necesarios
5. **Almacenamiento inseguro**: Archivos de texto plano, repositorios git, notes de aplicación

## Arquitectura de Gestión de Secretos

### Flujos de Trabajo Típicos

1. **Almacenamiento centralizado**: Usar un gestor de secretos dedicado en lugar de distribuirlos
2. **Inyección en tiempo de ejecución**: Los secretos se inyectan solo cuando se necesitan, no se almacenan permanentemente en la aplicación
3. **Control de acceso**: Los secretos están protegidos por políticas de acceso estrictas
4. **Auditoría y monitoreo**: Se registran accesos y usos de secretos

### Patternes de Implementación

#### External Secret Management
- Almacenamiento en HashiCorp Vault, AWS Secrets Manager, Azure Key Vault, Google Secret Manager
- Acceso a través de APIs o sidecar containers
- Rotación automática y gestión de versiones cuando el servicio y su configuración lo soporten

#### Cloud-Native Solutions
- Kubernetes Secrets: los valores se representan codificados en Base64, lo que no equivale a cifrado; configurar cifrado en reposo, RBAC restrictivo y controles de acceso al API server.
- AWS Secrets Manager integración con ECS/EKS
- Azure Managed Identities for service-to-service authentication

#### DevOps Integration
- secret scanning en CI/CD pipelines
- Pre-commit hooks to detect leaked credentials
- Automated rotation scripts

## Mejores Prácticas

### 1. Nunca almacenar secretos en código
- No commitar contraseñas, tokens o claves a repositorios
- No usar variables de entorno en archivos de configuración commiteados
- Usar .gitignore para excluir archivos de configuración locales

### 2. Usar un gestor de secretos dedicado
- **HashiCorp Vault**: Almacenamiento, rotación, revocación de secretos
- **AWS Secrets Manager**: Integración nativa con servicios AWS
- **Azure Key Vault**: Integración con entorno Microsoft
- **Google Secret Manager**: Integración con Google Cloud Platform

### 3. Principio de Mínimo Privilegio para secretos
- Cada servicio solo tiene acceso a los secretos que necesita
- Políticas de acceso por ruta, no acceso global a todo el almacén
- Revocar acceso cuando cambien los equipos o responsabilidades

### 4. Rotación y ciclo de vida de secretos
- Definir una política según tipo de secreto, exposición, caducidad, obligaciones y capacidad de rotación del sistema; no existe un intervalo universal aplicable a todos los secretos.
- Rotar o revocar tras sospecha de exposición, cambio de responsables, modificación de permisos o expiración.
- Coordinar la distribución de versiones y el despliegue de consumidores para evitar interrupciones; automatizar cuando el sistema soporte una transición segura.

### 5. Encriptación en reposo y en tránsito
- Proteger los secretos en reposo mediante algoritmos aprobados y gestión de claves acorde con la política criptográfica de la organización.
- Transporte seguro mediante TLS 1.2 o TLS 1.3 según la política criptográfica; preferir TLS 1.3 cuando sea compatible.
- Rotación de claves de encriptación del propio almacén

### 6. Acceso basado en identidad
- Usar identidades gestionadas (IAM, IAM roles) en lugar de credenciales estáticas
- Kubernetes Service Accounts con permisos limitados
- Cloud provider identities for native integration

### 7. Logging y monitoreo
- Registrar intentos de acceso a secretos (sin exponer el secreto en sí)
- Alertar sobre patrones de acceso inusuales
- Auditar quién accedió a qué secreto y cuándo

### 8. Secret scanning continuo
- Escaneo automático en cada commit y pull request
- Herramientas: git-secrets, truffleHog, detect-secrets
- Bloquear builds ante secretos confirmados con alta confianza y disponer de un proceso de revisión para falsos positivos.

## Integración con CI/CD

### Pipeline seguro
```yaml
# Ejemplo conceptual - no usar secretos reales
# En el job que contiene estos steps, conceder solo contents: read e id-token: write.
steps:
  - name: Import database secret
    id: fetch-secret
    uses: hashicorp/vault-action@<SHA_COMPLETO_VERIFICADO>
    with:
      url: ${{ vars.VAULT_ADDR }}
      method: jwt
      role: github-actions-ci
      secrets: |
        secret/data/database/credentials password | DATABASE_PASSWORD
      # Configurar la confianza OIDC en Vault y un rol de mínimo privilegio.
      # Sustituir el marcador por el SHA completo verificado de la versión elegida.
  
  - name: Run tests
    env:
      DATABASE_PASSWORD: ${{ steps.fetch-secret.outputs.DATABASE_PASSWORD }}
    run: ./run-tests.sh
```

### Pre-deployment validation
- Verificar que ningún secreto hardcodeado se incluye en el despliegue
- Validar que las políticas de acceso son correctas

## Referencias

- HashiCorp Vault Documentation: https://www.vaultproject.io/docs
- AWS Secrets Manager Documentation: https://docs.aws.amazon.com/secretsmanager/
- Azure Key Vault Documentation: https://learn.microsoft.com/en-us/azure/key-vault/
- Google Secret Manager Documentation: https://cloud.google.com/secret-manager
- OWASP Secrets Management Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html
- CNCF Secret Management Landscape: https://landscape.cncf.io/management-category?category=secret-management
- NIST SP 800-57 Guidelines for Key Management: https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-57pt1r4.pdf

## Ejemplo de Aplicación

Para una arquitectura de microservicios de comercio electrónico:

1. **Servicio de catálogo** necesita: Clave de acceso a base de datos, token de servicio a proveedor de imágenes
2. **Servicio de pagos** necesita: Clave de API de pasarela de pago, certificado SSL del cliente
3. **Servicio de notificaciones** necesita: Token de servicio a servicio de mensajería

**Implementación con HashiCorp Vault**:
- Cada microservicio solicita sus secretos a través de su identidad de servicio
- Vault otorga acceso solo a los secretos necesarios por servicio
- Credenciales dinámicas de base de datos con TTL limitado cuando el motor y la aplicación lo soporten; si se utilizan credenciales estáticas, definir una cadencia de rotación basada en riesgo y probar la transición. No asumir que 24 horas es un intervalo universal.
- Audit log registra cada petición de secreto

**Políticas de ejemplo**:
```
# Servicio de pagos - política Vault
path "database/payments/*" {
  capabilities = ["read"]
}
path "secrets/payment-gateway/*" {
  capabilities = ["read", "list"]
}
```

## Herramientas Recomendadas

- **HashiCorp Vault**: Enterprise-grade, multi-cloud
- **AWS Secrets Manager**: Nativo AWS, gestión simplificada
- **Azure Key Vault**: servicio de gestión de secretos y claves integrado con Azure.
- **Google Secret Manager**: Nativo GCP, API simple
- **1Password Connect**: Para equipos pequeños a medianos
- **Doppler**: Gestión de configuraciones multiplataforma

## Enlaces

- [[Autenticación y autorización]]
- [[Principios de seguridad]]
- [[Modelado de amenazas]]
- [[Seguridad de dependencias y cadena de suministro]]
- [[Manejo de errores]]
- [[Entornos y configuración]]
- [[MOC - Seguridad]]
- [[MOC - Operaciones y DevOps]]
- [[Registro seguro y respuesta a incidentes]] — los secretos no deben aparecer en registros.
