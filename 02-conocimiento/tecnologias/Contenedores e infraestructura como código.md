---
tipo: technology
ambitos: [infraestructura, devops]
estado: draft
fuentes:
  - "[[Docker Documentation]]"
  - "[[Kubernetes Documentation]]"
  - "[[Terraform Documentation]]"
  - "[[Argo CD Documentation]]"
---

# Contenedores e Infraestructura como Código

## Objetivo

Empaquetar aplicaciones con todas sus dependencias en unidades portables y aisladas que se ejecutan de manera consistente en cualquier entorno, y definir y gestionar infraestructura mediante archivos de configuración versionables.

## Contenedores

### Conceptos Fundamentales

#### Imagen de Contenedor
- Paquete inmutable que incluye código, runtime, librerías, variables de entorno y archivos de configuración
- Construida en capas (layered filesystem) para reutilización y cacheo
- Identificada por nombre y etiqueta (ej. `mi-app:1.2.3`)

#### Contenedor
- Instancia ejecutable de una imagen
- Aislado del host y otros contenedores (namespaces, cgroups)
- Efímero: los datos se pierden al detenerse a menos que se usen volúmenes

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
6. **Health checks**: `HEALTHCHECK` para monitoreo de estado del contenedor

### Ejemplo Dockerfile

```dockerfile
FROM node:<supported-LTS-major>-alpine AS base
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

FROM base AS builder
COPY . .
RUN npm run build

FROM base AS final
COPY --from=builder /app/dist ./dist
EXPOSE 3000
CMD ["node", "dist/index.js"]
```

## Infraestructura como Código (IaC)

### Qué es

IaC permite definir infraestructura mediante código declarativo o imperativo, versionable en control de versiones, revisable mediante PR, y desplegable de manera consistente y repetible.

### Beneficios

- **Consistencia**: Misma infraestructura en desarrollo, staging, producción
- **Versionado**: Historial de cambios de infraestructura en Git
- **Revisión**: PR para cambios de infraestructura, como con código de aplicación
- **Reproducibilidad**: Recrear entornos completos en minutos
- **Documentación**: El código es la documentación de la infraestructura

### Herramientas IaC

- **Terraform**: Proveedor-agnóstico (AWS, Azure, GCP, on-premise), lenguaje HCL
- **AWS CloudFormation**: Nativo de AWS, JSON/YAML templates
- **Azure ARM**: Nativo de Azure, JSON templates
- **Ansible**: Configuración y gestión, agentless (SSH), YAML playbooks
- **Pulumi**: Lenguajes generales (TypeScript, Python, Go, C#)

### Ejemplo Terraform

```hcl
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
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
5. Si hay desviación, el operador la corrige automáticamente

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
