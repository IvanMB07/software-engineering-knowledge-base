---
tipo: technology
ambitos: [tecnologias, devops]
estado: draft
fuentes:
  - "[[Docker Documentation]]"
  - "[[Kubernetes Documentation]]"
  - "[[Terraform Documentation]]"
  - "[[Argo CD Documentation]]"
---

# Contenedores e Infraestructura como CÃ³digo

## Objetivo

Empaquetar aplicaciones con todas sus dependencias en unidades portables y aisladas que se ejecutan de manera consistente en cualquier entorno, y definir y gestionar infraestructura mediante archivos de configuraciÃ³n versionables.

## Contenedores

### Conceptos Fundamentales

#### Imagen de Contenedor
- Paquete inmutable que incluye cÃ³digo, runtime, librerÃ­as, variables de entorno y archivos de configuraciÃ³n
- Construida en capas (layered filesystem) para reutilizaciÃ³n y cacheo
- Identificada por nombre y etiqueta (ej. `mi-app:1.2.3`)

#### Contenedor
- Instancia ejecutable de una imagen
- Aislado del host y otros contenedores (namespaces, cgroups)
- EfÃ­mero: los datos se pierden al detenerse a menos que se usen volÃºmenes

#### Registro de Contenedores
- Almacenamiento de imÃ¡genes (Docker Hub, Amazon ECR, Azure ACR, Google GCR, Harbor)
- Versionado mediante etiquetas
- Escaneo de vulnerabilidades en imÃ¡genes

### Mejores PrÃ¡cticas Docker

1. **ImÃ¡genes base oficiales y mantenidas**: `node:20-alpine`, no `node:latest`
2. **ImÃ¡genes slim/distroless**: Menos superficie de ataque, menos vulnerabilidades
3. **Usuario no root**: `USER node` en lugar de ejecutar como root
4. **Multi-stage builds**: Separar etapas de build y runtime para reducir tamaÃ±o final
5. **.dockerignore**: Excluir archivos innecesarios (node_modules, .git, archivos locales)
6. **Health checks**: `HEALTHCHECK` para monitoreo de estado del contenedor

### Ejemplo Dockerfile

```dockerfile
FROM node:20-alpine AS base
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

## Infraestructura como CÃ³digo (IaC)

### QuÃ© es

IaC permite definir infraestructura mediante cÃ³digo declarativo o imperativo, versionable en control de versiones, revisable mediante PR, y desplegable de manera consistente y repetible.

### Beneficios

- **Consistencia**: Misma infraestructura en desarrollo, staging, producciÃ³n
- **Versionado**: Historial de cambios de infraestructura en Git
- **RevisiÃ³n**: PR para cambios de infraestructura, como con cÃ³digo de aplicaciÃ³n
- **Reproducibilidad**: Recrear entornos completos en minutos
- **DocumentaciÃ³n**: El cÃ³digo es la documentaciÃ³n de la infraestructura

### Herramientas IaC

- **Terraform**: Proveedor-agnÃ³stico (AWS, Azure, GCP, on-premise), lenguaje HCL
- **AWS CloudFormation**: Nativo de AWS, JSON/YAML templates
- **Azure ARM**: Nativo de Azure, JSON templates
- **Ansible**: ConfiguraciÃ³n y gestiÃ³n, agentless (SSH), YAML playbooks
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

### DefiniciÃ³n

Operaciones basadas en Git: el estado deseado del sistema se declara en repositorios Git, y un operador automatizado sincroniza la infraestructura con ese estado.

### Flujo GitOps

1. Desarrollador hace cambios en manifiestos de Kubernetes en Git
2. CI valida los manifiestos
3. Operador (Argo CD, Flux) detecta cambios en Git
4. Operador aplica cambios al clÃºster
5. Si hay desviaciÃ³n, el operador la corrige automÃ¡ticamente

### Herramientas GitOps

- **Argo CD**: CD declarativo para Kubernetes
- **Flux**: CD de cÃ³digo abierto para Kubernetes

## Referencias

- [Docker Documentation](https://docs.docker.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/home/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [12-Factor App - Processes](https://12factor.net/processes)
- [Argo CD Documentation](https://argo-cd.readthedocs.io/)

## Ejemplo de aplicaciÃ³n

Arquitectura de microservicios con contenedores e IaC:

1. Cada microservicio tiene su propio Dockerfile
2. ImÃ¡genes se construyen en CI y se push al registro (ECR/ACR/GCR)
3. Terraform define infraestructura: VPC, subnets, load balancers, clÃºster EKS/GKE/AKS
4. Manifiestos Kubernetes (Deployments, Services, ConfigMaps, Secrets) en Git
5. Argo CD sincroniza el clÃºster con el estado de Git
6. Cambios de infraestructura van por PR en el repositorio Terraform
7. Cambios de aplicaciÃ³n van por PR en el repositorio de manifiestos K8s
8. Despliegue automÃ¡tico a staging, aprobaciÃ³n manual para producciÃ³n

## Enlaces

- [[01-mapas/MOC - Operaciones y DevOps]]
- [[Entornos y configuraciÃ³n]]
- [[Build, integraciÃ³n y despliegue continuos]]
- [[Observabilidad: logs, mÃ©tricas y trazas]]
