---
tipo: practice
ambitos: [calidad, testing]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[ISTQB Foundation Level]]"
  - "[[Jest Documentation]]"
  - "[[Playwright Documentation]]"
  - "[[Ham Vocke - The Practical Test Pyramid]]"
---


# Pruebas unitarias, integración y extremo a extremo

## Objetivo

Verificar el comportamiento de unidades, las interacciones entre componentes y los recorridos completos de usuario. El objetivo es detectar defectos pronto, reducir el riesgo de regresiones y aportar evidencia para decisiones de entrega.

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
// Unidad bajo prueba
function calcularTotalConImpuesto(subtotal, tasaImpuesto) {
  if (subtotal < 0) throw new Error('Subtotal inválido');
  return subtotal * (1 + tasaImpuesto);
}

// Prueba unitaria
test('calcula el total con impuesto correctamente', () => {
  const resultado = calcularTotalConImpuesto(100, 0.21);
  expect(resultado).toBe(121);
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
// En el setup del test, repositorioPedidos usa una base de datos desechable y aislada.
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
  await expect(page.getByTestId('total')).toContainText('80');
  await page.getByRole('button', { name: 'Finalizar compra' }).click();
  await expect(page.getByTestId('confirmacion')).toBeVisible();
});
```

### Estrategia combinada (pirámide de pruebas)

| Capa | Cantidad orientativa | Velocidad relativa | Alcance de evidencia | Mantenimiento |
|------|---------------------|-------------------|---------------------|---------------|
| Unitarias | Muchas | Muy rápida | Comportamiento de una unidad aislada | Bajo por prueba, puede crecer con el volumen |
| Integración | Intermedias | Media | Contratos y colaboración con dependencias | Medio |
| E2E | Pocas y críticas | Lenta | Recorridos integrados desde la perspectiva del usuario | Alto |

Regla práctica orientativa, no proporción obligatoria: escribir pruebas de componente para la lógica interna, pruebas de integración para los límites relevantes y pruebas E2E para un conjunto reducido de flujos críticos. Ajustar la distribución a arquitectura, riesgos y coste de mantenimiento.

### Dobles de prueba en pruebas unitarias y de integración

Cuando una unidad depende de servicios externos (base de datos, API de pago, correo), se sustituyen por dobles de prueba:

- **Dummy**: objeto pasado pero nunca usado (solo para cumplir una firma).
- **Stub**: devuelve datos predefinidos sin lógica.
- **Spy**: registra llamadas recibidas para verificarlas después.
- **Mock**: stub con expectativas sobre llamadas (falla si no se llama como se espera).
- **Fake**: implementación simplificada y funcional (base de datos en memoria).

## Señales de que funciona

- Las pruebas unitarias ofrecen feedback suficientemente rápido para ejecutarse con frecuencia; el límite temporal concreto es un objetivo del equipo, no un umbral universal.
- Los fallos de una modificación pueden localizarse en las pruebas del componente afectado o en los contratos e integraciones que dependen de él.
- Las pruebas E2E cubren los flujos críticos y fallan cuando esos flujos están realmente rotos.
- El tiempo de ejecución del suite completo (unitarias + integración) permite ejecutarlo en cada pull request sin bloquear el flujo del equipo.
- Los defectos reproducibles encontrados en producción se convierten, cuando es viable, en pruebas de regresión para reducir la posibilidad de repetición.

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