---
tipo: procedure
ambitos:
  - calidad
  - devops
  - infraestructura
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Continuous Integration - Martin Fowler]]"
  - "[[The State of DevOps Report (DORA)]]"
  - "[[12-Factor App]]"
  - "[[DORA Software Delivery Performance Metrics]]"
aliases:
  - "Build, integración y despliegue continuos"
---

# Build, Integración y Despliegue Continuos (CI/CD)

## Objetivo

Integrar cambios de código con frecuencia en una rama compartida y verificar cada integración mediante builds y pruebas automatizadas. La entrega continua deja cada cambio aprobado listo para producción; el despliegue continuo automatiza también su paso a producción. El despliegue a staging y las aprobaciones dependen del flujo adoptado.

## Integración Continua (CI)

### Componentes del Pipeline CI

1. **Build**: Compilar código, resolver dependencias, generar artefactos
2. **Pruebas automatizadas**: Unitarias, integración, estáticas, de seguridad
3. **Análisis estático**: Linting, revisión de vulnerabilidades, complejidad ciclomática
4. **Empaquetado**: Crear imágenes de contenedores, binarios, paquetes

### Mejores Prácticas CI

- **Integración frecuente**: integrar cambios pequeños con frecuencia; el intervalo adecuado depende del tamaño del equipo, el riesgo y la estrategia de ramas.
- **Feedback rápido**: mantener una duración que permita recibir feedback útil pronto; el objetivo temporal debe medirse y acordarse según la suite y el contexto, no asumirse como umbral universal.
- **Rama principal desplegable**: mantener main en un estado desplegable como objetivo operativo; bloquear integraciones cuando fallen las comprobaciones críticas.
- **Fallo rápido**: Si falla el build, parar y corregir antes de continuar
- **Paralelismo**: Ejecutar pruebas independientes en paralelo para reducir tiempo

## Despliegue Continuo (CD)

### Niveles de CD

1. **Continuous Delivery**: los cambios quedan listos para desplegarse en producción; la promoción se mantiene bajo control del equipo y puede requerir una aprobación o acción explícita.
2. **Continuous Deployment**: cada cambio que supera los controles acordados se despliega automáticamente a producción sin una aprobación manual por release.

### Estrategias de Despliegue

#### Blue-Green Deployment
- Dos entornos equivalentes (blue y green), con configuración, capacidad y dependencias suficientemente compatibles para el cambio.
- Desplegar nueva versión en green, probar, luego cambiar tráfico
- Reversión del tráfico hacia blue cuando el estado y la compatibilidad de datos lo permitan; las migraciones irreversibles pueden impedir un rollback inmediato.

#### Canary Deployment
- Desplegar nueva versión a un pequeño porcentaje de usuarios
- Monitorear métricas, expandir gradualmente si todo va bien
- Rollback si se detectan anomalías

#### Rolling Update
- Reemplazar instancias gradualmente una por una
- Mantener capacidad durante el despliegue

## Ejemplo de Pipeline (GitHub Actions)

```yaml
name: CI/CD Pipeline

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-24.04
    steps:
      # Ejemplo esquemático: fijar las acciones a versiones y SHA completos
      # revisados según la política de cadena de suministro del repositorio.
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - uses: actions/setup-node@<SHA_COMPLETO_VERIFICADO>
        with:
          node-version: '24'
      - run: npm ci
      - run: npm test
      - run: npm run lint

  build:
    needs: test
    runs-on: ubuntu-24.04
    # Publicar solo desde eventos de confianza; no exponer credenciales a PRs de forks.
    if: github.event_name == 'push' && github.ref == 'refs/heads/main'
    permissions:
      contents: read
      id-token: write
    steps:
      # Ejemplo esquemático: fijar cada acción a un SHA completo verificado.
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - run: docker build -t mi-registro/app:${{ github.sha }} .
      # Autenticar aquí con OIDC/workload identity y el mecanismo específico del registro.
      # El push no funcionará hasta configurar esa autenticación. mi-registro es placeholder.
      - run: docker push mi-registro/app:${{ github.sha }}

  deploy:
    needs: build
    runs-on: ubuntu-24.04
    if: github.ref == 'refs/heads/main'
    environment: staging
    permissions:
      contents: read
      id-token: write
    steps:
      # Configurar kubectl y el contexto del clúster mediante autenticación OIDC
      # y la acción específica del proveedor antes de ejecutar el despliegue.
      # Este ejemplo usa kubectl set image para actualizar staging.
      # En un flujo GitOps, sustituir el comando por un commit que actualice
      # el manifiesto versionado y dejar que Argo CD/Flux reconcilie el clúster.
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - run: kubectl set image deployment/app app=mi-registro/app:${{ github.sha }}
```

## Métricas de rendimiento de entrega (DORA)

DORA utiliza cinco métricas agrupadas en throughput e inestabilidad:

- **Change Lead Time**: tiempo desde el commit hasta el despliegue satisfactorio en producción.
- **Deployment Frequency**: frecuencia con la que se despliegan cambios.
- **Failed Deployment Recovery Time**: tiempo para recuperar el servicio tras un despliegue fallido que requiere intervención.
- **Change Failure Rate**: proporción de despliegues que provocan degradación y requieren remediación.
- **Deployment Rework Rate**: proporción de despliegues no planificados realizados para corregir bugs visibles para usuarios.

Las definiciones operativas y ventanas de medición deben mantenerse consistentes; estas métricas no sustituyen métricas de fiabilidad o de experiencia de usuario.

## Referencias

- [Continuous Integration - Martin Fowler](https://martinfowler.com/articles/continuousIntegration.html)
- [DORA — Software delivery performance metrics](https://dora.dev/guides/dora-metrics/)
- [Continuous Delivery - Jez Humble & David Farley](https://continuousdelivery.com/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [The State of DevOps Report (DORA)](https://dora.dev/)
- [12-Factor App](https://12factor.net/)

## Ejemplo de aplicación

Equipo de desarrollo de microservicios:

1. Desarrollador pushea a rama `feature/nuevo-endpoint`
2. GitHub Actions detecta PR, ejecuta: `npm ci`, `npm test`, `npm run lint`, `npm run audit`
3. Si todo pasa, revisor aprueba PR y hace merge a `main`
4. Pipeline de `main` construye imagen Docker, la push al registro
5. Despliega automáticamente a staging, ejecuta tests de integración
6. Si staging pasa, promueve a producción mediante un job separado y un entorno protegido; aplicar una estrategia canary (por ejemplo, 10 % del tráfico) cuando la plataforma y el servicio lo permitan. El YAML esquemático anterior solo muestra el despliegue a staging.
7. Monitorea las métricas y los indicadores de salud durante una ventana definida por el riesgo; amplía el despliegue por etapas si los criterios de éxito se cumplen y conserva una ruta de rollback.

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[DORA Software Delivery Performance Metrics]]
- [[Control de versiones y colaboración]]
- [[Estrategias de branching y revisión]]
- [[Contenedores e infraestructura como código]]