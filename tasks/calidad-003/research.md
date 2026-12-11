# Investigación: calidad-003 — Niveles y tipos de pruebas

| Campo | Valor |
|-------|-------|
| ID | calidad-003 |
| Título | Niveles y tipos de pruebas |
| Tipo | concept |
| Ámbitos | [calidad, testing] |
| Carpeta investigación | tasks/calidad-003/research.md |
| RUN-ID | run-20261211-block6-001 |
| Fecha | 2026-12-11 |
| Estado del artefacto | research (borrador de investigación, no nota final de SEKB) |

## 1. Definición clara y precisa

**Niveles de pruebas** son las etapas o granos de prueba en los que se aplica el testing, según el artefacto bajo prueba y su alcance: componente/unidad, integración, sistema y aceptación (clásica pirámide de pruebas). Cada nivel tiene su propio objetivo, entrada, criterios de entrada/salida y entorno.

**Tipos de pruebas** son lo que se evalúa en cada prueba: funcional vs no funcional; caja blanca, caja gris y caja negra; pruebas estáticas vs dinámicas; pruebas de confirmación (re-test) vs pruebas de regresión.

Los niveles y los tipos son dimensiones distintas: un mismo tipo (p. ej., funcional) puede ejecutarse en varios niveles, y un mismo nivel puede incluir varios tipos.

## 2. Fuentes autorizadas

| Fuente | Tipo | Aporte |
|--------|------|--------|
| SWEBOK Guide v4.0 | IEEE Computer Society | KA «Software Testing»: niveles de prueba, tipos, técnicas de diseño de casos de prueba, proceso de prueba (planificación, especificación, ejecución, evaluación). Nota source en 03-fuentes/. |
| ISTQB | Certified Tester Foundation Level (CTFL) | Fundamentos de prueba: niveles (componente, integración, sistema, aceptación), tipos (funcional, no funcional, caja blanca/negra/gris), pruebas de confirmación y regresión, pirámide de pruebas como modelo de equilibrio coste/confianza/velocidad. |
| IEEE 829 | IEEE | Estándar para documentación de software de prueba (planes, casos, especificaciones, informes de incidente). |
| ISO/IEC/IEEE 29119 | ISO/IEC | Procesos de prueba de software: procesos organizacionales, de gestión de pruebas, de pruebas dinámicas y técnicas de prueba. |

## 3. Nivel de confianza: ALTA

Modelos consolidados y estandarizados (ISTQB CTFL, SWEBOK KA Software Testing, IEEE 829, ISO/IEC/IEEE 29119). Los nombres de niveles y tipos son de uso generalizado en la industria.

## 4. Elementos clave que debe contener la nota final

- Definición de niveles de pruebas y de tipos de pruebas, enfatizando que son dimensiones distintas (no son sinónimos).
- Tabla de los 4 niveles clásicos: componente/unidad, integración, sistema, aceptación — objetivo, artefacto probado, entorno, quién lo ejecuta.
- Pirámide de pruebas: más pruebas de nivel bajo (rápidas, baratas), pocas de nivel alto (lentas, caras); propósito y sesgos (sobre-reliance en E2E).
- Tabla de tipos: funcional vs no funcional; caja blanca/caja gris/caja negra; estática vs dinámica; confirmación vs regresión.
- Ejemplos de tipo no funcional: rendimiento, carga, estrés, seguridad, usabilidad, compatibilidad, portabilidad, mantenibilidad.
- Criterios de entrada y salida por nivel (entrada/salida definidos en IEEE 829 / 29119).
- Relación con V&V: verificación predomina en niveles bajos; validación predomina en sistema y aceptación (ver [[Verificación y validación]]).
- Técnicas de diseño de casos de prueba: partición de equivalencia, valores límite, tablas de decisiones, transiciones de estado, flujo de control/ datos (caja blanca).
- Límites: ningún nivel sustituye a otro; la cobertura de un nivel no garantiza calidad en otro.

## 5. Posibles wikilinks internos

Mismo bloque (BLOQUE 6): [[Verificación y validación]], [[Calidad del software]], [[Pruebas unitarias, integración y extremo a extremo]], [[Dobles de prueba]], [[Cobertura y límites de las métricas]], [[Pruebas de rendimiento y seguridad]].

Notas existentes en 02-conocimiento/: [[Manejo de errores]] (pruebas de manejo de errores como tipo no funcional/funcional), [[Arquitecturas en capas, hexagonal y limpia]] (pruebas por nivel y por capa), [[Principios de diseño]] (testabilidad como consecuencia del buen diseño).

Fuentes en 03-fuentes/: [[SWEBOK Guide v4.0 - IEEE Computer Society]], [[IEEE 830 - Especificación de requisitos de software]] (requisitos verificables como entrada a pruebas).

## 6. Ejemplos prácticos aplicables

- **Nivel componente:** prueba unitaria de una función `calcularDescuento(precio, porcentaje)` con varios valores de entrada (caja blanca).
- **Nivel integración:** prueba de integración entre el servicio de pedidos y el servicio de pagos mediante contrato de API (contrato de integración).
- **Nivel sistema:** prueba funcional de extremo reducido: flujo de compra completo en entorno de staging con base de datos real.
- **Nivel aceptación:** UAT con usuarios reales validando criterios de aceptación de una historia de usuario.
- **Tipo no funcional:** prueba de carga con 1000 usuarios concurrentes sobre el endpoint de checkout (rendimiento).
- **Tipo caja negra:** prueba de la API pública sin conocer el código interno, solo contrato y respuestas esperadas.
- **Regresión:** re-ejecutar el suite de pruebas tras cada cambio para asegurar que no se rompió funcionamiento previo.