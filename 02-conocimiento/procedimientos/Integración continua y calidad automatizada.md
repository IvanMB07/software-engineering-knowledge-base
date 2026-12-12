---
tipo: procedure
ambitos: [calidad, devops, infraestructura]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[Continuous Integration - Martin Fowler]]"
  - "[[GitHub Actions Documentation]]"
---

# Integración continua y calidad automatizada

## Objetivo

Automatizar comprobaciones de calidad en los cambios de código para detectar defectos pronto, mantener la rama principal en un estado verificable y facilitar un ciclo de feedback corto entre la escritura de código y la detección de problemas. La integración continua (*CI*) combinada con calidad automatizada convierte la calidad en una propiedad medible y aplicable de forma sistemática, no puntual.

## Prerequisitos

| Prerequisito | Verificación |
|--------------|--------------|
| **Control de versiones** | Repositorio Git con estrategia de branching definida (trunk-based, GitFlow o similar) |
| **Pipeline de CI** | Plataforma configurada (GitHub Actions, GitLab CI, Azure DevOps, Jenkins) con capacidad de ejecutar jobs en cada push y pull request |
| **Suite de pruebas automatizadas** | Pruebas unitarias y de integración escritas y ejecutables sin intervención manual |
| **Definición de hecho (*Definition of Done*)** | Puede incluir pruebas aprobadas, análisis estático y objetivos de cobertura acordados para el producto |
| **Entorno de compilación aislado** | Agentes o contenedores de CI con dependencias declaradas y reproducibles |
| **Quality gates definidos** | Umbrales de cobertura, complejidad, seguridad y errores permitidos documentados y acordados por el equipo |

## Pasos

### Fase 1: Configuración del pipeline de CI

1. **Configurar desencadenadores:** ejecutar el pipeline en los pushes y pull requests relevantes según la estrategia de ramas, el coste de ejecución y el riesgo del cambio. En ramas protegidas, configurar los checks necesarios como condición de integración.
2. **Definir etapas del pipeline:** checkout, instalación de dependencias, compilación, pruebas, análisis estático, publicación de artefactos.
3. **Cachear dependencias:** acelerar builds cacheando módulos, paquetes y contenedores entre ejecuciones.
4. **Aislar entornos:** ejecutar cada build en un entorno efímero y limpio para evitar efectos secundarios entre ejecuciones.

### Fase 2: Ejecución de pruebas automatizadas

5. **Ejecutar pruebas unitarias:** suite rápida de pruebas aisladas en cada build; fallar el build si alguna prueba falla.
6. **Ejecutar pruebas de integración:** comprobar contratos e interacciones entre componentes reales dentro del límite de integración (por ejemplo, aplicación y base de datos de prueba). Utilizar dobles solo para dependencias externas fuera del alcance y complementar con pruebas de contrato cuando corresponda. Ejecutarlas antes del merge según el riesgo y la política del repositorio; optimizar su duración en lugar de omitirlas rutinariamente.
7. **Medir cobertura de pruebas:** generar informe de cobertura y publicarlo como artefacto del build.

### Fase 3: Análisis estático y calidad de código

8. **Ejecutar linters y formateadores:** verificar estilo, formato y posibles errores estáticos (ESLint, Pylint, Checkstyle, SonarLint).
9. **Medir complejidad y mantenibilidad:** complejidad ciclomática, duplicación de código, tamaño de funciones y clases; comparar contra umbrales definidos.
10. **Análisis de seguridad estático (*SAST*):** detectar vulnerabilidades en el código (inyección, exposición de secretos, funciones inseguras).
11. **Análisis de dependencias (*SCA*):** revisar librerías en busca de vulnerabilidades conocidas (CVE).

### Fase 4: Quality gate y toma de decisión

12. **Aplicar quality gate:** bloquear el *merge* si hay pruebas fallando, cobertura por debajo del umbral, vulnerabilidades críticas o errores de análisis estático no resueltos.
13. **Publicar resultados:** informe de pruebas, cobertura y análisis estático disponible para el equipo y vinculado al pull request.
14. **Notificar al equipo:** avisar de builds fallidos o aprobados mediante el canal de comunicación del equipo.

### Fase 5: Retroalimentación y mejora continua

15. **Revisar métricas de CI:** tiempo de ejecución del pipeline, tasa de fallos, tiempo medio de reparación (*MTTR*) de builds rotos.
16. **Ajustar umbrales y pruebas:** modificar quality gates, añadir pruebas para casos no cubiertos y retirar pruebas flaky.
17. **Documentar excepciones:** si se permite saltar un quality gate, registrar la justificación, el responsable y la fecha de revisión.

## Verificación

| Criterio de verificación | Cómo comprobar | Umbral de éxito |
|--------------------------|----------------|-----------------|
| **Estado de la rama principal** | Dashboard de CI e historial de builds | La rama debe mantenerse en estado integrable; investigar y resolver con prioridad los fallos, incluidos los causados por infraestructura |
| **Política de integración** | Reglas de protección y checks asociados a PR | Los checks obligatorios deben pasar antes de integrar; las excepciones operativas deben quedar autorizadas y registradas |
| **Tiempo de retroalimentación** | Medir desde push hasta resultado del pipeline | Objetivo acordado por el equipo (por ejemplo, < 10 minutos para el 90 % de los builds rápidos); no es un umbral universal |
| **Cobertura de pruebas** | Informe de cobertura publicado en CI | Cumple el umbral contextual definido por el equipo; revisar también la relevancia de las aserciones y los riesgos no cubiertos |
| **Vulnerabilidades críticas** | Informe de análisis de seguridad y excepciones | Umbral y política de excepción definidos por riesgo; un objetivo puede ser 0 críticas sin mitigación en la rama principal |

## Recuperación ante errores

| Escenario de fallo | Acción correctiva | Prevención |
|--------------------|-------------------|------------|
| **Build roto en rama principal** | 1. Revertir el commit o aplicar *hotfix* inmediato<br>2. Investigar causa raíz (*5 Whys*)<br>3. Añadir prueba que evite la regresión | Pipeline obligatorio en PR; prohibir *push* directo a `main` |
| **Pruebas flaky** | 1. Aislar la prueba<br>2. Reparar o poner en cuarentena temporalmente con responsable, ticket y fecha de caducidad<br>3. Volver a habilitar tras corregirla | Evitar dependencias de tiempo, orden o estado compartido; no mantener exclusiones indefinidas |
| **Cobertura por debajo del umbral** | 1. Revisar si la caída refleja riesgo no cubierto o código no relevante para ese objetivo<br>2. Añadir pruebas significativas o ajustar justificadamente el umbral antes de integrar | Umbral contextual documentado y aplicado en el quality gate |
| **Vulnerabilidad en dependencia** | 1. Actualizar la dependencia a versión parcheada<br>2. Si no hay parche, aplicar mitigación o aislar el componente<br>3. Registrar en el backlog de seguridad | Análisis de dependencias (*SCA*) en cada build; alertas automáticas |
| **Pipeline lento** | 1. Identificar etapas costosas<br>2. Paralelizar jobs, cachear dependencias y seleccionar pruebas afectadas sin omitir controles críticos para el riesgo del cambio | Monitorización continua de tiempos de build; optimización periódica |

## Enlaces

- [[MOC - Operaciones y DevOps]]
- [[MOC - Calidad y Testing]]
- [[Diseño para la comprobabilidad]]
- [[Cobertura y límites de las métricas]]
- [[Revisión de código]]
- [[Pruebas de rendimiento y seguridad]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[AWS Well-Architected - Reliability Pillar]]
