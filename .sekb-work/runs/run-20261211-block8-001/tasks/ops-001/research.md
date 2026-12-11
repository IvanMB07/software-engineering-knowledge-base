# Control de Versiones y Colaboración

## Qué es

El control de versiones es el sistema que registra cambios en archivos a lo largo del tiempo, permitiendo recuperar versiones anteriores, comparar modificaciones y colaborar de manera coordinada entre múltiples desarrolladores. La colaboración mediante control de versiones incluye flujos de trabajo, revisiones de código y procesos coordinados para integrar cambios de forma segura.

## Por qué es importante

- **Historial completo**: Rastrea quién cambió qué, cuándo y por qué
- **Recuperación**: Permite revertir a estados anteriores cuando se introduce un error
- **Colaboración paralela**: Múltiples desarrolladores trabajan simultáneamente sin sobrescribirse
- **Trazabilidad**: Conecta cambios con requisitos, issues y decisiones de diseño
- **Auditoría**: Proporciona evidencia para cumplimiento normativo y revisión de seguridad

## Conceptos Clave

### Repositorio
- **Local**: Copia completa del historial en la máquina del desarrollador
- **Remoto**: Copia compartida en servidor (GitHub, GitLab, Bitbucket, Azure DevOps)
- **Bare**: Repositorio central sin árbol de trabajo, usado como servidor central

### Commit
- Unidad atómica de cambio con mensaje descriptivo
- Identificado por hash criptográfico (SHA-1/SHA-256)
- Incluye metadatos: autor, fecha, mensaje, referencias a commits padres

### Rama (Branch)
- Línea de desarrollo independiente
- Permite trabajo paralelo sin afectar la rama principal
- Merge combina cambios de una rama en otra

### Etiqueta (Tag)
- Marca puntos específicos en el historial (versiones, releases)
- Inmutable: apunta a un commit específico

## Mejores Prácticas

### Commits Atómicos
- Cada commit representa un cambio lógico único
- Mensajes claros: tipo (feat, fix, docs, refactor, test, chore) + descripción
- Ejemplo: `feat: agregar autenticación OAuth2 para API de pagos`

### Escribir antes de commitar
- Revisar `git diff` antes de commitar
- No incluir archivos temporales, credenciales, binarios grandes
- Usar `.gitignore` para excluir archivos innecesarios

### Pull Requests / Merge Requests
- Revisión de código antes de mergear a rama principal
- Al menos un revisor para cambios críticos
- Tests automatizados ejecutados en CI antes de aprobar

### Historial Limpio
- Rebase interactivo para limpiar commits intermedios antes de merge
- Squash de commits de "work in progress" en commits finales
- Evitar commits de "fix fix fix" en el historial principal

## Flujos de Trabajo Comunes

### GitFlow
- `main`: Código de producción estable
- `develop`: Rama de integración para próxima versión
- `feature/*`: Nuevas funcionalidades
- `release/*`: Preparación de release
- `hotfix/*`: Correcciones urgentes de producción

### GitHub Flow
- `main`: Siempre desplegable
- Ramas de feature cortas directamente desde main
- PR con revisión y CI antes de merge
- Despliegue continuo después de merge

### Trunk-Based Development
- Todos commitean a `main` (o rama principal) varias veces al día
- Feature flags para ocultar funcionalidad incompleta
- Requiere automatización de pruebas muy madura

## Referencias

- [Pro Git Book](https://git-scm.com/book/en/v2)
- [Atlassian Git Tutorials](https://www.atlassian.com/git/tutorials)
- [GitHub Flow Guide](https://guides.github.com/introduction/flow/)
- [GitFlow](https://nvie.com/posts/a-successful-git-branching-model/)
- [Trunk Based Development](https://trunkbaseddevelopment.com/)

## Ejemplo de aplicación

Equipo de desarrollo de una aplicación SaaS:

1. Desarrollador crea rama `feature/pago-con-tarjeta` desde `main`
2. Implementa cambios, hace commits atómicos con mensajes descriptivos
3. Abre Pull Request describiendo cambios y pruebas realizadas
4. Revisor revisa código, solicita cambios, aprueba
5. CI ejecuta tests automatizados (unitarias, integración, seguridad)
6. Merge a `main`, despliegue automático a entorno de staging
7. Después de validación, despliegue a producción