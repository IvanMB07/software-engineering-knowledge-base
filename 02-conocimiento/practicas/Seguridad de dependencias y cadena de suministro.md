---
tipo: practice
ambitos:
  - seguridad
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[OWASP Dependency-Check]]"
  - "[[NIST SP 800-53]]"
  - "[[SLSA Framework]]"
  - "[[NIST SP 800-218 - Secure Software Development Framework]]"
  - "[[SPDX Specification 3.0.1]]"
  - "[[ISO-IEC 5962-2026 - SPDX Specification V3.0]]"
  - "[[GitHub Actions - Secure Use and Dependency Review]]"
---


# Seguridad de Dependencias y Cadena de Suministro

## Qué es

La seguridad de dependencias y de la cadena de suministro comprende las prácticas para evaluar, inventariar y gestionar componentes externos (bibliotecas, frameworks, servicios, contenedores y dependencias transitivas), así como verificar su procedencia e integridad y responder a vulnerabilidades conocidas. El análisis automatizado no demuestra que una dependencia esté libre de vulnerabilidades. Dado que el software moderno depende en gran medida de componentes de código abierto y servicios externos, esta área se ha convertido en crítica para la seguridad global del sistema.

## Contexto y Riesgo

### Dependencia del Software Moderno

- **Número de dependencias**: varía ampliamente según el lenguaje, el gestor de paquetes, la arquitectura y el tamaño del proyecto; debe medirse en cada repositorio.
- **Cadena de suministro**: Cada dependencia trae sus propias dependencias (transitivas)
- **Superficie de ataque**: Cada dependencia es un potencial vector de ataque
- **Vulnerabilidades conocidas**: avisos y CVE publicados en distintos ecosistemas y capas.

### Riesgos Principales

1. **Componentes comprometidos**: Dependencias con código malicioso insertado
2. **Vulnerabilidades no parcheadas**: Dependencias con CVE conocidas sin actualizar
3. **Dependencias abandonadas**: Proyectos sin mantenimiento activo
4. **Licencias incompatibles**: riesgos legales y de cumplimiento por uso, distribución o modificación no conformes con las condiciones de licencia.
5. **Ataques de tipo dependency confusion**: resolución de un paquete desde un registro no confiable debido a colisiones o ambigüedades de nombres y prioridades de registro.
6. **Transitivas ocultas**: Dependencias de dependencias no visibles o documentadas

## Mejores Prácticas

### 1. Gestión de Versiones Controlada

- **Reproducibilidad**: Mantener lockfiles versionados (`package-lock.json`, `yarn.lock`, `Gemfile.lock`, `poetry.lock`) y revisar los cambios de resolución.
  - Fijar versiones exactas cuando el riesgo, la plataforma o el proceso de despliegue lo requieran.
  - Los rangos semánticos pueden utilizarse con lockfiles y actualizaciones controladas; evitar depender de etiquetas flotantes como `latest` en builds reproducibles.
- **Actualizaciones deliberadas**: Programa regular de actualización de dependencias
- **Testing previo**: Probar actualizaciones en entorno de staging antes de producción

### 2. Monitoreo de Vulnerabilidades

- **Scanning automatizado**: Herramientas que detectan CVE en dependencias
- **Alertas de seguridad**: Suscribirse a notificadores de vulnerabilidades de los mantenedores
- **Bases de datos de vulnerabilidades**: NVD, GitHub Advisory Database, OSV.dev
- **Integración CI**: Aplicar políticas de bloqueo según severidad, explotabilidad, exposición y disponibilidad de mitigaciones; no todas las alertas justifican el mismo tratamiento.

### 3. Verificación de Integridad

- **Integridad y procedencia**: Usar lockfiles, hashes, firmas, attestations o mecanismos de provenance cuando el ecosistema los soporte.
- Verificar que los controles de integridad proceden de una fuente de confianza independiente del artefacto descargado.

### 4. Principio de Mínima Dependencia

- **Solo lo necesario**: Incluir solo dependencias esenciales
- **Reemplazar con estándar**: Usar bibliotecas estándar cuando sea posible
- **Micro-libraries**: Cuidado con dependencias tiny que traen muchas transitivas
- **Evaluar costo-beneficio**: ¿Vale la pena esta dependencia o se puede implementar directamente?

### 5. Análisis de Componentes de Software (SCA)

- **Herramientas SCA**: Dependabot alerts y dependency review, Snyk, OWASP Dependency-Check, Trivy y OSV-Scanner; elegir según ecosistema y cobertura.
- **Reportes automáticos**: Reportes regulares al equipo de seguridad
- **Priorización**: Enfocarse en vulnerabilidades explotables y críticas

### 6. Repositorios Confiables

- **Registros oficiales**: Usar npmjs.com, PyPI.org, Maven Central con verificación
- **Registros privados**: Organizaciones usen repositorios internos proxy
- **Evitar registries desconocidos**: Cuidado con registries de terceros sin reputación
- **Política de organización**: Documentar qué registries están permitidos

### 7. Gestión de Dependencias Transitivas

- **Mapping visualizar**: Entender la full tree de dependencias
- **Depuración de conflictos**: Resolver versiones conflictivas
- **Remoción de unused**: Limpiar dependencias ya no usadas
- **Actualización coordinada**: Actualizar grupos de dependencias relacionadas

### 8. Licencias y Cumplimiento

- **Lista blanca de licencias**: Definir qué licencias son aceptables
- **Herramientas de compliance**: Check licencias automáticamente
- **Atribución adecuada**: Mantener registros de autores y licencias
- **Restricciones legales**: Cumplir requisitos de copyleft, attribution, etc.

## Herramientas y Ecosistemas

### JavaScript/TypeScript
- **npm audit**: Built-in, detecta vulnerabilidades conocidas
- **GitHub Dependabot**: alertas de dependencias y propuestas de actualización; Dependency Review permite evaluar cambios de dependencias en pull requests.
- **Dependabot**: Automated dependency updates
- **Snyk**: Comprehensive scanning and fixing
- **OWASP Dependency-Check**: Open source scanning

### Python
- **pip-audit**: herramienta externa para auditar dependencias Python frente a avisos conocidos.
- **Safety**: Check dependencies against known vulnerabilities
- **pipenv/safety**: Integration with package managers
- **PyPI security advisories**: Official advisories

### Java
- **OWASP Dependency-Check y OSV-Scanner**: herramientas de análisis; OSV.dev es una base de datos de avisos y vulnerabilidades. Verificar el soporte del ecosistema y la cobertura del escáner.
- **OWASP Dependency-Check**: Java scanning
- **Snyk**: Multi-language support
- **GitHub Advisory Detection**: For GitHub repositories

### Node.js with Docker
- **Imágenes base**: preferir imágenes oficiales y mantenidas; para builds reproducibles, fijar una versión concreta y, cuando proceda, el digest de la imagen. Etiquetas móviles como `lts-alpine` pueden cambiar con el tiempo.
- **Imágenes slim**: bases con menos paquetes y utilidades; revisar compatibilidad y mantenerlas actualizadas. Reducir capas por sí solo no demuestra menor superficie de ataque.
- **Imágenes distroless**: omiten shells y gestores de paquetes en runtime e incluyen el conjunto mínimo de dependencias necesario; verificar certificados, bibliotecas y requisitos de ejecución.
- **Escaneo de imágenes**: Trivy, Grype y herramientas de análisis de contenedores.
- **Lint de Dockerfiles**: Hadolint.

### Entornos de Contenedores
- **Trivy**: Vulnerability scanning for container images
- **Grype**: Binary vulnerability scanner
- **Anchore**: Policy compliance for containers
- **BuildKit**: Secure build optimization

## Ciclo de Vida de Seguridad de Dependencias

```
1. Evaluación inicial: SCA en proyecto nuevo o existente
2. Monitoreo continuo: Scans regulares en CI/CD
3. Respuesta: Evaluar y aplicar parches o actualizaciones
4. Verificación: Confirmar que la fix no rompe funcionalidad
5. Documentación: Actualizar records de dependencias
6. Repetición: Loop continuo para todo el ciclo de vida
```

## Referencias

- OWASP Dependency-Check: https://owasp.org/www-project-dependency-check/
- OWASP Supply Chain Security: https://owasp.org/www-project-supply-chain-security/
- GitHub Advisory Database: https://github.com/advisories
- NVD — National Vulnerability Database: https://nvd.nist.gov/
- CISA Known Exploited Vulnerabilities Catalog: https://www.cisa.gov/known-exploited-vulnerabilities-catalog
- **SBOM**: inventario de componentes y relaciones del software; SPDX es un estándar de intercambio de información BOM (ISO/IEC 5962:2026 para SPDX 3.0). Un SBOM no prueba por sí solo que los componentes sean seguros ni que el artefacto se haya construido de forma íntegra ([[SPDX Specification 3.0.1]]).
- **SLSA (Supply-chain Levels for Software Artifacts)**: https://slsa.dev/spec/v1.2/ — especificación con tracks de Build y Source y niveles progresivos para procedencia e integridad de artefactos. No es un formato SBOM; ambos controles son complementarios.
- NIST SSDF (SP 800-218): https://csrc.nist.gov/pubs/sp/800/218/final
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)

## Ejemplo de Aplicación

Para una aplicación Node.js con múltiples dependencias:

### Configuración package.json

Los rangos siguientes ilustran sintaxis SemVer y no son una recomendación de versiones seguras o mantenidas. Antes de utilizarlos, seleccionar versiones soportadas y corregidas según los avisos actuales y versionar el lockfile.

```json
{
  "name": "e-commerce-app",
  "version": "1.0.0",
  "dependencies": {
    "express": "^4.18.2",
    "mongoose": "^8.0.0",
    "react": "^18.2.0"
  },
  "devDependencies": {
    "webpack": "^5.88.0"
  }
}
```

### Flujo de trabajo con Dependabot
1. Dependabot analiza package.json y lock file
2. Detecta un aviso de seguridad aplicable a la versión instalada de una dependencia (identificador y severidad obtenidos del advisory real; no utilizar identificadores de ejemplo como si fueran CVE publicados).
3. Abre un PR con una versión corregida y soportada, determinada a partir del advisory y de la política de actualización del proyecto
4. CI ejecuta tests para verificar compatibilidad
5. Después de approval, merge actualiza producción
6. Dependabot continúa monitoreando nuevas vulnerabilidades

### Scanning en CI Pipeline
```yaml
# GitHub Actions example
name: Security Scan

on:
  pull_request:
    branches: [main]

permissions:
  contents: read

jobs:
  dependency-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@<SHA_COMPLETO_VERIFICADO>
      - name: Dependency Review
        uses: actions/dependency-review-action@<SHA_COMPLETO_VERIFICADO>
        with:
          fail-on-severity: high
      - uses: actions/setup-node@<SHA_COMPLETO_VERIFICADO>
        with:
          node-version: 24
      - name: Install locked dependencies
        run: npm ci
      - name: Audit dependencies
        run: npm audit --audit-level=high
```

El ejemplo presupone que el repositorio versiona un lockfile compatible con `npm ci` (por ejemplo, `package-lock.json`). Dependency Review necesita que el grafo de dependencias del repositorio esté habilitado; la acción analiza los cambios de dependencias del pull request, mientras que `npm audit` consulta los avisos aplicables al árbol resuelto.

## Riesgos Específicos Notables

- **event-stream / flatmap-stream (2018)**: se incorporó una dependencia maliciosa a event-stream 3.3.6; el advisory describe el paquete comprometido y el impacto sobre Copay. [GHSA-mh6f-8j2x-4483](https://github.com/advisories/GHSA-mh6f-8j2x-4483).
- **ua-parser-js (2021)**: se publicaron versiones maliciosas 0.7.29, 0.8.0 y 1.0.0; consultar el advisory y comprobar el rango afectado antes de evaluar una instalación. [CVE-2021-4229 / GHSA-pjwm-rvh2-c87w](https://github.com/advisories/GHSA-pjwm-rvh2-c87w).
- Eventos recurrentes en PyPI, RubyGems, Packagist

## Indicadores de Dependencias Sanas

- Mantenedor activo con releases recientes
- Buena cobertura de tests
- Documentación clara
- Uso amplio en la comunidad
- Políticas de seguridad definidas
- Respuesta a CVE y vulnerabilidades