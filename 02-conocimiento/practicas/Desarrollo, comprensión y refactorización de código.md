---
tipo: practice
ambitos: [ia, programacion]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[ISO-IEC 12207 - Ciclo de vida del software]]"
  - "[[ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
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

El desarrollo, comprensión y refactorización de código asistidos por IA son importantes porque el código es el artefacto central del software y la mayor parte del coste de vida de un sistema está en su mantenimiento y evolución. La IA acelera la escritura de código rutinario, la comprensión de bases de código heredadas y la aplicación segura de refactorizaciones, pero no elimina la necesidad de revisión humana, pruebas y control de calidad.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Exista código heredado difícil de entender sin documentación y se necesite explicar funciones, clases y flujos en lenguaje natural.
- Se escriba código repetitivo (boilerplate) y pruebas unitarias, y se quiera generar código y casos de borde asistidos por IA.
- La refactorización manual sea lenta y arriesgada, y se quieran sugerencias de refactorización (extraer método, renombrar, etc.) con contexto.
- La documentación de código esté desactualizada y se quiera generar y mantener comentarios y documentación asistidamente.
- Haya que detectar code smells y complejidad excesiva (funciones largas, duplicación, alta complejidad ciclomática).
- Sea necesario migrar código entre lenguajes o versiones.

No aplicar esta práctica sin revisión humana, sin pruebas que respalden los cambios, ni para enviar código propietario, secretos, credenciales o datos sensibles a modelos públicos sin anonimización y revisión legal.

## Cómo aplicarla

### Principios clave

1. **El desarrollador mantiene la autoridad (human-in-the-loop):** la IA genera código; el desarrollador lo revisa, lo entiende, lo prueba y lo aprueba. El código generado por IA requiere revisión humana, comprensión suficiente y validación mediante pruebas y análisis adecuados al riesgo. El desarrollador sigue siendo responsable del comportamiento y la calidad del código.
2. **El código generado por IA debe tener pruebas:** cualquier código producido o modificado por IA debe ir acompañado de pruebas que verifiquen su comportamiento. Antes de una refactorización asistida por IA, conviene disponer de pruebas de caracterización o una estrategia alternativa de validación que permita detectar cambios de comportamiento.
3. **Comprender antes de modificar:** no se debe ejecutar ni comprometer código generado por IA que el desarrollador no entienda. Si la IA explica un fragmento de forma incorrecta o incompleta, se debe investigar hasta comprenderlo antes de usarlo.
4. **Refactorizar en pequeños pasos con protección:** la refactorización asistida por IA debe hacerse en cambios pequeños y aislados, cada uno con tests que pasen antes y después. Evitar "big bangs" de refactorización generados por IA que toquen muchas zonas a la vez.
5. **Privacidad y propiedad intelectual:** no enviar código propietario, secretos, credenciales o datos sensibles a modelos públicos sin anonimización y revisión legal. Preferir despliegues privados o modelos con garantías de no-retención cuando el código es sensible o está bajo restricciones de licencia.

### Pasos de aplicación (ejemplo: módulo de facturación heredado)

1. **Comprensión del código:** pedir a la IA que explique una función (por ejemplo, `calcularTotalConDescuento`), sus entradas, salidas y reglas de negocio implícitas.
2. **Detección de problemas:** pedir a la IA que señale funciones largas, duplicación, nombres confusos y alta complejidad ciclomática.
3. **Extracción de pruebas:** antes de tocar nada, pedir a la IA que genere pruebas unitarias que cubran el comportamiento actual (casos normales, casos límite, errores).
4. **Refactorización asistida:** pedir a la IA que extraiga métodos, renombre variables y sustituya condicionales por polimorfismo (si aplica), un cambio a la vez.
5. **Verificación:** ejecutar las pruebas generadas antes y después de cada cambio para confirmar que el comportamiento se preserva.
6. **Agregar nueva funcionalidad:** una vez el código es comprensible y tiene pruebas, agregar la nueva funcionalidad con su prueba correspondiente (por ejemplo, un nuevo tipo de impuesto).
7. **Revisión humana:** el desarrollador revisa el código refactorizado, confirma que lo entiende y aprueba el cambio.

### Mejores prácticas operativas

- Pedir código con comentarios y explicación: solicitar que la IA justifique cada decisión de diseño en el código generado.
- Generar pruebas antes del código (TDD asistido): usar la IA para escribir pruebas a partir de criterios de aceptación, luego generar código que las pase.
- Revisar seguridad: el código de IA puede introducir vulnerabilidades (inyección, credenciales hardcodeadas, validaciones faltantes); revisar con criterios de seguridad y controles proporcionales al impacto del cambio.
- Evitar dependencias innecesarias: la IA puede sugerir librerías para problemas sencillos; evaluar si realmente se necesitan.
- Versionar cambios de IA: conservar el prompt y la salida para auditoría y reproducibilidad.

### Formato de salida recomendado de la IA (refactorización)

```
Refactorización sugerida: Extraer método
Código original: calcularTotalConDescuento() (ver líneas 93-103)
Cambio propuesto: extraer calcularSubtotalConDescuento(cantidad, precio, clienteTipo)
Motivo: reducir complejidad, eliminar duplicación, mejorar nombre e intención
Comportamiento externo: se preserva (mismo resultado para mismos inputs)
Pruebas necesarias: test_calcularSubtotalConDescuento, test_calcularTotalConDescuento
Riesgo: bajo (cambio localizado, sin efectos secundarios)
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
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[Cunningham - The WyCash Portfolio Management System (1992)]]
- [[Avgeriou et al. - Managing Technical Debt (2016)]]
- [[McCabe 1976 - A Complexity Measure]]
- [[Curtis 1988 - Complexity Metrics]]
- [[Martin - The Clean Architecture]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[Refactorización]]
- [[Legibilidad y mantenibilidad del código]]
