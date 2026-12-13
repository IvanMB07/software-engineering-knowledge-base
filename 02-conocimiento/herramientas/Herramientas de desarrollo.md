---
tipo: tool
ambitos: [herramientas, devops]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Continuous Integration - Martin Fowler]]"
  - "[[Accelerate- The Science of Lean Software and DevOps]]"
  - "[[Pro Git Book]]"
  - "[[Docker Documentation]]"
  - "[[GitHub Actions Documentation]]"
  - "[[Jest Documentation]]"
  - "[[SonarQube SonarCloud Documentation]]"
  - "[[ESLint Documentation]]"
  - "[[OWASP Dependency-Check]]"
---


# Herramientas de desarrollo

## Propósito

Una **herramienta de desarrollo** es un programa o utilidad que ayuda a los ingenieros de software a escribir, depurar, construir, probar, versionar, desplegar y operar software. No es el producto final que entrega valor al usuario, sino un medio que puede apoyar la productividad, la calidad y la seguridad del equipo de desarrollo.

La distinción con una **technology** (según la Guía de tipos de nota de SEKB) es que la herramienta es el instrumento usado por una persona o equipo, mientras que la technology es el lenguaje, plataforma o entorno subyacente.

**Por qué es importante:**

- Automatiza tareas repetitivas y propensas a error (builds, tests, despliegues).
- Proporciona retroalimentación rápida (linting, tipado, pruebas unitarias en cada cambio).
- Estandariza el trabajo en equipo (formato de código, revisiones, pipelines).
- Mejora la calidad y la detectabilidad temprana de defectos y vulnerabilidades.
- Soporta DevOps: integración continua, entrega continua, infraestructura como código y observabilidad.

## Uso habitual

### Principios de uso de herramientas

| Principio | Qué significa | Aplicación práctica |
|-----------|---------------|---------------------|
| **El herramienta sirve al proceso, no al revés** | Se adopta porque resuelve un problema real, no por moda. | Evitar "herramienta del mes"; evaluar contra el flujo del equipo. |
| **Integración sobre aislamiento** | Las herramientas deben encajar entre sí y con el control de versiones. | CLI ejecutable en CI, plugins de IDE, webhooks en Git. |
| **Retroalimentación corta** | Cuanto antes se detecte un problema, más barato es arreglarlo. | Linters en pre-commit, pruebas unitarias en cada push, builds rápidos. |
| **Todo como código** | Configuración de herramientas versionada y revisable. | Archivos de lint, CI como YAML en Git, Infrastructure as Code. |
| **Mínimo esfuerzo para hacerlo bien** | El camino fácil debe ser el camino correcto. | Formateo automático al guardar, pre-commit hooks, templates de proyecto. |
| **Observable y auditable** | Qué hizo la herramienta y cuándo debe quedar registrado. | Logs de build, informes de pruebas, historial de despliegues. |

### Mejores prácticas por categoría

- **Control de versiones:** commits atómicos, mensajes descriptivos, ramas de vida corta, protección de rama principal, revisión obligatoria por pares (pull requests).
- **IDE/editor:** configuración compartida (EditorConfig, extensiones recomendadas), depurador integrado, no commitear archivos locales del IDE.
- **Calidad estática:** linters y formateadores ejecutados en pre-commit y CI; reglas de complejidad y seguridad (SonarLint, ESLint, PMD).
- **Build y dependencias:** builds reproducibles, versiones de dependencias bloqueadas (lockfiles), escaneo de vulnerabilidades.
- **Pruebas:** pirámide de pruebas (muchas unitarias, pocas de integración, pocas E2E), pruebas en cada cambio, informes de cobertura.
- **Despliegue:** despliegues automatizados, reversión rápida, variables de secreto fuera del código (gestores de secretos, variables de entorno).

### Herramientas específicas relevantes (categorizadas)

#### Control de versiones

- **Git:** control de versiones distribuido (GitHub, GitLab, Azure DevOps, Bitbucket como plataformas de alojamiento).
- **Git LFS:** archivos binarios grandes.

#### Editores y entornos de desarrollo

- **Visual Studio Code:** editor ligero, extensiones, depuración integrada.
- **IntelliJ IDEA / PyCharm / WebStorm (JetBrains):** IDEs con refactorización avanzada y soporte a frameworks.
- **Eclipse:** IDE Java de código abierto.
- **Vim / Neovim:** editores de terminal extensibles.

#### Build y gestores de paquetes

- **npm / yarn / pnpm:** JavaScript/TypeScript.
- **pip / poetry / uv:** Python.
- **Maven / Gradle:** Java/Kotlin.
- **NuGet / dotnet CLI:** .NET.
- **Cargo:** Rust.
- **Go modules:** Go.

#### Calidad estática y linting

- **ESLint / Prettier:** JavaScript/TypeScript.
- **SonarQube / SonarQube Cloud:** análisis estático y calidad multi-lenguaje.
- **PMD / Checkstyle:** Java.
- **flake8 / black / mypy:** Python.
- **golangci-lint:** Go.

#### Pruebas

- **JUnit / TestNG:** Java.
- **pytest / unittest:** Python.
- **Jest / Vitest / Mocha:** JavaScript/TypeScript.
- **NUnit / xUnit:** .NET.
- **Cucumber / SpecFlow:** BDD.

#### CI/CD y automatización

- **GitHub Actions, GitLab CI, Azure Pipelines, Jenkins, CircleCI:** pipelines de integración y despliegue continuo.
- **Docker:** contenedores para entornos consistentes de desarrollo y CI.
- **Terraform / Ansible / Pulumi:** infraestructura como código y configuración.

#### Gestión de secretos y seguridad

- **HashiCorp Vault, AWS Secrets Manager, Azure Key Vault:** almacenamiento de secretos.
- **OWASP Dependency-Check, Snyk, npm audit:** escaneo de dependencias vulnerables.
- **SAST/DAST:** análisis estático y dinámico de seguridad.

## Configuración

Las herramientas deben configurarse como código, versionadas en control de versiones y revisables mediante pull requests. Ejemplos de configuración habitual:

- Archivos de lint y formato (`.eslintrc`, `.prettierrc`, `pyproject.toml`, `EditorConfig`) revisados en el repositorio.
- Pipelines de CI definidos como YAML en Git (GitHub Actions, GitLab CI).
- Lockfiles de dependencias (`package-lock.json`, `poetry.lock`, etc.) para builds reproducibles.
- Pre-commit hooks (Husky/lint-staged) configurados para ejecutar linters y formateadores antes de los commits.
- Variables de secreto fuera del código, mediante gestores de secretos o variables de entorno.

## Limitaciones

- Las herramientas no sustituyen al proceso: una herramienta mal elegida o mal usada puede generar más ruido que valor.
- La adquisición de herramientas por moda ("herramienta del mes") sin evaluar contra el flujo del equipo reduce la productividad.
- Las versiones de herramientas cambian con frecuencia; afirmar "última versión" sin verificar puede llevar a información desactualizada.
- El exceso de herramientas puede fragmentar el flujo y dificultar la incorporación de nuevos miembros del equipo.

## Alternativas

- Desarrollar sin herramientas especializadas (edición de texto básica, builds manuales, pruebas manuales), asumiendo menor productividad y mayor riesgo de error humano.
- Usar una plataforma todo-en-uno (por ejemplo, un IDE integrado con CI y despliegue incluido) a costa de menor flexibilidad y posible vendor lock-in.
- Elegir herramientas de categorías alternativas según el stack (por ejemplo, sustituir GitHub Actions por GitLab CI, o Docker por contenedores de otra plataforma).

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[Build, integración y despliegue continuos]]
- [[Entornos y configuración]]
- [[Gestión de secretos]]
- [[MOC - Operaciones y DevOps]]
- [[MOC - Herramientas y Tecnologías]]
- [[Control de versiones y colaboración]] — práctica que estas herramientas soportan.
- [[Estrategias de branching y revisión]] — las herramientas implementan el flujo de ramas y de revisión.
- [[Revisión de código]] — la revisión suele realizarse en herramientas de este tipo.
- [[Frameworks y bibliotecas]] — los frameworks son las dependencias que estas herramientas gestionan.
