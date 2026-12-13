---
tipo: technology
ambitos: [tecnologias, cloud]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[AWS Well-Architected - Reliability Pillar]]"
  - "[[AWS Documentation]]"
  - "[[Microsoft Azure Documentation]]"
  - "[[Google Cloud Documentation]]"
  - "[[Terraform Documentation]]"
  - "[[Kubernetes Documentation]]"
---


# Plataformas cloud

## Qué es

Una **plataforma cloud** es un conjunto de servicios de computación (proceso, almacenamiento, redes, bases de datos, análisis, identidad, seguridad y gestión) ofrecidos bajo demanda a través de Internet por un proveedor externo, con modelos de consumo medido, suscripción o capacidad reservada, sin que el cliente tenga que poseer ni operar el hardware físico subyacente.

Es importante porque traslada el modelo de infraestructura de **costo fijo y capacidad estática** (comprar y mantener servidores propios) a un modelo de **costo variable y capacidad elástica**. Esto puede permitir a las organizaciones:

- Aprovisionar recursos en minutos en lugar de adquirir hardware y capacidad con plazos más largos.
- Escalar horizontalmente cuando el servicio y la arquitectura estén configurados para ello; el coste depende del consumo, las reservas, el tráfico y los recursos infrautilizados.
- Reducir parte de la carga operativa de mantener centros de datos, energía, refrigeración y hardware, sin eliminar las responsabilidades de operación y gobierno.
- Desplegar aplicaciones cerca de los usuarios mediante regiones y zonas de disponibilidad cuando el proveedor y el servicio las ofrezcan.
- Utilizar servicios gestionados que transfieren al proveedor parte de la administración del sistema operativo o middleware, según el modelo y el servicio contratado.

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
- **Multicloud:** uso de varios proveedores por resiliencia, requisitos regulatorios, disponibilidad de servicios o necesidades organizativas. No elimina automáticamente el vendor lock-in y puede aumentar la complejidad operativa.

## Usos

- Aprovisionar infraestructura bajo demanda sin adquirir inicialmente todo el hardware; evaluar compromisos de capacidad, costes mínimos y gastos recurrentes.
- Escalar aplicaciones horizontalmente cuando el servicio, los límites y la arquitectura estén configurados para ello.
- Desplegar aplicaciones cerca de los usuarios mediante regiones y zonas de disponibilidad.
- Consumir servicios gestionados (bases de datos, colas, almacenamiento de objetos, serverless) sin administrar SO ni middleware.
- Ejecutar cargas de trabajo en cloud híbrido o multicloud por requisitos regulatorios o para evitar vendor lock-in.
- Definir infraestructura como código (IaC) para aprovisionamiento reproducible y versionable.

## Versiones relevantes

No aplica una versión única: cada proveedor y servicio gestiona sus propias versiones y regiones. El proveedor gestiona parte de la infraestructura subyacente; las actualizaciones de plataforma y los cambios de versión visibles para el cliente dependen del servicio, su política de compatibilidad y la región.

## Modelo de responsabilidad compartida

El proveedor y el cliente comparten responsabilidades de seguridad y operación. La distribución concreta depende del modelo IaaS/PaaS/SaaS y del servicio: el proveedor protege la infraestructura que opera, mientras el cliente conserva responsabilidades sobre identidades, permisos, datos, configuración y uso seguro de los servicios. Consultar el modelo oficial de cada proveedor.

## Integración

El cloud se integra con el resto del stack de ingeniería de software mediante:

- **Infraestructura como código (IaC):** Terraform, Pulumi, Crossplane, Ansible definen redes, máquinas, bases de datos y reglas de seguridad en archivos versionables.
- **Contenedores y orquestación:** Docker, EKS/AKS/GKE, Helm empaquetan y despliegan aplicaciones en clústeres gestionados.
- **CI/CD:** GitHub Actions, GitLab CI/CD, Jenkins, Azure Pipelines construyen y despliegan artefactos a entornos cloud.
- **GitOps:** Argo CD o Flux sincronizan manifiestos versionados en Git con el clúster Kubernetes.
- **Observabilidad:** CloudWatch, Azure Monitor, Google Cloud Operations recogen métricas, logs y trazas.
- **Gestión de secretos y seguridad:** AWS Secrets Manager, Azure Key Vault y Google Secret Manager gestionan credenciales; los servicios KMS gestionan claves de cifrado. El cifrado en tránsito se implementa mediante protocolos como TLS y el cifrado en reposo depende del servicio y su configuración.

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
- [[Fiabilidad, disponibilidad y recuperación]] — las plataformas ofrecen zonas y réplicas que sostienen la disponibilidad.
- [[Gestión de secretos]] — los gestores de secretos nativos de cada nube son una opción habitual.
- [[Monolitos y sistemas distribuidos]] — la nube facilita el modelo de despliegue distribuido.
