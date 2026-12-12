---
tipo: practice
ambitos: [herramientas, gestion]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Atlassian Comparing Workflows]]"
  - "[[Google Engineering Practices - Code Review]]"
  - "[[Trunk Based Development]]"
---


# Estrategias de Branching y Revisión

## Objetivo

Definir cómo se organizan las ramas en un repositorio de control de versiones y cómo se revisan los cambios antes de integrarlos a la rama principal. Estas estrategias equilibran la velocidad de desarrollo con la estabilidad del código y ayudan a que los cambios se revisen y prueben antes de su despliegue.

## Estrategias de Branching

### GitHub Flow
- **Estructura**: Rama `main` como única rama de producción
- **Flujo**: Crea rama desde main → implementa → abre PR → revisa → mergea a main → despliega
- **Cuándo usar**: Equipos que despliegan frecuentemente, aplicaciones web, SaaS
- **Ventajas**: Simple y rápido; favorece mantener main en estado desplegable mediante cambios pequeños, CI y rollback.

### GitFlow
- **Estructura**: `main` (producción), `develop` (integración), `feature/*`, `release/*`, `hotfix/*`
- **Cuándo usar**: Software con versiones lanzadas, productos de escritorio, móviles
- **Ventajas**: Control sobre múltiples versiones, separación clara de etapas

### Trunk-Based Development
- **Estructura**: Una sola rama principal (`main` o `trunk`)
- **Flujo**: integrar cambios pequeños y frecuentes en trunk; cuando se usan ramas, mantenerlas de corta duración (por ejemplo, menos de uno o dos días como heurística, no como límite universal).
- **Cuándo usar**: Equipos maduros con CI/CD avanzado, microservicios
- **Ventajas**: Integración continua real, evita "merge hell"

### GitLab Flow
- **Estructura**: puede utilizar `main` junto con ramas de entorno (`production`, `staging`, `development`), según la variante y la estrategia de despliegue; no es una estructura obligatoria para todos los equipos.
- **Cuándo usar**: Equipos con múltiples entornos de despliegue
- **Ventajas**: Mapeo claro a entornos, releases controladas

## Estrategias de Revisión de Código

### Pull Request / Merge Request
- **Propósito**: Revisar cambios antes de integrarlos
- **Elementos**: Descripción, linked issues, tests, checklist de revisión
- **Revisores**: definir el número y la especialización de revisores según el riesgo, la criticidad y la política del repositorio; los cambios críticos pueden requerir revisión independiente adicional.

### Revisión por Pareja (Pair Programming)
- Dos desarrolladores escriben código juntos en tiempo real
- Revisión continua sin necesidad de PR formal

### Revisión Asíncrona
- PR abierto, revisores comentan en su tiempo
- Comentarios en líneas específicas de código

### Revisión Síncrona (Over-the-shoulder)
- Revisor se sienta con el autor y revisa juntos
- Rápido para cambios pequeños

## Checklist de Revisión de Código

### Funcionalidad
- ¿El código cumple el requisito descrito?
- ¿Se manejan casos borde y errores?
- ¿La lógica es correcta y comprensible?

### Seguridad
- ¿No hay credenciales o secretos hardcodeados?
- ¿Se validan las entradas y se aplican controles contextuales de salida (codificación, consultas parametrizadas o sanitización de HTML cuando corresponda)?
- ¿Se respetan controles de acceso y autorización?

### Rendimiento
- ¿No hay consultas N+1 o bucles ineficientes?
- ¿Se usan índices apropiados en consultas a BD?
- ¿No hay fugas de memoria o recursos?

### Mantenibilidad
- ¿Los nombres de variables/funciones son claros?
- ¿El código sigue el estilo del proyecto?

### Pruebas
- ¿Hay pruebas unitarias para la lógica nueva?
- ¿Las pruebas pasan localmente?
- ¿Se cubren casos de error y éxito?

## Referencias

- [Atlassian Comparing Workflows](https://www.atlassian.com/git/tutorials/comparing-workflows)
- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [Google Engineering Practices - Code Review](https://google.github.io/eng-practices/review/)
- [Trunk Based Development](https://trunkbaseddevelopment.com/)

## Ejemplo de aplicación

Equipo de 6 desarrolladores con GitHub Flow:

1. `main` es la rama principal que el equipo procura mantener desplegable mediante CI, protección de rama y cambios pequeños.
2. Cada funcionalidad va en rama `feature/descripcion-corta`
3. La política de ejemplo exige 2 aprobaciones para cambios a `main`; el número real debe ajustarse a la criticidad y a las reglas de protección del repositorio.
4. CI ejecuta: lint, tests unitarios, tests de integración, análisis de seguridad
5. Después del merge a `main`, el pipeline puede desplegar automáticamente o dejar el cambio listo para una aprobación de producción, según se haya adoptado Continuous Deployment o Continuous Delivery.
6. Ramas se borran después del merge para mantener limpieza

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Control de versiones y colaboración]]
- [[Build, integración y despliegue continuos]]
- [[Revisión de código]]