---
tipo: technology
ambitos: ["tecnologias", "cloud"]
estado: draft
version: ""
# version: no aplica una versión única; categoría multiproveedor (cada servicio gestiona sus propias versiones)
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[ISO-IEC 25010 - Calidad de sistemas y software]]
  - [[AWS Well-Architected - Reliability Pillar]]
  - [[AWS Documentation]]
  - [[Microsoft Azure Documentation]]
  - [[Google Cloud Documentation]]
  - [[HashiCorp Terraform Documentation]]
  - [[Kubernetes Documentation]]
---

# Plataformas cloud

## Qué es

Una **plataforma cloud** es un conjunto de servicios de computación (proceso, almacenamiento, redes, bases de datos, análisis, identidad, seguridad y gestión) ofrecidos bajo demanda a través de Internet por un proveedor externo, con pago por uso y sin que el cliente deba poseer ni operar el hardware físico subyacente.

Es importante porque traslada el modelo de infraestructura de **costo fijo y capacidad estática** (comprar y mantener servidores propios) a un modelo de **costo variable y capacidad elástica**. Esto permite a las organizaciones:

- Aprovisionar recursos en minutos en lugar de semanas.
- Escalar horizontalmente según la demanda real, pagando solo lo consumido.
- Reducir la carga operativa de mantener centros de datos, energía, refrigeración y hardware.
- Desplegar aplicaciones cerca de los usuarios finales mediante regiones y zonas de disponibilidad distribuidas geográficamente.
- Acceder a servicios gestionados (bases de datos, colas, almacenamiento de objetos, serverless) sin administrar el sistema operativo ni el middleware subyacente.

Desde el punto de vista de ingeniería de software, el cloud cambia el límite entre lo que el equipo desarrolla y lo que opera: gran parte de la infraestructura se define y gestiona como código, lo que refuerza prácticas de **infraestructura como código (IaC)**, **GitOps** y **CI/CD**.

### Modelos de servicio

| Modelo | Qué ofrece el proveedor | Qué gestiona el cliente | Casos típicos |
|--------|------------------------|------------------------|---------------|
| **IaaS** (Infraestructura como servicio) | Máquinas virtuales, almacenamiento en bloques, redes | SO, middleware, runtime, aplicaciones, datos | Migración de servidores físicos, cargas de control total |
| **PaaS** (Plataforma como servicio) | Plataforma de desarrollo y ejecución (runtime, middleware, SO) | Aplicaciones y datos | Aplicaciones web y APIs sin gestionar servidores |
| **SaaS** (Software como servicio) | Aplicación completa lista para usar | Configuración y uso | Correo, CRM, herramientas de colaboración |

### Modelos de despliegue

- **Cloud público:** recursos compartidos entre múltiples clientes a través de Internet (AWS, Azure, Google Cloud).
- **Cloud privado:** infraestructura dedicada a una sola organización, on-premise o gestionada por terceros.
- **Cloud híbrido:** combinación de cloud público y privado con orquestación entre ambos.
- **Multicloud:** uso de varios proveedores cloud para evitar dependencia de un solo proveedor (vendor lock-in) o por requisitos regulatorios.

## Usos

- Aprovisionar infraestructura bajo demanda sin capex inicial en hardware.
- Escalar aplicaciones horizontalmente según la demanda real.
- Desplegar aplicaciones cerca de los usuarios mediante regiones y zonas de disponibilidad.
- Consumir servicios gestionados (bases de datos, colas, almacenamiento de objetos, serverless) sin administrar SO ni middleware.
- Ejecutar cargas de trabajo en cloud híbrido o multicloud por requisitos regulatorios o para evitar vendor lock-in.
- Definir infraestructura como código (IaC) para aprovisionamiento reproducible y versionable.

## Versiones relevantes

No aplica una versión única: cada proveedor y servicio gestiona sus propias versiones y regiones. Los servicios gestionados se actualizan continuamente por el proveedor; el cliente consume la versión disponible en la región seleccionada.

## Integración

El cloud se integra con el resto del stack de ingeniería de software mediante:

- **Infraestructura como código (IaC):** Terraform, Pulumi, Crossplane, Ansible definen redes, máquinas, bases de datos y reglas de seguridad en archivos versionables.
- **Contenedores y orquestación:** Docker, EKS/AKS/GKE, Helm empaquetan y despliegan aplicaciones en clústeres gestionados.
- **CI/CD:** GitHub Actions, GitLab CI/CD, Jenkins, Azure Pipelines construyen y despliegan artefactos a entornos cloud.
- **GitOps:** Argo CD o Flux sincronizan manifiestos versionados en Git con el clúster Kubernetes.
- **Observabilidad:** CloudWatch, Azure Monitor, Google Cloud Operations recogen métricas, logs y trazas.
- **Gestión de secretos y seguridad:** AWS Secrets Manager, Azure Key Vault, Google Secret Manager, KMS almacenan credenciales y cifran datos en reposo y en tránsito.

## Alternativas

- **On-premise / centro de datos propio:** control total del hardware, pero costo fijo, capacidad estática y mayor carga operativa.
- **Colocation:** alquiler de espacio y conectividad en un centro de datos externo, con hardware propio.
- **Cloud privado / hosted private cloud:** infraestructura dedicada gestionada por terceros, para requisitos de soberanía o regulación estrictos.

## Enlaces

- [[MOC - Herramientas y Tecnologías]]
- [[MOC - Operaciones y DevOps]]
- [[Contenedores e infraestructura como código]]
- [[Build, integración y despliegue continuos]]
- [[Observabilidad logs, métricas y trazas]]
