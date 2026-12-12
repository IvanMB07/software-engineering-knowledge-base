---
tipo: tool
ambitos: [herramientas, devops]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC-IEEE 12207-2026]]"
  - "[[IEEE 1074 - Procesos de ciclo de vida del software]]"
  - "[[GitHub Actions Documentation]]"
  - "[[GitLab CI-CD Documentation]]"
  - "[[Jenkins Documentation]]"
  - "[[Docker Documentation]]"
  - "[[Kubernetes Documentation]]"
  - "[[Continuous Delivery]]"
  - "[[The DevOps Handbook]]"
---


# Sistemas de build y CI/CD

## Propósito

Un **sistema de build** automatiza la compilación del código fuente, la resolución de dependencias, la ejecución de pruebas y la generación de artefactos desplegables (binarios, imágenes de contenedor, paquetes). Es la base reproducible de convertir código fuente en software ejecutable.

**CI/CD** (Integración Continua / Despliegue Continuo, o Entrega Continua) es el conjunto de prácticas y herramientas que automatizan la integración de cambios de código, las pruebas, la construcción de artefactos y el despliegue a entornos, con el objetivo de entregar software de forma frecuente, segura y con poco esfuerzo manual.

Son importantes porque:

- Detectan defectos temprano: cada cambio se compila y prueba automáticamente al integrarse, reduciendo el coste de corregir errores.
- Favorecen la reproducibilidad: lockfiles, toolchains controladas, entornos declarativos y builds deterministas reducen diferencias entre entornos. La reproducibilidad exacta depende de las herramientas, dependencias, configuración y fuentes externas.
- Aceleran la entrega al reducir pasos manuales y tiempos de espera; el resultado depende de la arquitectura, las pruebas, las aprobaciones y la capacidad operativa.
- Reducen el error humano: eliminan pasos manuales propensos a fallo (copiado de archivos, configuración a mano, olvidar ejecutar pruebas).
- Proporcionan trazabilidad: cada despliegue queda vinculado al commit, al artefacto y a los resultados de prueba.

### Diferencia entre CD: Despliegue Continuo vs Entrega Continua

| Concepto | Significado |
|----------|-------------|
| **CI (Integración Continua)** | Los desarrolladores integran cambios frecuentemente en la rama principal; cada integración desencadena build y pruebas automáticas. |
| **CD (Entrega Continua)** | Cada cambio que supera los controles queda preparado para desplegarse; la promoción a producción puede estar sujeta a aprobación o automatizarse según la política. |
| **CD (Despliegue Continuo)** | Los cambios que superan los controles se despliegan automáticamente a producción, sin una aprobación manual por cambio. |

## Uso habitual

- Compilar código fuente y resolver dependencias con un único comando.
- Ejecutar pruebas automáticas en cada integración (CI).
- Construir artefactos inmutables (binarios, imágenes de contenedor) versionados por commit.
- Desplegar artefactos a entornos de desarrollo, staging y producción (CD).
- Ejecutar análisis estático, escaneo de dependencias y pruebas de seguridad en el pipeline.
- Aplicar feature flags para activar o desactivar funcionalidades sin nuevo despliegue.
- **Recuperar ante incidentes:** disponer de procedimientos de rollback o roll-forward y comprobar la compatibilidad de datos y los efectos secundarios antes de revertir.

## Configuración

Un pipeline CI/CD se configura como código (pipeline as code) en el repositorio. Ejemplo con GitHub Actions en `.github/workflows/ci-cd.yml`:

```yaml
name: CI/CD

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

permissions:
  contents: read

env:
  REGISTRY: ghcr.io
  IMAGE_NAME: ${{ github.repository }}

jobs:
  test:
    runs-on: ubuntu-24.04
    steps:
      # Plantilla esquemática: sustituir los marcadores por SHA completos verificados.
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - uses: actions/setup-node@<SHA_COMPLETO_VERIFICADO>
        with:
          node-version: '24'
          cache: 'npm'
      - run: npm ci
      - run: npm run lint
      - run: npm test -- --coverage

  build:
    needs: test
    runs-on: ubuntu-24.04
    if: github.ref == 'refs/heads/main'
    permissions:
      contents: read
      packages: write
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - uses: docker/setup-buildx-action@<SHA_COMPLETO_VERIFICADO>
      - uses: docker/login-action@<SHA_COMPLETO_VERIFICADO>
        with:
          registry: ${{ env.REGISTRY }}
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - uses: docker/build-push-action@<SHA_COMPLETO_VERIFICADO>
        with:
          context: .
          push: true
          tags: ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}:${{ github.sha }}

  deploy-staging:
    needs: build
    runs-on: ubuntu-24.04
    if: github.ref == 'refs/heads/main'
    environment: staging
    permissions:
      contents: read
      id-token: write
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      # Autenticar antes con Azure mediante OIDC/workload identity.
      - uses: azure/login@<SHA_COMPLETO_VERIFICADO>
        with:
          client-id: ${{ secrets.AZURE_CLIENT_ID }}
          tenant-id: ${{ secrets.AZURE_TENANT_ID }}
          subscription-id: ${{ secrets.AZURE_SUBSCRIPTION_ID }}
      - uses: azure/aks-set-context@<SHA_COMPLETO_VERIFICADO>
        with:
          resource-group: ${{ secrets.AKS_RESOURCE_GROUP }}
          cluster-name: ${{ secrets.AKS_CLUSTER_NAME }}
      - uses: azure/k8s-deploy@<SHA_COMPLETO_VERIFICADO>
        with:
          namespace: staging
          manifests: |
            k8s/deployment.yaml
            k8s/service.yaml
          images: ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}:${{ github.sha }}
```

Flujo típico:

1. Un desarrollador push una rama y abre un pull request.
2. Se ejecuta el job `test`: instala dependencias, ejecuta linter y pruebas unitarias con cobertura. Si falla, la política de protección de rama puede impedir la fusión cuando ese check esté configurado como obligatorio.
3. Al fusionar en `main`, se ejecuta `test`, luego `build` construye la imagen Docker y la pushe al registro de contenedores con el tag del commit SHA.
4. Se ejecuta `deploy-staging`: despliega la nueva imagen al entorno de staging en Kubernetes.
5. El equipo valida en staging. Para producción, se añade un job `deploy-production` con una aprobación manual requerida (entrega continua) o despliegue automático tras validación en staging (despliegue continuo).

### Mejores prácticas de configuración

- **Repositorio único de código fuente:** todo el código, configuración, scripts de build y pruebas vive en control de versiones (Git).
- **Automatizar el build:** un único comando debe compilar el proyecto y ejecutar las pruebas.
- **Feedback rápido:** acordar y medir objetivos de duración según el tamaño de la suite y el contexto; no existe un umbral universal de pocos minutos.
- **Integrar con frecuencia:** favorecer cambios pequeños y ramas de corta duración; la cadencia concreta depende del flujo del equipo y de la estrategia de ramas.
- **Corregir la build rota inmediatamente:** una build fallida tiene prioridad máxima.
- **Entornos representativos:** staging debe reproducir los componentes y condiciones relevantes de producción; las diferencias de datos, escala, permisos y servicios externos deben quedar documentadas.
- **Despliegues pequeños y frecuentes:** cambios reducidos son más fáciles de revisar, probar y revertir.
- **Principio de mínimo privilegio:** el pipeline tiene solo los permisos estrictamente necesarios por etapa.

### Seguridad en la cadena de suministro (supply chain)

- Proteger el repositorio: ramas protegidas, revisiones obligatorias (pull request) y firmado de commits.
- Gestionar secretos de forma segura: nunca commit claves API, contraseñas o tokens; usa variables de entorno cifradas del CI o gestores de secretos.
- Verificar artefactos: firma los artefactos de build y verifica firmas antes del despliegue.
- Escaneo de dependencias: detecta vulnerabilidades en librerías de terceros (SCA) y en imágenes de contenedor.

## Limitaciones

- Complejidad inicial de configuración y mantenimiento de pipelines.
- Dependencia de la plataforma CI/CD (vendor lock-in parcial si no se abstrae el pipeline).
- Tiempos de build y prueba que pueden crecer con el tamaño del proyecto.
- Riesgo de credenciales expuestas si los secretos no se gestionan cifrados.
- Necesidad de entornos de prueba idénticos a producción para evitar problemas de entorno.
- Sobrecosto de ejecutar runners de CI en escala.

## Alternativas

- **Build y despliegue manual:** scripts ejecutados por desarrolladores; sencillo para equipos pequeños pero poco reproducible y propenso a error humano.
- **Plataformas PaaS con despliegue integrado (Heroku, Render, Railway, Vercel, Netlify):** CI/CD simplificado incluido, con menos control granular sobre el pipeline.
- **Servicios gestionados de cloud (AWS CodePipeline/CodeBuild/CodeDeploy, Google Cloud Build):** integración nativa con el ecosistema del proveedor, mayor vendor lock-in.

## Enlaces

- [[MOC - Herramientas y Tecnologías]]
- [[MOC - Operaciones y DevOps]]
- [[Build, integración y despliegue continuos]]
- [[Contenedores e infraestructura como código]]
- [[Herramientas de desarrollo]]
- [[Herramientas de testing, observabilidad y seguridad]]
