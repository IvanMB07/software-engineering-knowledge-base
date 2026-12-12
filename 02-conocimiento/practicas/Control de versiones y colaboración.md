---
tipo: practice
ambitos: [herramientas, gestion]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[Pro Git Book]]"
  - "[[Git Hash Function Transition]]"
  - "[[GitHub Flow Guide]]"
  - "[[GitFlow]]"
---


# Control de Versiones y Colaboración

## Objetivo

Registrar cambios en archivos a lo largo del tiempo, permitiendo recuperar versiones anteriores, comparar modificaciones y colaborar de manera coordinada entre múltiples desarrolladores. El control de versiones proporciona historial completo, trazabilidad y capacidad de recuperación ante errores.

## Alcance y Conceptos Clave

### Repositorio
- **Local**: Copia completa del historial en la máquina del desarrollador
- **Remoto**: Copia compartida en servidor (GitHub, GitLab, Bitbucket, Azure DevOps)
- **Bare**: Repositorio central sin árbol de trabajo, usado como servidor central

### Commit
- Unidad atómica de cambio con mensaje descriptivo
- Identificado por un hash de objeto; SHA-1 es el formato histórico habitual y Git admite repositorios con formato SHA-256, cuya interoperabilidad con repositorios SHA-1 y soporte de hosting deben comprobarse.
- Incluye metadatos: autor, fecha, mensaje, referencias a commits padres

### Rama (Branch)
- Línea de desarrollo independiente
- Permite trabajo paralelo sin afectar la rama principal
- Merge combina cambios de una rama en otra

### Etiqueta (Tag)
- Marca puntos específicos en el historial (versiones, releases)
- Debe tratarse como referencia inmutable por convención; proteger las etiquetas de release y restringir su modificación en el servidor.

## Mejores Prácticas

### Commits Atómicos
- Cada commit representa un cambio lógico único
- Mensajes claros: tipo (feat, fix, docs, refactor, test, chore) + descripción
- Ejemplo: `feat: agregar autenticación OAuth2 para API de pagos`

### Revisión antes de commitar
- Revisar `git diff` antes de commitar
- No incluir archivos temporales, credenciales, binarios grandes
- Usar `.gitignore` para excluir archivos innecesarios

### Pull Requests / Merge Requests
- Revisión de código antes de mergear a rama principal
- Al menos un revisor para cambios críticos
- Tests automatizados ejecutados en CI antes de aprobar

### Historial Limpio
- Rebase interactivo para ordenar commits propios antes de integrar; no reescribir ramas compartidas sin coordinación.
- Squash de commits de "work in progress" cuando la política del repositorio lo requiera.
- Evitar commits de "fix fix fix" en el historial principal

## Flujos de Trabajo Comunes

### GitHub Flow
- `main`: Rama principal que el equipo procura mantener en estado desplegable mediante CI y políticas de integración.
- Ramas de feature cortas directamente desde main
- PR con revisión y CI antes de merge
- Desplegar después del merge según la política del equipo: Continuous Delivery puede requerir aprobación para producción; Continuous Deployment automatiza también ese paso.

### GitFlow
- `main`: Código de producción estable
- `develop`: Rama de integración para próxima versión
- `feature/*`: Nuevas funcionalidades
- `release/*`: Preparación de release
- `hotfix/*`: Correcciones urgentes de producción

### Trunk-Based Development
- Integrar cambios pequeños y frecuentes directamente en trunk o mediante ramas de vida muy corta.
- Utilizar feature flags para ocultar funcionalidad incompleta cuando sea necesario.
- Requiere CI fiable, pruebas automatizadas y disciplina de integración; no exige que todos hagan push directo a `main` varias veces al día.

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

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[Estrategias de branching y revisión]]
- [[Build, integración y despliegue continuos]]
- [[Gestión de cambios y releases]]