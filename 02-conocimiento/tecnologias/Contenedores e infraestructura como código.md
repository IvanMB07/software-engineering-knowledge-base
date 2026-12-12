---
tipo: technology
ambitos: [infraestructura, devops]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Docker Documentation]]"
  - "[[Kubernetes Documentation]]"
  - "[[Terraform Documentation]]"
  - "[[Argo CD Documentation]]"
---

# Contenedores e Infraestructura como Código

## Objetivo

Empaquetar aplicaciones y dependencias en unidades portables y aisladas que se ejecutan de forma consistente entre entornos compatibles (kernel, arquitectura y runtime), y definir y gestionar infraestructura mediante archivos de configuración versionables.

## Contenedores

### Conceptos Fundamentales

#### Imagen de Contenedor
- Artefacto versionable que contiene un sistema de archivos en capas, código, runtime, bibliotecas y metadatos de ejecución. Puede incorporar valores ENV por defecto, pero la configuración específica del entorno se proporciona normalmente al ejecutar el contenedor; no se deben incluir secretos en la imagen.
- Construida en capas (layered filesystem) para reutilización y cacheo
- Referenciada por nombre y etiqueta (ej. `mi-app:1.2.3`); las etiquetas pueden moverse, por lo que un digest es preferible cuando se necesita identificar exactamente el contenido.

#### Contenedor
- Instancia ejecutable de una imagen
- Aislamiento mediante mecanismos del kernel como namespaces y cgroups; el contenedor comparte el kernel del host y no equivale a una máquina virtual.
- La capa de escritura del contenedor no debe tratarse como almacenamiento persistente; los datos que deban sobrevivir a la eliminación del contenedor se guardan en volúmenes o servicios de datos externos.

#### Registro de Contenedores
- Almacenamiento de imágenes (Docker Hub, Amazon ECR, Azure ACR, Google GCR, Harbor)
- Versionado mediante etiquetas
- Escaneo de vulnerabilidades en imágenes

### Mejores Prácticas Docker

1. **Imágenes base oficiales y mantenidas**: `node:<LTS-major>-alpine` con versión y digest fijados; evitar etiquetas flotantes como `latest` en builds reproducibles.
2. **Imágenes slim/distroless**: Menos superficie de ataque, menos vulnerabilidades
3. **Usuario no root**: `USER node` en lugar de ejecutar como root
4. **Multi-stage builds**: Separar etapas de build y runtime para reducir tamaño final
5. **.dockerignore**: Excluir archivos innecesarios (node_modules, .git, archivos locales)
6. **Health checks**: `HEALTHCHECK` para Docker y runtimes compatibles; Kubernetes utiliza sus propias probes (`startupProbe`, `readinessProbe` y `livenessProbe`), que deben configurarse en los manifiestos.

### Ejemplo Dockerfile

```dockerfile
ARG NODE_IMAGE=node:24-alpine
# En producción, definir NODE_IMAGE con la etiqueta y el digest SHA-256 verificados.
FROM ${NODE_IMAGE} AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci

FROM deps AS builder
COPY . .
RUN npm run build

# Utilizar el mismo NODE_IMAGE que en la etapa deps para builds reproducibles.
FROM ${NODE_IMAGE} AS runtime
WORKDIR /app
ENV NODE_ENV=production
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --from=builder /app/dist ./dist
USER node
EXPOSE 3000
CMD ["node", "dist/index.js"]
```

## Infraestructura como Código (IaC)

### Qué es

IaC permite definir infraestructura mediante código declarativo o imperativo, versionable en control de versiones, revisable mediante PR, y desplegable de manera consistente y repetible.

### Beneficios

- **Consistencia**: patrones y módulos reutilizables entre entornos, manteniendo explícitas las diferencias justificadas de escala, red, datos y permisos.
- **Versionado**: Historial de cambios de infraestructura en Git
- **Revisión**: PR para cambios de infraestructura, como con código de aplicación
- **Reproducibilidad**: aprovisionar entornos de forma repetible; el tiempo de creación depende del tamaño, los proveedores y las dependencias externas.
- **Documentación**: el código declara el estado deseado y sus parámetros; no sustituye la documentación del propósito, las decisiones, los riesgos y los procedimientos operativos.

### Seguridad y operación de IaC

- **Estado remoto**: almacenar el state en un backend remoto con cifrado, control de acceso y bloqueo de concurrencia; el state puede contener valores sensibles.
- **Secrets**: no versionar state, credenciales ni archivos locales con secretos. Marcar una salida como `sensitive` oculta su valor en determinadas salidas, pero no cifra el state.
- **Mínimo privilegio**: utilizar identidades de corta duración y permisos limitados por entorno y recurso.
- **Revisión**: generar y revisar el plan antes de aplicar cambios; ejecutar `apply` desde una identidad y pipeline autorizados.
- **Reproducibilidad**: fijar versiones de providers y módulos y versionar `.terraform.lock.hcl`; revisar actualizaciones de forma deliberada.
- **Drift**: detectar diferencias entre el estado declarado y la infraestructura real y resolverlas mediante un cambio revisado.

### Herramientas IaC

- **Terraform**: herramienta multi-proveedor (AWS, Azure, GCP y otros) con configuración HCL; los recursos y módulos concretos siguen siendo específicos de cada proveedor.
- **AWS CloudFormation**: Nativo de AWS, JSON/YAML templates
- **Azure ARM**: Nativo de Azure, JSON templates
- **Ansible**: Configuración y gestión, agentless (SSH), YAML playbooks
- **Pulumi**: Lenguajes generales (TypeScript, Python, Go, C#)

### Ejemplo Terraform

Fragmento ilustrativo: el bloque de provider, la autenticación y el backend remoto se configuran según la organización y el entorno.

```hcl
variable "ami_id" {
  type        = string
  description = "AMI aprobada para la región y arquitectura elegidas"
}

variable "environment" {
  type = string
}

resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = "t3.micro"

  tags = {
    Name = "web-server-${var.environment}"
    Environment = var.environment
  }
}
```

## GitOps

### Definición

Operaciones basadas en Git: el estado deseado del sistema se declara en repositorios Git, y un operador automatizado sincroniza la infraestructura con ese estado.

### Flujo GitOps

1. Desarrollador hace cambios en manifiestos de Kubernetes en Git
2. CI valida los manifiestos
3. Operador (Argo CD, Flux) detecta cambios en Git
4. Operador aplica cambios al clúster
5. Si se detecta desviación, el controlador puede reconciliarla automáticamente cuando la sincronización y la autoreparación (*self-heal*) estén configuradas; en otros modos solo informa o requiere intervención.

### Herramientas GitOps

- **Argo CD**: CD declarativo para Kubernetes
- **Flux**: CD de código abierto para Kubernetes

## Referencias

- [Docker Documentation](https://docs.docker.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/home/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [12-Factor App - Processes](https://12factor.net/processes)
- [Argo CD Documentation](https://argo-cd.readthedocs.io/)

## Ejemplo de aplicación

Arquitectura de microservicios con contenedores e IaC:

1. Cada microservicio tiene su propio Dockerfile
2. Imágenes se construyen en CI y se push al registro (ECR/ACR/GCR)
3. Terraform define infraestructura: VPC, subnets, load balancers, clúster EKS/GKE/AKS
4. Manifiestos Kubernetes (Deployments, Services, ConfigMaps, Secrets) en Git
5. Argo CD sincroniza el clúster con el estado de Git
6. Cambios de infraestructura van por PR en el repositorio Terraform
7. Cambios de aplicación van por PR en el repositorio de manifiestos K8s
8. Despliegue automático a staging, aprobación manual para producción

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Entornos y configuración]]
- [[Build, integración y despliegue continuos]]
- [[Observabilidad logs, métricas y trazas]]
