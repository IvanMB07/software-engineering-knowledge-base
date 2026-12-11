# Investigación: calidad-005 — Dobles de prueba

| Campo | Valor |
|-------|-------|
| ID | calidad-005 |
| Título | Dobles de prueba |
| Tipo | pattern |
| Ámbitos | [calidad, testing] |
| Carpeta investigación | tasks/calidad-005/research.md |
| RUN-ID | run-20261211-block6-001 |
| Fecha | 2026-12-11 |
| Estado del artefacto | research (borrador de investigación, no nota final de SEKB) |

## 1. Definición clara y precisa

Un **doble de prueba (test double)** es un objeto que sustituye a un componente real (dependencia externa: base de datos, servicio web, cola, sistema de archivos) durante la ejecución de una prueba, con el fin de aislar la unidad bajo prueba, controlar el entorno de prueba y hacer observables las interacciones con la dependencia.

El patrón está canonizado por Gerard Meszaros (*xUnit Test Patterns*), que define cinco tipos según su propósito:

| Tipo | Propósito | Comportamiento típico |
|------|-----------|-----------------------|
| **Dummy** | Se pasa pero nunca se usa | Objeto sin comportamiento (p. ej., `null` o objeto relleno en firma de método). |
| **Stub** | Proporciona respuestas controladas | Devuelve datos preparados; la prueba no verifica cómo se llamó. |
| **Spy** | Registra llamadas para verificar | Como stub, pero además guarda qué métodos se invocaron y con qué argumentos (verificación posterior). |
| **Mock** | Verifica interacciones | Se configuran expectativas de llamadas; falla si no ocurren como se espera (estilo «mockista»). |
| **Fake** | Implementación ligera funcional | Funciona de verdad pero de forma simplificada (p. ej., repositorio en memoria). No es el producto final. |

Nota terminológica: «mock» se usa coloquialmente para cualquier doble, pero estrictamente es solo uno de los cinco tipos (el de verificación de interacciones).

## 2. Fuentes autorizadas

| Fuente | Tipo | Aporte |
|--------|------|--------|
| Gerard Meszaros | *xUnit Test Patterns: Refactoring Test Code* (2007) | Clasificación canónica en 5 tipos: Dummy, Stub, Spy, Mock, Fake; definición de test double y sus peligros. Libro canónico de pruebas. |
| Martin Fowler | «Mocks Aren't Stubs» (martinfowler.com) | Diferencia entre estilos clásico (estado) y mockista (interacción); cuándo usar cada doble. Artículo de referencia ampliamente citado. |
| SWEBOK Guide v4.0 | IEEE Computer Society | KA «Software Testing»: uso de dobles/estubos para aislar unidades en pruebas de componente. Nota source en 03-fuentes/. |
| ISTQB CTFL | Certificación ISTQB | Test doubles y su uso en pruebas de componente y integración; stubs y drivers en pruebas incremental. |

## 3. Nivel de confianza: ALTA

Patrón documentado canónicamente (Meszaros, Fowler) y enseñado en ISTQB/SWEBOK. Riesgo principal: confusión terminológica («mock» genérico vs estricto), que se aclara en la nota final.

## 4. Elementos clave que debe contener la nota final

- Problema que resuelve: dependencias no deterministas, lentas, costosas, con efectos secundarios o no disponibles en entorno de desarrollo.
- Solución: sustituir la dependencia real por un doble que imite su contrato.
- Tabla de los 5 tipos (Dummy, Stub, Spy, Mock, Fake) con propósito y ejemplo breve.
- Cuándo usar cada tipo: stub para consultas, spy/mock para verificar comandos y efectos secundarios, fake para dependencias de datos en pruebas rápidas.
- Riesgos y límites: acoplamiento a detalles de implementación (pruebas frágiles si el doble imita internos), sobre-mockeo (prueba pasa pero falla la integración real), doble que diverge del contrato real.
- Salvaguarda: complementar pruebas con dobles con pruebas de integración reales que validen el contrato contra la dependencia verdadera (pruebas de contrato).
- Relación con arquitectura: arquitecturas con puertos y adaptadores (hexagonal/limpia) facilitan el uso de dobles al isolar el núcleo de la infraestructura.
- Diferencia doble vs prueba real: el doble valida la unidad aislada; nunca sustituye a una prueba de integración con la dependencia real.

## 5. Posibles wikilinks internos

Mismo bloque (BLOQUE 6): [[Pruebas unitarias, integración y extremo a extremo]], [[Niveles y tipos de pruebas]], [[Diseño para la comprobabilidad]], [[Verificación y validación]].

Notas existentes en 02-conocimiento/: [[Arquitecturas en capas, hexagonal y limpia]] (núcleo probado con dobles de prueba; adaptadores sustituibles), [[Manejo de errores]] (probar rutas de error con dobles que simulan fallos de dependencia).

## 6. Ejemplos prácticos aplicables

- **Stub de servicio de pago:** siempre devuelve «aprobado» para probar la lógica de creación de pedidos sin llamar al proveedor real.
- **Spy de servicio de correo:** registra que `enviarEmail(destinatario, asunto)` fue llamado exactamente una vez con los datos esperados.
- **Fake de repositorio:** implementación en memoria de `RepositorioPedidos` para pruebas unitarias del servicio de negocio sin base de datos real.
- **Mock de cliente HTTP:** verifica que el cliente reintenta 3 veces ante error 503 y falla si no se intenta el reintento.
- **Dummy:** pasar un objeto `Usuario` relleno a un método que no lo usa, solo para cumplir la firma.
- **Prueba de contrato junto al doble:** además del stub de pago, una prueba de integración real contra el entorno sandbox del proveedor valida que el contrato sigue siendo correcto.