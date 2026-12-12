---
tipo: configuration
ambitos: [herramientas, calidad]
estado: draft
fuentes:
  - "[[12-Factor App - Config]]"
  - "[[HashiCorp Vault Documentation]]"
  - "[[AWS Secrets Manager Documentation]]"
---

# Entornos y ConfiguraciÃ³n

## Objetivo

Crear, provisiÃ³n y administrar los diferentes entornos donde se ejecuta el software (desarrollo, testing, staging, producciÃ³n), separando la configuraciÃ³n del cÃ³digo para permitir cambios sin recompilar ni redeployar.

## Tipos de Entornos

### Desarrollo (Development)
- Entorno local del desarrollador
- Datos de prueba, sin restricciones de seguridad estrictas
- Cambios frecuentes, debugging habilitado

### Testing / QA
- Entorno para pruebas controladas
- Datos anonimizados o sintÃ©ticos
- Pruebas de integraciÃ³n, aceptaciÃ³n, seguridad

### Staging / Pre-producciÃ³n
- RÃ©plica lo mÃ¡s fiel posible de producciÃ³n
- Usado para validaciÃ³n final antes del despliegue
- Pruebas de rendimiento, smoke tests post-despliegue

### ProducciÃ³n (Production)
- Entorno donde los usuarios finales interactÃºan con el sistema
- Datos reales, seguridad mÃ¡xima, monitoreo activo
- Cambios solo a travÃ©s del pipeline CI/CD aprobado

## GestiÃ³n de ConfiguraciÃ³n

### Principio de ConfiguraciÃ³n Separada del CÃ³digo (12-Factor App)

> "Guarda la configuraciÃ³n en el entorno, no en el cÃ³digo"

La configuraciÃ³n incluye:
- URLs de bases de datos y servicios externos
- Credenciales y claves API
- Puertos y direcciones de red
- Banderas de caracterÃ­sticas (feature flags)
- Niveles de logging

### MÃ©todos de GestiÃ³n de ConfiguraciÃ³n

#### Variables de Entorno
- EstÃ¡ndar en la mayorÃ­a de plataformas
- FÃ¡cil de cambiar por entorno
- Riesgo: exposiciÃ³n accidental en logs o repositorios

#### Archivos de ConfiguraciÃ³n por Entorno
- `config.development.yaml`, `config.production.yaml`
- Cada entorno tiene su propio archivo
- Riesgo: mÃºltiples archivos a mantener, posibilidad de confusiÃ³n

#### Gestor de Secretos Dedicado
- HashiCorp Vault, AWS Secrets Manager, Azure Key Vault
- Acceso controlado, auditorÃ­a, rotaciÃ³n automÃ¡tica
- Recomendado para producciÃ³n y credenciales sensibles

#### Config Maps y Secrets (Kubernetes)
- `ConfigMap`: Datos de configuraciÃ³n no sensibles
- `Secret`: Datos sensibles encriptados en reposo
- Montados como variables de entorno o archivos en contenedores

## Mejores PrÃ¡cticas

### SeparaciÃ³n de Preocupaciones
- El cÃ³digo no debe contener valores de configuraciÃ³n hardcodeados
- Usar valores por defecto solo para desarrollo local
- Toda configuraciÃ³n especÃ­fica de entorno viene del entorno de ejecuciÃ³n

### ValidaciÃ³n de ConfiguraciÃ³n
- Validar que todas las variables requeridas estÃ©n presentes al iniciar
- Tipos correctos (string, int, boolean, URL)
- Rangos vÃ¡lidos (puertos, timeouts, lÃ­mites)

### No Exponer Secretos
- Nunca commitear archivos `.env` con valores reales
- Usar `.env.example` con valores placeholder
- Secret scanning en CI para detectar credenciales expuestas

### Consistencia entre Entornos
- Los entornos deben ser lo mÃ¡s similares posible
- Diferencias solo en configuraciÃ³n (URLs, credenciales, escalas)
- Usar IaC para garantizar consistencia de infraestructura

### Versionado de ConfiguraciÃ³n
- Los archivos de configuraciÃ³n no sensibles van en control de versiones
- Los secretos se gestionan por separado
- Cambios de configuraciÃ³n pasan por revisiÃ³n al igual que el cÃ³digo

## Ejemplo de aplicaciÃ³n

AplicaciÃ³n Node.js con configuraciÃ³n por entorno:

```javascript
// config.js - validaciÃ³n de variables de entorno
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

- [[01-mapas/MOC - Operaciones y DevOps]]
- [[GestiÃ³n de secretos]]
- [[Contenedores e infraestructura como cÃ³digo]]
