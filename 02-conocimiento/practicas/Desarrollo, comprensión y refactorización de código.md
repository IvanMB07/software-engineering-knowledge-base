---
tipo: practice
ambitos: [ia, programacion]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
  - "[[ISO-IEC 25010-2023 - Modelo de calidad del producto]]"
  - "[[Cunningham - The WyCash Portfolio Management System (1992)]]"
  - "[[Avgeriou et al. - Managing Technical Debt (2016)]]"
  - "[[McCabe 1976 - A Complexity Measure]]"
  - "[[Curtis 1988 - Complexity Metrics]]"
  - "[[Martin - The Clean Architecture]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
---

# Desarrollo, comprensión y refactorización de código

## Objetivo

Escribir, explicar, documentar, probar y reestructurar código fuente aplicando IA (modelos de lenguaje grande, agentes y generación asistida): generación de código a partir de requisitos o pruebas, explicación de código existente, generación de documentación y pruebas, y refactorización asistida (extraer método, renombrar, sustituir condicionales, eliminar duplicación, etc.).

El desarrollo, comprensión y refactorización de código asistidos por IA pueden apoyar tareas rutinarias y la comprensión de bases heredadas. El mantenimiento y la evolución pueden representar una parte importante del coste del ciclo de vida, aunque su proporción varía según el sistema. La IA no elimina la necesidad de revisión, pruebas y control de calidad.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Exista código heredado difícil de entender sin documentación y se necesite explicar funciones, clases y flujos en lenguaje natural.
- Se escriba código repetitivo (boilerplate) y pruebas unitarias, y se quiera generar código y casos de borde asistidos por IA.
- La refactorización manual sea lenta y arriesgada, y se quieran sugerencias de refactorización (extraer método, renombrar, etc.) con contexto.
- La documentación de código esté desactualizada y se quiera generar y mantener comentarios y documentación asistidamente.
- Haya que detectar code smells y complejidad excesiva (funciones largas, duplicación, alta complejidad ciclomática).
- Sea necesario migrar código entre lenguajes o versiones.

No integrar código generado sin revisión y validación proporcionales al riesgo. Antes de enviar código propietario, secretos o datos sensibles a un proveedor externo, evaluar contrato, finalidad, base jurídica, retención, región y controles; minimizar o anonimizar datos cuando sea viable. La seudonimización no equivale a anonimización.

## Cómo aplicarla

### Principios clave

1. **El desarrollador mantiene la autoridad (human-in-the-loop):** la IA genera código; el desarrollador lo revisa, lo entiende, lo prueba y lo aprueba. El código generado por IA requiere revisión humana, comprensión suficiente y validación mediante pruebas y análisis adecuados al riesgo. El desarrollador sigue siendo responsable del comportamiento y la calidad del código.
2. **Validar los cambios con evidencia adecuada:** los cambios que alteren comportamiento deben contar con pruebas relevantes; para refactorizaciones, utilizar pruebas de caracterización u otra estrategia que ayude a detectar cambios no deseados. La suite no demuestra por sí sola equivalencia completa.
3. **Comprender antes de modificar:** no se debe ejecutar ni comprometer código generado por IA que el desarrollador no entienda. Si la IA explica un fragmento de forma incorrecta o incompleta, se debe investigar hasta comprenderlo antes de usarlo.
4. **Refactorizar en pequeños pasos con protección:** la refactorización asistida por IA debe hacerse en cambios pequeños y aislados, cada uno con tests que pasen antes y después. Evitar "big bangs" de refactorización generados por IA que toquen muchas zonas a la vez.
5. **Privacidad y propiedad intelectual:** minimizar el contexto enviado a herramientas externas y aplicar controles contractuales, de acceso, retención y región. Preferir entornos aprobados para código sensible; una política de no-retención no sustituye la evaluación legal y de seguridad.

### Pasos de aplicación (ejemplo: módulo de facturación heredado)

1. **Comprensión del código:** pedir a la IA que explique una función (por ejemplo, `calcularTotalConDescuento`), sus entradas, salidas y reglas de negocio implícitas.
2. **Detección de problemas:** pedir a la IA que señale funciones largas, duplicación, nombres confusos y alta complejidad ciclomática.
3. **Extracción de pruebas:** antes de modificar, pedir a la IA propuestas de pruebas para casos normales, límites y errores; revisar las expectativas con requisitos, comportamiento observado y fuentes independientes.
4. **Refactorización asistida:** pedir a la IA que extraiga métodos, renombre variables y sustituya condicionales por polimorfismo (si aplica), un cambio a la vez.
5. **Verificación:** ejecutar pruebas relevantes antes y después de cada cambio. Sus resultados aportan evidencia sobre el comportamiento, pero no prueban por sí solos que todos los efectos externos se preserven.
6. **Agregar nueva funcionalidad:** una vez el código es comprensible y tiene pruebas, agregar la nueva funcionalidad con su prueba correspondiente (por ejemplo, un nuevo tipo de impuesto).
7. **Revisión humana:** el desarrollador revisa el código refactorizado, confirma que lo entiende y aprueba el cambio.

### Mejores prácticas operativas

- Pedir código con comentarios y explicación: solicitar que la IA justifique cada decisión de diseño en el código generado.
- Generar pruebas antes del código (TDD asistido): usar la IA para escribir pruebas a partir de criterios de aceptación, luego generar código que las pase.
- Revisar seguridad: el código de IA puede introducir vulnerabilidades (inyección, credenciales hardcodeadas, validaciones faltantes); revisar con criterios de seguridad y controles proporcionales al impacto del cambio.
- Evitar dependencias innecesarias: la IA puede sugerir librerías para problemas sencillos; evaluar si realmente se necesitan.
- Trazabilidad: registrar cambios, revisiones y versiones de herramientas cuando sea útil; no conservar indiscriminadamente prompts o salidas que puedan contener secretos, datos personales o código confidencial.

### Formato de salida recomendado de la IA (refactorización)

```
Refactorización sugerida: Extraer método
Código original: calcularTotalConDescuento() (ver líneas 93-103)
Cambio propuesto: extraer calcularSubtotalConDescuento(cantidad, precio, clienteTipo)
Motivo: reducir complejidad, eliminar duplicación, mejorar nombre e intención
Comportamiento externo: hipótesis de preservación pendiente de comprobar
Pruebas necesarias: test_calcularSubtotalConDescuento, test_calcularTotalConDescuento
Riesgo: estimación inicial del modelo, no validada; el equipo debe evaluar alcance, dependencias y efectos secundarios.
Validación: ejecutar suite de pruebas antes y después
```

## Señales de que funciona

- El código es más legible, mantenible y testeable, con pruebas de seguridad que permiten evolucionar el módulo sin introducir regresiones.
- Tras cada refactorización, el comportamiento externo se preserva (la suite de pruebas pasa antes y después de cada cambio).
- El desarrollador entiende el código generado o modificado por IA antes de comprometerlo.
- Se detectan y reducen code smells y complejidad excesiva (funciones largas, duplicación, alta complejidad ciclomática).
- Cada cambio asistido por IA queda versionado con su prompt y salida para auditoría y reproducibilidad.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[Cunningham - The WyCash Portfolio Management System (1992)]]
- [[Avgeriou et al. - Managing Technical Debt (2016)]]
- [[McCabe 1976 - A Complexity Measure]]
- [[Curtis 1988 - Complexity Metrics]]
- [[Martin - The Clean Architecture]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[Refactorización]]
- [[Legibilidad y mantenibilidad del código]]
- [[Revisión de código]] — la revisión valida el código producido o reestructurado.
