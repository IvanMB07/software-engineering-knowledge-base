---
tipo: pattern
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Meszaros 2007 - xUnit Test Patterns]]"
  - "[[Fowler 2007 - Mocks Aren't Stubs]]"
  - "[[ISTQB Foundation Level]]"
---

# Dobles de prueba

Problema

Una unidad de código bajo prueba suele depender de componentes externos (base de datos, servicio web, cola de mensajes, sistema de archivos) que durante una prueba no están disponibles, son lentos, tienen efectos secundarios o son no deterministas. Usar los componentes reales hace que las pruebas sean frágiles, lentas, difíciles de configurar e imposibles de ejecutar de forma aislada o en paralelo.

Contexto

Se está escribiendo una prueba unitaria para una unidad de software (función, método, clase) que colabora con dependencias. El objetivo es verificar el comportamiento de la unidad bajo control, sin que el resultado dependa del estado ni de la disponibilidad de sus dependencias. Las dependencias pueden ser:

- No deterministas (fecha/hora, UUID, números aleatorios).
- Lentas o costosas (llamadas de red, consultas a base de datos).
- Con efectos secundarios (enviar correos, procesar pagos, escribir archivos).
- Aún no implementadas (servicios de otros equipos no listos).
- Difíciles de poner en estados específicos (error de red, base de datos llena, tasa de éxito del 50 %).

Un doble de prueba es un objeto que sustituye a una dependencia real durante una prueba, ofreciendo la misma interfaz pero con comportamiento controlado, con el fin de aislar la unidad bajo prueba, controlar el entorno de prueba y hacer observables las interacciones con la dependencia.

Solución

Sustituir cada dependencia real por un doble de prueba que implemente la misma interfaz y proporcione el comportamiento necesario para el caso de prueba. La unidad bajo prueba no debe saber si interactúa con un doble o con el componente real. La elección del tipo de doble depende de qué se quiera verificar y qué se quiera evitar.

Tipos de doble de prueba (taxonomía de Gerard Meszaros):

| Tipo | Propósito | Comportamiento típico |
|------|-----------|-----------------------|
| **Dummy** | Se pasa pero nunca se usa | Objeto sin comportamiento, utilizado para satisfacer una firma; usar `null` solo si el contrato y el lenguaje lo permiten. |
| **Stub** | Proporciona respuestas controladas | Devuelve datos preparados; la prueba no verifica cómo se llamó. |
| **Spy** | Registra llamadas para verificar | Como un stub, pero además guarda qué métodos se invocaron y con qué argumentos (verificación posterior). |
| **Mock** | Verifica interacciones | Se configuran expectativas de llamadas; falla si no ocurren como se espera. |
| **Fake** | Implementación ligera funcional | Funciona de verdad pero de forma simplificada (p. ej., repositorio en memoria). No es el producto final. |

Nota terminológica: «mock» se usa coloquialmente para cualquier doble, pero estrictamente es solo uno de los cinco tipos (el de verificación de interacciones).

Cuándo usar cada tipo: stub para consultas; spy y mock para verificar comandos y efectos secundarios; fake para dependencias de datos en pruebas rápidas; dummy cuando solo se necesita cumplir una firma.

Estructura

```
[Unidad bajo prueba] --usa--> [Interfaz de dependencia] --implementa--> [Doble de prueba]
                                                                                |
                                                                                +--> [Implementación real] (en producción)
```

Elementos clave:

- **Interfaz de dependencia**: contrato que cumplen tanto la implementación real como el doble. Permite inyectar el doble sin modificar la unidad.
- **Inyección de dependencia**: mecanismo para pasar el doble a la unidad bajo prueba (constructor, parámetro de método, setter, contenedor de IoC).
- **Configuración del doble**: definir qué valores devuelve, qué excepciones lanza o qué llamadas registra.
- **Verificación (opcional)**: para spies y mocks, comprobar que se realizaron las llamadas esperadas.

Consecuencias

Positivas:

- Aislamiento: la prueba verifica solo la unidad bajo prueba, no sus dependencias.
- Velocidad: los dobles son rápidos (no hay red, base de datos ni I/O).
- Determinismo: se controlan respuestas, errores y estados límite de forma reproducible.
- Paralelización: las pruebas que usan dobles pueden ejecutarse en paralelo sin conflictos de estado.
- Pruebas de escenarios difíciles: errores de red, timeouts y respuestas malformadas son fáciles de simular.

Negativas / riesgos:

- Acoplamiento a la implementación: los mocks estrictos pueden hacer que las pruebas fallen por cambios internos que no afectan el comportamiento observable.
- Sobre-mockeo: la prueba pasa con el doble pero falla con la dependencia real en integración.
- Doble que diverge del contrato real: si el doble no refleja con precisión el componente real, la prueba puede pasar en pruebas y fallar en producción.
- Sobreingeniería: crear dobles para dependencias simples o ya rápidas añade complejidad innecesaria.
- Mantenimiento: si la interfaz de la dependencia cambia, todos los dobles que la implementan deben actualizarse.

Mitigaciones: preferir stubs y fakes sobre mocks estrictos cuando sea posible; verificar el comportamiento observable en lugar de llamadas internas; complementar las pruebas con dobles con pruebas de integración reales que validen el contrato contra la dependencia verdadera (pruebas de contrato).

Ejemplo de implementación

### Contexto: servicio de pedidos que depende de un servicio de pago externo

**Implementación real (producción, pseudocódigo de un adaptador):**

```typescript
interface ResultadoPago {
  exitoso: boolean;
  idTransaccion?: string;
}

interface IPagoService {
  procesarPago(monto: number, moneda: string): Promise<ResultadoPago>;
}

class PagoServiceExterno implements IPagoService {
  async procesarPago(monto: number, moneda: string): Promise<ResultadoPago> {
    // Pseudocódigo: invoca el SDK o API vigente del proveedor de pagos.
    // La integración real debe seguir el flujo recomendado por ese proveedor.
    const respuesta = await proveedorPagos.procesarPago({ monto, moneda });
    return { exitoso: respuesta.estado === 'aprobado', idTransaccion: respuesta.id };
  }
}

class ServicioPedidos {
  constructor(private pagoService: IPagoService) {}

  async realizarPedido(monto: number, moneda: string): Promise<string> {
    const resultado = await this.pagoService.procesarPago(monto, moneda);
    if (!resultado.exitoso) throw new Error('Pago rechazado');
    return `Pedido confirmado: ${resultado.idTransaccion}`;
  }
}
```

### Dobles de prueba para probar ServicioPedidos sin Stripe

**Stub (pago exitoso):**

```typescript
class PagoServiceStubExitoso implements IPagoService {
  async procesarPago(monto: number, moneda: string): Promise<ResultadoPago> {
    return { exitoso: true, idTransaccion: 'tx-test-123' };
  }
}

// Prueba
test('confirma el pedido cuando el pago es exitoso', async () => {
  const servicio = new ServicioPedidos(new PagoServiceStubExitoso());
  const resultado = await servicio.realizarPedido(100, 'USD');
  expect(resultado).toContain('Pedido confirmado');
});
```

**Stub (pago rechazado):**

```typescript
class PagoServiceStubRechazado implements IPagoService {
  async procesarPago(monto: number, moneda: string): Promise<ResultadoPago> {
    return { exitoso: false, idTransaccion: undefined };
  }
}

// Prueba
test('lanza error cuando el pago es rechazado', async () => {
  const servicio = new ServicioPedidos(new PagoServiceStubRechazado());
  await expect(servicio.realizarPedido(100, 'USD')).rejects.toThrow('Pago rechazado');
});
```

**Spy (verifica que se llamó al servicio de pago con los argumentos correctos):**

```typescript
class PagoServiceSpy implements IPagoService {
  llamadas: Array<{ monto: number; moneda: string }> = [];
  resultadoParaDevolver: ResultadoPago = { exitoso: true, idTransaccion: 'tx-spy' };

  async procesarPago(monto: number, moneda: string): Promise<ResultadoPago> {
    this.llamadas.push({ monto, moneda });
    return this.resultadoParaDevolver;
  }
}

// Prueba
test('pasa el monto y la moneda al servicio de pago', async () => {
  const spy = new PagoServiceSpy();
  const servicio = new ServicioPedidos(spy);
  await servicio.realizarPedido(250, 'EUR');
  expect(spy.llamadas).toHaveLength(1);
  expect(spy.llamadas[0]).toEqual({ monto: 250, moneda: 'EUR' });
});
```

**Mock (define expectativas y falla si no se cumplen):**

```typescript
// Con una librería de mocks (estilo Jest)
const mockPagoService: jest.Mocked<IPagoService> = {
  procesarPago: jest.fn().mockResolvedValue({
    exitoso: true,
    idTransaccion: 'tx-mock',
  }),
};

test('delega el pago al servicio externo', async () => {
  const servicio = new ServicioPedidos(mockPagoService);
  await servicio.realizarPedido(50, 'USD');
  expect(mockPagoService.procesarPago).toHaveBeenCalledWith(50, 'USD');
  expect(mockPagoService.procesarPago).toHaveBeenCalledTimes(1);
});
```

**Fake (implementación en memoria, útil para pruebas de colaboración con el servicio simulado; no sustituye una prueba contra el proveedor real):**

```typescript
class PagoServiceFake implements IPagoService {
  private pagos: ResultadoPago[] = [];

  async procesarPago(monto: number, moneda: string): Promise<ResultadoPago> {
    const id = `tx-fake-${this.pagos.length + 1}`;
    const exitoso = monto > 0;
    const resultado: ResultadoPago = { exitoso, idTransaccion: id };
    this.pagos.push(resultado);
    return resultado;
  }

  obtenerPagos(): ResultadoPago[] {
    return [...this.pagos];
  }
}
```

## Enlaces

- [[Pruebas unitarias, integración y extremo a extremo]]
- [[Niveles y tipos de pruebas]]
- [[Diseño para la comprobabilidad]]
- [[Verificación y validación]]
- [[Arquitecturas en capas, hexagonal y limpia]]
- [[Manejo de errores]]
