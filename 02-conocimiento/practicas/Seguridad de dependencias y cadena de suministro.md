---
tipo: practice
ambitos:
  - seguridad
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[OWASP Dependency-Check]]"
  - "[[NIST SP 800-53]]"
  - "[[SLSA Framework]]"
  - "[[NIST SP 800-218 - Secure Software Development Framework]]"
---


# Seguridad de Dependencias y Cadena de Suministro

## Qué es

La seguridad de dependencias y la cadena de suministro abarca las prácticas y mecanismos para asegurar que todas las componentes externas (bibliotecas, frameworks, servicios, contenedores, dependencias transitivas) utilizadas en un proyecto de software tengan procedencia e integridad verificables y se gestionen frente a vulnerabilidades conocidas. El análisis automatizado no demuestra que una dependencia esté libre de vulnerabilidades. Dado que el software moderno depende en gran medida de componentes de código abierto y servicios externos, esta área se ha convertido en crítica para la seguridad global del sistema.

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
4. **Licencias incompatibles**: Riesgos legales y de seguridad por uso indebido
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

- **Herramientas SCA**: Dependabot, GitHub Advanced Security, Snyk, OWASP Dependency-Check, Trivy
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
- **GitHub Advanced Security**: Dependency scanning automático
- **Dependabot**: Automated dependency updates
- **Snyk**: Comprehensive scanning and fixing
- **OWASP Dependency-Check**: Open source scanning

### Python
- **pip-audit**: herramienta externa para auditar dependencias Python frente a avisos conocidos.
- **Safety**: Check dependencies against known vulnerabilities
- **pipenv/safety**: Integration with package managers
- **PyPI security advisories**: Official advisories

### Java
- **OWASP Dependency-Check / OSV**: herramientas y bases de datos para relacionar componentes con avisos conocidos; verificar el soporte del ecosistema y la cobertura del escáner.
- **OWASP Dependency-Check**: Java scanning
- **Snyk**: Multi-language support
- **GitHub Advisory Detection**: For GitHub repositories

### Node.js with Docker
- **Imágenes base**: preferir imágenes oficiales y mantenidas; para builds reproducibles, fijar una versión concreta y, cuando proceda, el digest de la imagen. Etiquetas móviles como `lts-alpine` pueden cambiar con el tiempo.
- **Slim images**: Menos capas, superficie de ataque reducida
- **Distroless images**: Sin shell, solo la aplicación
- **Image scanning**: Trivy, Hadolint, container-scanning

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
- SLSA (Supply-chain Levels for Software Artifacts): https://slsa.dev/spec/v1.2/ — especificación con tracks de Build y Source y niveles progresivos para procedencia e integridad de artefactos. No es un formato SBOM; los SBOM son inventarios de componentes y pueden complementar la procedencia SLSA.
- NIST SSDF (SP 800-218): https://csrc.nist.gov/pubs/sp/800/218/final
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)

## Ejemplo de Aplicación

Para una aplicación Node.js con múltiples dependencias:

### Configuración package.json
```json
{
  "name": "e-commerce-app",
  "version": "1.0.0",
  "dependencies": {
    "express": "^4.18.2",
    "mongoose": "<rango-de-versiones-definido-por-la-politica-del-proyecto>",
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
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  dependency-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Dependency Review
        uses: actions/dependency-review@v4
        with:
          fail-on: critical
          
      - name: npm audit
        run: npm audit --production --audit-level=high
```

## Riesgos Específicos Notables

- **event-stream (2018)**: Paquete malicioso en npm que comprometía billeteras de cryptocurrency
- **event-iterator**: Similar attack vector through dependency chain
- **ua-parser-js**: Vulnerabilidad que permitía fingerprinting de usuarios
- Eventos recurrentes en PyPI, RubyGems, Packagist

## Indicadores de Dependencias Sanas

- Mantenedor activo con releases recientes
- Buena cobertura de tests
- Documentación clara
- Uso amplio en la comunidad
- Políticas de seguridad definidas
- Respuesta a CVE y vulnerabilidades

## Enlaces

- [[Modelado de amenazas]]
- [[Principios de seguridad]]
- [[Validación de entradas]]
- [[Gestión de secretos]]
- [[Autenticación y autorización]]
- [[Seguridad de dependencias y cadena de suministro]]
- [[MOC - Seguridad]]
- [[MOC - Operaciones y DevOps]]
- [[Integración continua y calidad automatizada]]
- [[Sistemas de build y CI-CD]] — el pipeline ejecuta los análisis de dependencias.
- [[Herramientas de testing, observabilidad y seguridad]] — herramientas SCA que detectan vulnerabilidades en dependencias.
