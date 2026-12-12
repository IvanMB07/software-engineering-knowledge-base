---
tipo: practice
ambitos: [calidad, testing]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISTQB Foundation Level]]"
  - "[[Jest Documentation]]"
  - "[[Playwright Documentation]]"
---


# Pruebas unitarias, integración y extremo a extremo

## Objetivo

Verificar que el software funciona correctamente en tres escalas de granularidad: unidad individual (función o clase), colaboración entre componentes y flujo completo de usuario. El objetivo es detectar defectos pronto, reducir el riesgo de regresiones y aportar evidencia para desplegar con confianza.

## Cuándo aplicarla

- **Pruebas unitarias**: cuando se escribe o modifica lógica de negocio, cálculos o transformaciones con riesgo de defecto. Conviene ejecutarlas con frecuencia y automatizarlas en el flujo de integración.
- **Pruebas de integración**: cuando dos o más componentes, módulos o servicios deben colaborar (base de datos, API externa, colas de mensajes, microservicios). Aplicar antes de probar el sistema completo.
- **Pruebas de extremo a extremo (E2E)**: para validar flujos críticos de usuario que cruzan múltiples subsistemas (registro, compra, pago, envío). Reservar a los caminos más importantes por su coste y lentitud.

## Cómo aplicarla

### Pruebas unitarias

Una prueba unitaria verifica una unidad de código aislada de sus dependencias.

**Características:**
- Suelen ejecutarse en milisegundos o en tiempos muy breves, según la unidad y el entorno.
- Evita dependencias externas no controladas; cuando necesita interactuar con infraestructura, utiliza dobles o recursos aislados y reproducibles.
- Usa dobles de prueba (stubs, mocks, fakes) para reemplazar dependencias externas.
- Cada prueba debe expresar un comportamiento o escenario identificable y contener aserciones relevantes; pueden agruparse varias comprobaciones cuando forman parte de un mismo contrato.
- Independiente: el orden de ejecución no afecta el resultado.

**Ejemplo (JavaScript/TypeScript):**

```javascript
// Ejemplo simplificado con Number; para importes monetarios reales, usar unidades menores enteras o una biblioteca decimal.
function calcularTotalConImpuesto(subtotal, tasaImpuesto) {
  if (subtotal < 0) throw new Error('Subtotal inválido');
  return subtotal * (1 + tasaImpuesto);
}

// Prueba unitaria
test('calcula el total con impuesto correctamente', () => {
  const resultado = calcularTotalConImpuesto(100, 0.21);
  expect(resultado).toBeCloseTo(121, 2);
});

test('lanza error si el subtotal es negativo', () => {
  expect(() => calcularTotalConImpuesto(-10, 0.21)).toThrow('Subtotal inválido');
});
```

### Pruebas de integración

Una prueba de integración verifica que dos o más componentes colaboran correctamente a través de sus interfaces.

**Características:**
- Ejecuta contra componentes reales o simulaciones realistas (base de datos de prueba, contenedores, test doubles de red).
- Más lenta que una prueba unitaria, más rápida que E2E.
- Verifica contratos, esquemas de datos, serialización y errores de comunicación.
- Puede compartir estado entre pruebas (base de datos transaccional que se resetea entre casos).

**Ejemplo (JavaScript/TypeScript con base de datos real en contenedor):**

```javascript
// Se presupone que los fixtures crean cliente 1 y producto 42 antes del test,
// y que la base de datos de prueba se limpia entre casos.
test('guarda un pedido y lo recupera de la base de datos', async () => {
  const pedido = { clienteId: 1, items: [{ productoId: 42, cantidad: 2 }] };
  const pedidoId = await repositorioPedidos.guardar(pedido);
  const recuperado = await repositorioPedidos.obtenerPorId(pedidoId);
  expect(recuperado.clienteId).toBe(1);
  expect(recuperado.items).toHaveLength(1);
  expect(recuperado.items[0].cantidad).toBe(2);
});
```

### Pruebas de extremo a extremo (E2E)

Una prueba E2E ejecuta un flujo completo de usuario contra el sistema integrado (por ejemplo, frontend, backend y persistencia) en un entorno representativo. Las dependencias externas pueden sustituirse por servicios de prueba controlados cuando el objetivo no requiera probarlas realmente.

**Características:**
- Valida el camino crítico desde la perspectiva del usuario.
- Más lenta y frágil; depende de todo el entorno estar disponible.
- Se ejecuta en entornos de preproducción o staging, y ocasionalmente en producción (smoke tests post-despliegue).
- Número limitado: solo los flujos que generan valor o riesgo crítico.

**Ejemplo (Playwright Test):**

```typescript
import { test, expect } from '@playwright/test';

test('usuario completa una compra con cupón de descuento', async ({ page }) => {
  // La configuración de Playwright define baseURL para esta ruta relativa.
  await page.goto('/productos');
  await page.getByTestId('producto-42').click();
  await page.getByRole('button', { name: 'Agregar al carrito' }).click();
  await page.getByRole('link', { name: 'Ver carrito' }).click();
  await page.getByLabel('Cupón').fill('DESCUENTO20');
  await page.getByRole('button', { name: 'Aplicar cupón' }).click();
  // Fixture: subtotal de 100,00 €, descuento del 20 % y locale es-ES.
  await expect(page.getByTestId('total')).toHaveText('80,00 €');
  await page.getByRole('button', { name: 'Finalizar compra' }).click();
  await expect(page.getByTestId('confirmacion')).toBeVisible();
});
```

### Estrategia combinada (pirámide de pruebas)

| Capa | Cantidad orientativa | Velocidad relativa | Evidencia principal | Mantenimiento |
|------|----------------------|--------------------|--------------------|---------------|
| Unitarias | Muchas | Muy rápida | Comportamiento de unidades aisladas | Bajo |
| Integración | Intermedia | Intermedia | Contratos e interacción entre componentes seleccionados | Medio |
| E2E | Pocas | Lenta | Flujos completos en el entorno probado | Alto |

Regla práctica: escribir muchas pruebas unitarias para lógica interna, suficientes pruebas de integración para verificar contratos entre componentes, y pocas pruebas E2E solo para flujos críticos de negocio.

### Dobles de prueba en pruebas unitarias y de integración

Cuando una unidad depende de servicios externos (base de datos, API de pago, correo), se sustituyen por dobles de prueba:

- **Dummy**: objeto pasado pero nunca usado (solo para cumplir una firma).
- **Stub**: devuelve datos predefinidos sin lógica.
- **Spy**: registra llamadas recibidas para verificarlas después.
- **Mock**: stub con expectativas sobre llamadas (falla si no se llama como se espera).
- **Fake**: implementación simplificada y funcional (base de datos en memoria).

## Señales de que funciona

- Las pruebas unitarias se ejecutan en menos de unos segundos por cambio de código.
- Los fallos de una modificación pueden localizarse en las pruebas del componente afectado o en los contratos e integraciones que dependen de él.
- Las pruebas E2E cubren los flujos críticos y fallan cuando esos flujos están realmente rotos.
- El tiempo de ejecución del suite completo (unitarias + integración) permite ejecutarlo en cada pull request sin bloquear el flujo del equipo.
- Un defecto encontrado en producción tiene una prueba correspondiente añadida al suite (regresión cubierta).

## Enlaces

- [[MOC - Calidad y Testing]]
- [[Niveles y tipos de pruebas]]
- [[Dobles de prueba]]
- [[Diseño para la comprobabilidad]]
- [[Verificación y validación]]
- [[Calidad del software]]
- [[Integración continua y calidad automatizada]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]