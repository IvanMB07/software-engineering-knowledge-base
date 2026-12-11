# Investigación: calidad-006 — Diseño para la comprobabilidad

**RUN-ID:** run-20261211-block6-001  
**ID:** calidad-006  
**Título:** Diseño para la comprobabilidad  
**Tipo:** principle  
**Ambios:** [calidad, diseno]  
**Estado:** hallazgo (investigación, preNota)

---

## 1. Definición clara y precisa

El **diseño para la comprobabilidad** (design for testability) es el principio de estructurar el software de modo que sus componentes, interfaces y comportamientos sean observables, controlables e isolables, para que puedan verificarse con pruebas automatizadas sin acoplamiento excesivo a infraestructura externa ni dependencias ocultas.

Un sistema comprobable permite aislar la unidad bajo prueba, inyectar sus entradas, observar sus salidas y sustituir sus dependencias por dobles de prueba, de modo que cada prueba ejecute un camino determinista y repetible. Es una propiedad de diseño, no una actividad de prueba posterior: la comprobabilidad se decide al modelar módulos, dependencias y contratos, no al escribir casos de prueba.

## 2. Fuentes autorizadas

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — KA Software Testing y KA Software Quality: diseño para la testabilidad como atributo de calidad y barrera de entrada a pruebas efectivas.
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — característica mantenibilidad (analizabilidad, modificabilidad, testabilidad); el modelo no da umbrales universales, solo referencia para especificar y evaluar.
- [[IEEE 1012 - Verificación y validación de software]] — verificación temprana (shift-left), análisis estático, revisiones e inspecciones como actividades que requieren artefactos verificables; niveles de integridad exigen mayor observabilidad y control en sistemas críticos.
- Parnas (1972), *On the Criteria To Be Used in Decomposing Systems into Modules* — ocultación de información e interfaces bien definidas como base para aislar unidades bajo prueba.
- Martin, *Clean Architecture* / *Clean Code* — principio de dependencias, inyección de dependencias y separación de capas para permitir pruebas unitarias sin frameworks pesados.
- Feathers, *Working Effectively with Legacy Code* — técnicas para romper dependencias y hacer comprobable código existente (seams, sensing, separation).

## 3. Nivel de confianza

**Alta.** El concepto está bien establecido en SWEBOK, IEEE 1012 y la literatura canónica de diseño (Parnas, Martin, Feathers). No hay controversia sobre la definición central; solo variación en la enumeración de subpropiedades (observabilidad, controlabilidad, isolabilidad).

## 4. Elementos clave que debe contener la nota final

- Enunciado del principio en una frase.
- Propiedades de la comprobabilidad: observabilidad (puedo ver el estado/salida), controlabilidad (puedo fijar entradas/estado), isolabilidad (puedo probar la unidad sin dependencias reales).
- Relación con mantenibilidad/testability de ISO-IEC 25010:2023 (subcaracterística testability).
- Técnicas de diseño que la favorecen: inyección de dependencias, interfaz sobre implementación, separación de lógica de negocio de infraestructura, funciones puras, parámetros explícitos sobre variables globales, evitar constructores estáticos ocultos y singletons de difícil sustitución.
- Relación con niveles de prueba: facilita pruebas unitarias y de integración; reduce necesidad de pruebas extremo a extremo para lógica verificable.
- Trade-off: mayor indirección puede afectar legibilidad y rendimiento marginal; no confundir con "código escrito solo para pruebas".
- Señales de falta de comprobabilidad: pruebas que requieren base de datos real para lógica pura, mocks profundos de más de 2-3 capas, pruebas frágiles ante cambios internos, setup prolongado.

## 5. Posibles wikilinks internos

**Este bloque (6):**
- [[calidad-007|Cobertura y límites de las métricas]] — métricas de cobertura dependen de diseño comprobable.
- [[calidad-008|Pruebas de rendimiento y seguridad]] — observabilidad y control necesarias también para pruebas de seguridad/rendimiento.
- [[calidad-009|Revisión de código]] — la revisión puede evaluar comprobabilidad del diseño.
- [[calidad-010|Integración continua y calidad automatizada]] — CI ejecuta pruebas que requieren comprobabilidad.
- [[Niveles y tipos de pruebas]] — clasificación de pruebas que se benefician.
- [[Dobles de prueba]] — mecanismo para isolar dependencias.
- [[Verificación y validación]] — verificación temprana habilitada por diseño comprobable.
- [[Calidad del software]] — atributo de calidad.

**Notas existentes en 02-conocimiento/:**
- [[legibilidad-y-mantenibilidad-del-codigo|Legibilidad y mantenibilidad del código]]
- [[refactorizacion|Refactorización]]
- [[manejodeerrores|Manejo de errores]]
- [[abstraccion-modularidad-separacion-responsabilidades|Abstracción, modularidad y separación de responsabilidades]]
- [[cohesion-acoplamiento|Cohesión y acoplamiento]]
- [[limites-modulos-dependencias|Límites, módulos y dependencias]]
- [[modelado-y-diseno-de-software|Modelado y diseño de software]]
- [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]

## 6. Ejemplos prácticos aplicables

**Antes (poco comprobable):**
```java
public class ServicioPedido {
    public double totalConImpuesto(List<Pedido> pedidos) {
        double total = 0;
        for (Pedido p : pedidos) {
            total += p.getPrecio() * p.getCantidad();
        }
        return total * (1 + ImpuestoDAO.obtenerTasa()); // dependencia oculta y estática
    }
}
```
La prueba no puede controlar la tasa de impuesto sin tocar la base de datos real.

**Después (comprobable):**
```java
public class ServicioPedido {
    private final ImpuestoRepository impuesto;
    public ServicioPedido(ImpuestoRepository impuesto) { this.impuesto = impuesto; }
    public double totalConImpuesto(List<Pedido> pedidos) {
        double subtotal = pedidos.stream().mapToDouble(p -> p.getPrecio()*p.getCantidad()).sum();
        return subtotal * (1 + impuesto.tasaVigente());
    }
}
```
La prueba inyecta un `ImpuestoRepository` falso que devuelve una tasa fija; la lógica se verifica sin base de datos.

**shortcut:** El principio no exige que todo sea comprobable con pruebas unitarias; las capas de infraestructura (UI, persistencia, red) se cubren con pruebas de integración y extremo a extremo. Mejorar la comprobabilidad de la lógica de negocio reduce la carga sobre esas pruebas más costosas.