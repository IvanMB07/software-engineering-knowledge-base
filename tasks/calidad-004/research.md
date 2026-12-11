# Investigación: calidad-004 — Pruebas unitarias, integración y extremo a extremo

| Campo | Valor |
|-------|-------|
| ID | calidad-004 |
| Título | Pruebas unitarias, integración y extremo a extremo |
| Tipo | practice |
| Ámbitos | [calidad, testing] |
| Carpeta investigación | tasks/calidad-004/research.md |
| RUN-ID | run-20261211-block6-001 |
| Fecha | 2026-12-11 |
| Estado del artefacto | research (borrador de investigación, no nota final de SEKB) |

## 1. Definición clara y precisa

Esta práctica aplica pruebas en tres niveles clave del ciclo de desarrollo, equilibrando velocidad, coste y confianza mediante la pirámide de pruebas:

- **Pruebas unitarias:** prueban una unidad aislada de código (función, clase, método) en memoria, sin dependencias reales (uso frecuente de dobles de prueba). Rápidas, baratas, caja blanca; retroalimentación inmediata al desarrollador.
- **Pruebas de integración:** prueban la interacción entre dos o más unidades, componentes o servicios (p. ej., API + base de datos, servicio A → servicio B). Validan contratos, comunicación y flujo de datos entre unidades.
- **Pruebas extremo a extremo (E2E):** prueban un flujo completo del usuario a través del sistema, incluyendo infraestructura real o simulada (UI, API, base de datos, colas, servicios externos simulados). Lentas y frágiles; pocas, cubriendo caminos críticos.

La pirámide de pruebas sugiere muchas pruebas unitarias, algunas de integración y pocas E2E, para maximizar cobertura y confianza con el menor coste y tiempo de ejecución.

## 2. Fuentes autorizadas

| Fuente | Tipo | Aporte |
|--------|------|--------|
| ISTQB CTFL | Certificación ISTQB | Niveles de prueba (componente, integración, sistema, aceptación) y criterios de entrada/salida por nivel. |
| SWEBOK Guide v4.0 | IEEE Computer Society | KA «Software Testing»: niveles de prueba, técnicas dinámicas, proceso de prueba. Nota source en 03-fuentes/. |
| Martin Fowler | «Practical Test Pyramid» / «Mocks Aren't Stubs» (martinfowler.com) | Artículos canónicos sobre la pirámide de pruebas y el uso de dobles de prueba por nivel. |
| Google Testing Blog | Google | Prácticas de testing a escala (unitarias pequeñas y rápidas, E2E limitadas a caminos críticos). |
| Docs oficiales (ejemplo) | Jest, JUnit, Playwright, Cypress | Documentación oficial de herramientas de prueba (usadas como ejemplo, no como requisito). |

## 3. Nivel de confianza: ALTA

Consenso amplio en ISTQB, SWEBOK y literatura canónica (Fowler, Google). Solo las herramientas de ejemplo son indicativas y no prescriptivas.

## 4. Elementos clave que debe contener la nota final

- Objetivo de cada nivel y cuándo aplicarla en el ciclo de desarrollo.
- Cómo aplicarla: patrón Arrange-Act-Assert (AAA) para unitarias; prueba de contrato y entornos compartidos (contenedores/Testcontainers) para integración; entorno tipo producción y datos realistas para E2E.
- Pirámide de pruebas: proporción recomendada, por qué más unitarias que E2E, riesgos de pirámide invertida (demasiadas E2E lentas y frágiles).
- Dobles de prueba por nivel: unitarias usan dobles extensivamente; integración puede usar reales con aislamiento de red; E2E usa simulados solo para servicios externos no controlados.
- Señales de que funciona: tiempo de feedback rápido (< minutos para unitarias), pocos tests flaky, alta confianza al desplegar, defectos capturados antes de producción.
- Límites: las unitarias no validan integración (necesitan pruebas de contrato); las E2E no sustituyen a unitarias ni a integración; cada nivel necesita su propio criterio de éxito.
- Métricas: duración del suite, cobertura de código y de requisitos, porcentaje de tests flaky, defectos escapados por nivel.

## 5. Posibles wikilinks internos

Mismo bloque (BLOQUE 6): [[Verificación y validación]], [[Calidad del software]], [[Niveles y tipos de pruebas]], [[Dobles de prueba]], [[Cobertura y límites de las métricas]], [[Diseño para la comprobabilidad]].

Notas existentes en 02-conocimiento/: [[Manejo de errores]] (probar rutas de error en cada nivel), [[Arquitecturas en capas, hexagonal y limpia]] (núcleo probado con dobles sin infraestructura), [[Legibilidad y mantenibilidad del código]], [[Refactorización]] (pruebas como red de seguridad para refactorizar).

## 6. Ejemplos prácticos aplicables

- **Unitaria (JUnit/Jest):** prueba de `calcularImpuesto(monto, tasa)` con casos límite (monto cero, tasa negativa) sin tocar base de datos ni red.
- **Integración:** prueba del endpoint `POST /pedidos` contra una base de datos real en contenedor (Testcontainers/Docker), verificando que se persiste y devuelve el identificador.
- **Extremo a extremo (Playwright/Cypress):** prueba del flujo de compra: login → agregar producto → pagar → confirmación de orden, en entorno de staging.
- **Pirámide aplicada:** 70 % unitarias, 20 % integración, 10 % E2E (solo caminos críticos: registro, pago, checkout).
- **Dobles en unitarias:** stub del servicio de pago que siempre devuelve «aprobado» para probar la lógica de pedido sin llamar al proveedor real.