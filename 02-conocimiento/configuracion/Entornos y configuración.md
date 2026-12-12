---
tipo: configuration
ambitos: ["herramientas", "calidad"]
estado: draft
fuentes:
  - "[[12-Factor App]]"
  - "[[HashiCorp Vault Documentation]]"
  - "[[AWS Secrets Manager Documentation]]"
---

# Entornos y Configuración

## Objetivo

Crear, provisión y administrar los diferentes entornos donde se ejecuta el software (desarrollo, testing, staging, producción), separando la configuración del código para permitir cambios sin recompilar ni redeployar.

## Tipos de Entornos

### Desarrollo (Development)
- Entorno local del desarrollador
- Datos de prueba, sin restricciones de seguridad estrictas
- Cambios frecuentes, debugging habilitado

### Testing / QA
- Entorno para pruebas controladas
- Datos anonimizados o sintéticos
- Pruebas de integración, aceptación, seguridad

### Staging / Pre-producción
- Réplica lo más fiel posible de producción
- Usado para validación final antes del despliegue
- Pruebas de rendimiento, smoke tests post-despliegue

### Producción (Production)
- Entorno donde los usuarios finales interactúan con el sistema
- Datos reales, seguridad máxima, monitoreo activo
- Cambios solo a través del pipeline CI/CD aprobado

## Gestión de Configuración

### Principio de Configuración Separada del Código (12-Factor App)

> "Guarda la configuración en el entorno, no en el código"

La configuración incluye:
- URLs de bases de datos y servicios externos
- Credenciales y claves API
- Puertos y direcciones de red
- Banderas de características (feature flags)
- Niveles de logging

### Métodos de Gestión de Configuración

#### Variables de Entorno
- Estándar en la mayoría de plataformas
- Fácil de cambiar por entorno
- Riesgo: exposición accidental en logs o repositorios

#### Archivos de Configuración por Entorno
- `config.development.yaml`, `config.production.yaml`
- Cada entorno tiene su propio archivo
- Riesgo: múltiples archivos a mantener, posibilidad de confusión

#### Gestor de Secretos Dedicado
- HashiCorp Vault, AWS Secrets Manager, Azure Key Vault
- Acceso controlado, auditoría, rotación automática
- Recomendado para producción y credenciales sensibles

#### Config Maps y Secrets (Kubernetes)
- `ConfigMap`: Datos de configuración no sensibles
- `Secret`: Datos sensibles encriptados en reposo
- Montados como variables de entorno o archivos en contenedores

## Mejores Prácticas

### Separación de Preocupaciones
- El código no debe contener valores de configuración hardcodeados
- Usar valores por defecto solo para desarrollo local
- Toda configuración específica de entorno viene del entorno de ejecución

### Validación de Configuración
- Validar que todas las variables requeridas estén presentes al iniciar
- Tipos correctos (string, int, boolean, URL)
- Rangos válidos (puertos, timeouts, límites)

### No Exponer Secretos
- Nunca commitear archivos `.env` con valores reales
- Usar `.env.example` con valores placeholder
- Secret scanning en CI para detectar credenciales expuestas

### Consistencia entre Entornos
- Mantener entornos comparables en configuración y dependencias, documentando las diferencias justificadas (por ejemplo, escala, datos y credenciales).
- Diferencias solo en configuración (URLs, credenciales, escalas)
- Usar IaC para reproducir infraestructura y reducir desviaciones de configuración; validar el estado real y revisar los cambios propuestos.

### Versionado de Configuración
- Los archivos de configuración no sensibles van en control de versiones
- Los secretos se gestionan por separado
- Cambios de configuración pasan por revisión al igual que el código

## Ejemplo de aplicación

Aplicación Node.js con configuración por entorno:

```javascript
// config.js - validación de variables de entorno
const requiredEnv = ['DATABASE_URL', 'API_KEY', 'LOG_LEVEL', 'PORT'];

for (const env of requiredEnv) {
  if (!process.env[env]) {
    console.error(`Falta variable de entorno requerida: ${env}`);
    process.exit(1);
  }
}

module.exports = {
  databaseUrl: process.env.DATABASE_URL,
  apiKey: process.env.API_KEY,
  logLevel: process.env.LOG_LEVEL || 'info',
  port: parseInt(process.env.PORT) || 3000,
  featureFlags: {
    newCheckoutFlow: process.env.FEATURE_NEW_CHECKOUT === 'true'
  }
};
```

Archivo `.env.example`:
```
DATABASE_URL=postgres://user:pass@localhost:5432/db
API_KEY=tu-api-key-aqui
LOG_LEVEL=info
PORT=3000
FEATURE_NEW_CHECKOUT=false
```

## Referencias

- [12-Factor App - Config](https://12factor.net/config)
- [HashiCorp Vault Documentation](https://www.vaultproject.io/docs)
- [AWS Secrets Manager Documentation](https://docs.aws.amazon.com/secretsmanager/)
- [Azure Key Vault Documentation](https://learn.microsoft.com/en-us/azure/key-vault/)
- [Kubernetes ConfigMap and Secret](https://kubernetes.io/docs/concepts/configuration/)

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Gestión de secretos]]
- [[Contenedores e infraestructura como código]]