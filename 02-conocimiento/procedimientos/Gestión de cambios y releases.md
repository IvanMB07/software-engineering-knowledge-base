---
tipo: procedure
ambitos: ["operaciones", "gestion"]
estado: draft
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
- Cambios menores: Aprobación del lead técnico o team lead
- Cambios mayores: Aprobación del Change Advisory Board (CAB)
- Cambios de emergencia: Aprobación rápida (emergency change), revisión post-implementación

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
| Major | X.0.0 | Cambios significativos, posibles breaking changes | 2.0.0 → 3.0.0 |
| Minor | 0.X.0 | Nuevas funcionalidades compatibles hacia atrás | 2.1.0 → 2.2.0 |
| Patch | 0.0.X | Correcciones de errores, parches de seguridad | 2.1.1 → 2.1.2 |
| Hotfix | - | Corrección urgente de error crítico en producción | Despliegue fuera de ciclo |

## Versionado Semántico (SemVer)

Formato: `MAJOR.MINOR.PATCH`

- **MAJOR**: Cambios incompatibles con la versión anterior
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

### Release Continua (Continuous Release)
- Cada cambio aprobado se despliega a producción inmediatamente
- Requiere CI/CD maduro y alta confianza en pruebas automatizadas
- Común en SaaS y aplicaciones web

### Release Canary
- Desplegar nueva versión a un subconjunto de usuarios
- Monitorear métricas y errores
- Expandir gradualmente al 100% si todo va bien

### Release Blue-Green
- Dos entornos idénticos (blue y green)
- Desplegar nueva versión en green
- Cambiar tráfico de blue a green cuando esté validado
- Rollback instantáneo cambiando tráfico de vuelta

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

1. **Ciclo de release**: Menor cada 2 semanas, Parche según necesidad, Mayor cada 6 meses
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
3. **Emergencias**: Hotfix directo desde `main`, tag, despliegue inmediato
4. **Comunicación**: Release notes enviadas a usuarios, announcement en canal de Slack interno

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Build, integración y despliegue continuos]]
- [[Control de versiones y colaboración]]
- [[Incidentes y aprendizaje operativo]]