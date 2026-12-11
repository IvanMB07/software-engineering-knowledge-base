# Investigación: calidad-002 — Calidad del software

| Campo | Valor |
|-------|-------|
| ID | calidad-002 |
| Título | Calidad del software |
| Tipo | concept |
| Ámbitos | [calidad, fundamentos] |
| Carpeta investigación | tasks/calidad-002/research.md |
| RUN-ID | run-20261211-block6-001 |
| Fecha | 2026-12-11 |
| Estado del artefacto | research (borrador de investigación, no nota final de SEKB) |

## 1. Definición clara y precisa

**Calidad del software** es el grado en que un sistema, componente o producto de software cumple con los requisitos establecidos y con las necesidades y expectativas de los usuarios y partes interesadas en su contexto de uso. Se basa en definiciones generales de calidad (grado en que un conjunto de características inherentes cumple con los requisitos) aplicadas al software (IEEE 610.12-1990 glosario; ISO/IEC 25010).

La calidad del software es **multidimensional y contextual**: no es una propiedad binaria (tiene/no tiene calidad) ni un valor universal aplicable a todos los sistemas. Se expresa mediante atributos o características de calidad (funcionalidad, rendimiento, seguridad, usabilidad, mantenibilidad, portabilidad, fiabilidad, compatibilidad, safety) y sus umbrales aceptables deben derivarse del contexto, los stakeholders y los escenarios de uso del sistema, no copiarse como valores universales (ISO/IEC 25010:2023).

Se distingue:

- **Calidad del producto:** propiedades inherentes del software (modelo de calidad de producto de ISO/IEC 25010:2023).
- **Calidad en uso:** experiencia del usuario final al operar el producto en un entorno específico (modelo de calidad en uso).

SWEBOK ubica la calidad del software en el KA «Software Quality»; está estrechamente ligada a V&V y a las pruebas, que son los mecanismos mediante los cuales se evidencia y asegura la calidad.

## 2. Fuentes autorizadas

| Fuente | Tipo | Aporte |
|--------|------|--------|
| [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] | ISO/IEC 25010:2023 | Modelo de calidad de producto vigente: 9 características de calidad del producto (incluye safety como característica nueva frente a la edición 2011) y modelo de calidad en uso; advierte que no proporciona umbrales universales. Nota source en 03-fuentes/. |
| [[ISO-IEC 25010 - Calidad de sistemas y software]] | ISO/IEC 25010:2011 (retirada) | Edición histórica con 8 características; conservada solo para rastrear citas antiguas. Nota source en 03-fuentes/. |
| IEEE 610.12-1990 | IEEE | Glosario de terminología de ingeniería del software; define calidad y conceptos base. Nota source en 03-fuentes/. |
| SWEBOK Guide v4.0 | IEEE Computer Society | KA «Software Quality»: calidades de producto y de proceso, coste de calidad, calidad en uso. Nota source en 03-fuentes/. |
| ISO/IEC 12207 | ISO/IEC | Procesos de ciclo de vida con actividades de aseguramiento de calidad y evaluación. |

## 3. Nivel de confianza: ALTA

Modelo ISO/IEC 25010:2023 vigente (2023) con nota source ya en el repo; definición general estable en IEEE 610.12 y SWEBOK. Riesgo mínimo; solo se debe citar la edición usada (2023 vs 2011 retirada).

## 4. Elementos clave que debe contener la nota final

- Definición multidimensional y contextual de calidad del software; rechazo de umbrales universales.
- Modelo ISO/IEC 25010:2023: tabla de las 9 características de calidad del producto y sus subcaracterísticas (funcionalidad, rendimiento, compatibilidad, usabilidad, seguridad, mantenibilidad, portabilidad, fiabilidad, safety) y breve mención al modelo de calidad en uso.
- Diferencia calidad de producto vs calidad en uso.
- Diferencia «calidad del software» (concepto) vs «atributos de calidad» (propiedades concretas negociadas por arquitectura/sistema).
- Relación con V&V y pruebas: la calidad se declara con requisitos y se evidencia con verificación/validación.
- Coste de calidad (prevención, evaluación, fallos internos y externos) como marco de decisión de inversión.
- Deuda técnica como antipatrón que degrada la calidad con el tiempo.
- Señales de calidad baja y alta (defectos escapados, tiempo de cambio, satisfacción del usuario).

## 5. Posibles wikilinks internos

Mismo bloque (BLOQUE 6): [[Verificación y validación]], [[Niveles y tipos de pruebas]], [[Pruebas unitarias, integración y extremo a extremo]], [[Dobles de prueba]], [[Cobertura y límites de las métricas]], [[Pruebas de rendimiento y seguridad]], [[Revisión de código]].

Notas existentes en 02-conocimiento/: [[Atributos de calidad y restricciones]], [[Atributos de calidad y trade-offs]], [[Deuda técnica]], [[Arquitecturas en capas, hexagonal y limpia]], [[Manejo de errores]], [[Refactorización]], [[Legibilidad y mantenibilidad del código]].

Fuentes en 03-fuentes/: [[ISO-IEC 25010-2023 - Modelo de calidad del producto]], [[ISO-IEC 25010 - Calidad de sistemas y software]], [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]], [[SWEBOK Guide v4.0 - IEEE Computer Society]].

## 6. Ejemplos prácticos aplicables

- Definir umbrales contextuales: «disponibilidad 99.9 % en horario de oficina», «tiempo de respuesta de API < 200 ms p95», «ninguna vulnerabilidad crítica en dependencias».
- Matriz calidad vs esfuerzo para priorizar atributos de calidad en el diseño arquitectónico (trade-offs).
- Definition of Done que incluya criterios de calidad no funcionales (pruebas de rendimiento, revisión de seguridad).
- Métricas de calidad: defectos escapados a producción, tiempo medio de recuperación, cobertura de pruebas por requisito crítico.