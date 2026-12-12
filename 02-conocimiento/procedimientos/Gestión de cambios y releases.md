---
tipo: procedure
ambitos: ["devops", "gestion"]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Semantic Versioning]]"
  - "[[Keep a Changelog]]"
  - "[[Google SRE Book - Release Engineering]]"
---


# Gestión de Cambios y Releases

## Objetivo

Planificar, aprobar, implementar y revisar cambios en el software y su infraestructura, desde el desarrollo hasta el despliegue en producción, definiendo cómo se prepara, prueba y distribuye una versión específica del software.

## Ciclo de Vida de un Cambio

### 1. Solicitud de Cambio (Change Request)
- Identificación de la necesidad de cambio (bug fix, nueva funcionalidad, mejora, cambio de infraestructura)
- Descripción del cambio, motivo, impacto esperado
- Solicitante, prioridad, fecha objetivo

### 2. Evaluación y Análisis de Impacto
- ¿Qué componentes se ven afectados?
- ¿Qué dependencias tiene el cambio?
- ¿Qué riesgos introduce?
- ¿Qué recursos se necesitan?
- ¿Cuál es el plan de reversión si algo sale mal?

### 3. Aprobación
- Definir una autoridad de cambio y criterios proporcionales al riesgo, impacto, urgencia y reversibilidad.
- Un CAB puede intervenir en cambios de alto riesgo o en organizaciones que lo requieran; no es una aprobación obligatoria para todo cambio.
- Los cambios de emergencia pueden seguir un proceso acelerado con registro de la decisión y revisión posterior.

### 4. Implementación
- Desarrollo en rama de feature
- Revisión de código (Code Review)
- Pruebas automatizadas y manuales
- Despliegue a entorno de staging
- Pruebas de aceptación en staging

### 5. Despliegue a Producción
- Despliegue a través del pipeline CI/CD aprobado
- Ventana de mantenimiento (si es necesario)
- Monitoreo durante y después del despliegue

### 6. Revisión Post-Implementación (Post-Implementation Review)
- ¿El cambio cumplió su objetivo?
- ¿Hubo incidentes o problemas inesperados?
- ¿Qué lecciones aprendidas se deben documentar?
- ¿Se actualizó documentación y runbooks?

## Tipos de Releases

| Tipo | Formato | Descripción | Ejemplo |
|------|---------|-------------|---------|
| Major | X.0.0 | Cambios incompatibles con la API pública | 2.4.1 → 3.0.0 |
| Minor | X.Y.0 | Funcionalidad nueva compatible hacia atrás | 2.4.1 → 2.5.0 |
| Patch | X.Y.Z | Correcciones compatibles hacia atrás | 2.4.1 → 2.4.2 |
| Hotfix | No es una categoría SemVer | Corrección urgente de un problema que requiere un flujo acelerado | Despliegue fuera del ciclo habitual |

## Versionado Semántico (SemVer)

Formato: `MAJOR.MINOR.PATCH`

- **MAJOR**: cambios incompatibles con la API pública de la versión anterior; antes de `1.0.0`, el contrato todavía está en desarrollo y puede cambiar sin las garantías de compatibilidad de una versión estable.
- **MINOR**: Funcionalidad nueva compatible hacia atrás
- **PATCH**: Correcciones de errores compatibles hacia atrás

Ejemplo: `2.4.1` → Mayor 2, Menor 4, Parche 1

## Estrategias de Release

### Release Basada en Fecha (Time-Based)
- Releases en fechas programadas (mensual, trimestral)
- Predecible para usuarios y equipos
- Funcionalidades no listas se posponen a la próxima release

### Release Basada en Funcionalidades (Feature-Based)
- Release cuando un conjunto de funcionalidades está listo
- Menos predecible en fecha
- Mayor flexibilidad para equipos de desarrollo

### Despliegue continuo (Continuous Deployment)
- Cada cambio que supera los controles acordados se despliega automáticamente a producción.
- Es distinto de Continuous Delivery, donde el cambio queda listo para desplegarse, pero puede requerir una aprobación o acción manual.
- Requiere automatización, observabilidad, controles de despliegue y capacidad de recuperación adecuados al riesgo.

### Release Canary
- Desplegar nueva versión a un subconjunto de usuarios
- Monitorear métricas y errores
- Expandir gradualmente al 100% si todo va bien

### Release Blue-Green
- Dos entornos equivalentes (blue y green), con configuración, capacidad y dependencias suficientemente compatibles para el cambio.
- Desplegar nueva versión en green
- Cambiar tráfico de blue a green cuando esté validado
- El cambio de tráfico puede ser rápido, pero la reversión no siempre es inmediata: migraciones de datos, efectos secundarios y compatibilidad entre versiones deben diseñarse para permitir rollback seguro.

## Gestión de Versiones en Repositorios

### Etiquetas (Tags) en Git
- Marcar commits específicos como releases
- Formato: `v1.2.3`, `v2.0.0-rc1`
- Tags anotados con mensaje y firma GPG opcional

### Ramas de Release
- `release/v1.2.0`: Rama para preparar una versión específica
- Permite correcciones de última hora sin afectar desarrollo continuo
- Se mergea a `main` y `develop` después del release

### Changelog
- Registro cronológico de cambios por versión
- Formato recomendado: Keep a Changelog
- Secciones: Added, Changed, Deprecated, Removed, Fixed, Security

## Referencias

- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [ITIL Change Management](https://www.axelos.com/)
- [Google SRE Book - Release Engineering](https://sre.google/sre-book/release-engineering/)
- [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github/)

## Ejemplo de aplicación

Equipo de desarrollo de plataforma SaaS:

1. **Ciclo de release (cadencia ilustrativa)**: menor cada dos semanas, parches según necesidad y mayor cada seis meses; adaptar la frecuencia al producto, el riesgo y la capacidad del equipo.
2. **Proceso**:
   - Desarrollador crea PR con cambios
   - Revisión de código y pruebas automatizadas
   - Merge a `develop`, despliegue a staging automático
   - QA prueba en staging, aprueba para release
   - Crear rama `release/v2.4.0` desde `develop`
   - Correcciones finales en rama de release
   - Tag `v2.4.0`, merge a `main` y `develop`
   - Despliegue a producción con estrategia canary
   - Publicar release notes en GitHub con changelog
3. **Emergencias**: crear el hotfix desde la versión afectada; aplicar revisión y pruebas críticas abreviadas pero documentadas, obtener la aprobación de emergencia definida, etiquetar y desplegar de forma controlada. Reconciliar después el cambio con las ramas activas y documentar el incidente.
4. **Comunicación**: Release notes enviadas a usuarios, announcement en canal de Slack interno

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Build, integración y despliegue continuos]]
- [[Control de versiones y colaboración]]
- [[Incidentes y aprendizaje operativo]]