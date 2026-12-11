# Estrategias de Branching y Revisión

## Qué es

Las estrategias de branching y revisión definen cómo se organizan las ramas en un repositorio de control de versiones y cómo se revisan los cambios antes de integrarlos a la rama principal. Estas estrategias equilibran la velocidad de desarrollo con la estabilidad del código, garantizando que solo cambios revisados y probados lleguen a producción.

## Estrategias de Branching

### GitHub Flow
- **Estructura**: Rama `main` como única rama de producción
- **Flujo**: Crea rama desde main → implementa → abre PR → revisa → mergea a main → despliega
- **Cuándo usar**: Equipos que despliegan frecuentemente, aplicaciones web, SaaS
- **Ventajas**: Simple, rápido, main siempre desplegable
- **Desventajas**: Menos control sobre versiones simultáneas en producción

### GitFlow
- **Estructura**: `main` (producción), `develop` (integración), `feature/*`, `release/*`, `hotfix/*`
- **Flujo**: Feature desde develop → develop → release → main + develop → hotfix desde main
- **Cuándo usar**: Software con versiones lanzadas, productos de escritorio, móviles
- **Ventajas**: Control sobre múltiples versiones, separación clara de etapas
- **Desventajas**: Más complejo, ciclo de release más lento

### Trunk-Based Development
- **Estructura**: Una sola rama principal (`main` o `trunk`)
- **Flujo**: Todos commitean a trunk varias veces al día, ramas cort-lived (max 1-2 días)
- **Cuándo usar**: Equipos maduros con CI/CD avanzado, microservicios
- **Ventajas**: Integración continua real, evita "merge hell"
- **Desventajas**: Requiere feature flags y tests muy maduros

### GitLab Flow
- **Estructura**: `main` + ramas de entorno (`production`, `staging`, `development`)
- **Flujo**: Feature → development → staging → production
- **Cuándo usar**: Equipos con múltiples entornos de despliegue
- **Ventajas**: Mapeo claro a entornos, releases controladas

## Estrategias de Revisión de Código

### Pull Request / Merge Request
- **Propósito**: Revisar cambios antes de integrarlos
- **Elementos**: Descripción, linked issues, tests, checklist de revisión
- **Revisores**: Al menos 1 revisor para cambios no triviales, 2+ para cambios críticos

### Revisión por Pareja (Pair Programming)
- Dos desarrolladores escriben código juntos en tiempo real
- Revisión continua sin necesidad de PR formal
- Bueno para onboarding y conocimiento compartido

### Revisión Asíncrona
- PR abierto, revisores comentan en su tiempo
- Comentarios en líneas específicas de código
- Debe resolverse conversación antes del merge

### Revisión Síncrona (Over-the-shoulder)
- Revisor se sienta con el autor y revisa juntos
- Rápido para cambios pequeños
- Menos documentación de la revisión

## Checklist de Revisión de Código

### Funcionalidad
- ¿El código cumple el requisito descrito?
- ¿Se manejan casos borde y errores?
- ¿La lógica es correcta y comprensible?

### Seguridad
- ¿No hay credenciales o secretos hardcodeados?
- ¿Se valida y sanitiza la entrada?
- ¿Se respetan controles de acceso y autorización?

### Rendimiento
- ¿No hay consultas N+1 o bucles ineficientes?
- ¿Se usan índices apropiados en consultas a BD?
- ¿No hay fugas de memoria o recursos?

### Mantenibilidad
- ¿Los nombres de variables/funciones son claros?
- ¿El código sigue el estilo del proyecto?
- ¿Hay documentación/comentarios donde es necesario?

### Pruebas
- ¿Hay pruebas unitarias para la lógica nueva?
- ¿Las pruebas pasan localmente?
- ¿Se cubren casos de error y éxito?

## Referencias

- [Atlassian Comparing Workflows](https://www.atlassian.com/git/tutorials/comparing-workflows)
- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [Google Engineering Practices - Code Review](https://google.github.io/eng-practices/review/)
- [Microsoft Code Review Best Practices](https://learn.microsoft.com/en-us/azure/devops/repos/git/pull-requests/)
- [Trunk Based Development](https://trunkbaseddevelopment.com/)

## Ejemplo de aplicación

Equipo de 6 desarrolladores con GitHub Flow:

1. `main` es la rama de producción, siempre desplegable
2. Cada funcionalidad va en rama `feature/descripcion-corta`
3. PR requiere al menos 2 aprobaciones para cambios a `main`
4. CI ejecuta: lint, tests unitarios, tests de integración, análisis de seguridad
5. Después del merge a `main`, CD despliega a producción automáticamente
6. Ramas se borran después del merge para mantener limpieza