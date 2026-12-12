---
tipo: practice
ambitos: [calidad, testing]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[McCabe 1976 - A Complexity Measure]]"
  - "[[Curtis et al. 1979 - Complexity Metrics]]"
---


# Cobertura y límites de las métricas

## Objetivo

Definir qué medir en la calidad del software mediante métricas de cobertura de pruebas y otras métricas de producto y proceso, estableciendo sus límites para evitar que una métrica se convierta en un fin en sí misma (ley de Goodhart: "cuando una medida se convierte en un objetivo, deja de ser una buena medida"). La cobertura mide cuánto del código es ejercido por las pruebas, pero no garantiza que las pruebas sean adecuadas ni que el software sea correcto.

## Cuándo aplicarla

Siempre que el equipo utilice métricas automatizadas de calidad (cobertura de código, complejidad ciclomática, duplicación, defectos, tiempo de compilación y ejecución de pruebas) para tomar decisiones de release, establecer *quality gates* o impulsar mejora continua. Es especialmente relevante en entornos con CI/CD y una definición de hecho que incluya umbrales de cobertura.

También debe aplicarse cuando se observe que el equipo empieza a "jugar" con la métrica: por ejemplo, escribiendo pruebas triviales solo para subir el porcentaje de cobertura, o ignorando defectos porque la cobertura sigue siendo alta.

## Cómo aplicarla

1. **Seleccionar métricas relevantes al contexto:** cobertura de líneas, ramas y funciones; complejidad ciclomática por método; duplicación de código; densidad de defectos (por ejemplo, defectos por KLOC, si la definición y el denominador son consistentes); tiempo de detección y recuperación, con eventos de inicio y fin definidos; MTTR se utiliza con significados distintos (*repair*, *resolve*, *recover*); tiempo de ejecución de la suite de pruebas. No utilizar densidad de defectos o KLOC para comparar directamente equipos, lenguajes o productos distintos.

2. **Establecer líneas base y umbrales realistas:** no perseguir una cobertura del 100 % de forma ciega. Definir umbrales mínimos por módulo o componente según criticidad, y aceptar zonas de menor cobertura en código de bajo riesgo o difícil de probar (interfaz de usuario, configuración, código generado).

3. **Automatizar la medición en el pipeline de CI:** ejecutar herramientas de cobertura (JaCoCo, Istanbul/nyc, Coverage.py, OpenCover) en los builds definidos por la política del repositorio y publicar el informe como artefacto.

4. **Usar las métricas como indicadores, no como objetivos de rendimiento individual:** no premiar ni sancionar a personas por subir o bajar la cobertura. El objetivo es mejorar el sistema, no el número.

5. **Complementar la cobertura con revisión de calidad de las pruebas:** revisar que las pruebas contengan aserciones significativas, cubran casos límite y no estén vacías. Considerar pruebas de mutación para validar la efectividad de la suite.

6. **Revisar periódicamente la pertinencia de cada métrica:** retirar métricas que no aporten valor de decisión y añadir nuevas según evolucione el producto.

## Señales de que funciona

- Las métricas se usan para mejorar el producto y el proceso, no para castigar a individuos.
- La cobertura crece orgánicamente con pruebas significativas, no con pruebas triviales o sin aserciones.
- Los umbrales se revisan y ajustan según el contexto y la criticidad de cada módulo.
- El equipo cuestiona métricas que no aportan valor y propone su retirada o reemplazo.
- La calidad percibida (defectos escapados, regresiones) mejora junto con las métricas, no solo el porcentaje de cobertura.

## Enlaces

- [[MOC - Calidad y Testing]]
- [[Diseño para la comprobabilidad]]
- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Niveles y tipos de pruebas]]
- [[Dobles de prueba]]
- [[Revisión de código]]
- [[Integración continua y calidad automatizada]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[McCabe 1976 - A Complexity Measure]]
- [[Curtis et al. 1979 - Complexity Metrics]]
