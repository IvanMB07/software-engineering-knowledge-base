---
tipo: practice
ambitos: [calidad, seguridad]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[OWASP Input Validation Cheat Sheet]]"
  - "[[ISO-IEC 25010 - Calidad de sistemas y software]]"
---

# Validación de Entradas

## Qué es

La validación de entradas comprueba que los datos recibidos por un sistema cumplen los formatos, rangos, tipos y restricciones esperados antes de que la aplicación los procese. Es una medida de robustez y seguridad que reduce la entrada de datos inesperados y complementa controles específicos frente a ataques. No sustituye autorización, codificación de salida, parametrización de consultas, límites de recursos ni controles de ejecución.

## Objetivo

El objetivo principal es rechazar o gestionar datos malformados e inesperados en los límites del sistema y reducir el riesgo de que afecten a la lógica de negocio, bases de datos o servicios externos. La validación es un control complementario: las inyecciones, XSS, path traversal y agotamiento de recursos requieren además controles específicos como consultas parametrizadas, codificación contextual, canonicalización, cuotas y límites de tasa.

## Tipos de Validación

### Validación del Lado del Cliente (Client-Side)
- **Propósito**: Mejora de experiencia de usuario, retroalimentación rápida
- **Limitaciones**: Puede ser eludida, no debe ser la única medida de seguridad
- **Implementación**: JavaScript, validaciones HTML5, frameworks frontend

### Validación del Lado del Servidor (Server-Side)
- **Propósito**: Seguridad definitiva, protección de integridad del sistema
- **Requisito**: Siempre implementar, independientemente de validaciones cliente
- **Implementación**: Validación en cada entrada de API, entrada de forms, processed data

### Validación en Capas
1. **Entrada de red**: Formato, tipo, rango básico
2. **Entrada de negocio**: Reglas de negocio específicas, lógica de validación
3. **Entrada de persistencia**: Formato compatible con esquema de base de datos
4. **Entrada de salida**: Datos antes de enviar al cliente/usuario

## Técnicas de Validación

### Validación de Formato
- **Estructuras esperadas**: Email, URL, UUID, fechas, números
- **Expresiones regulares**: Patrones estandarizados para validación compleja
- **Ejemplo**: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$` para email

### Validación de Tipo
- Asegurar que el dato sea del tipo esperado (string, number, boolean, array, object)
- Type checking en tiempo de ejecución
- Conversión segura con manejo de errores

### Validación de Rangos
- **Numéricos**: Min/max values, tamaño permitido
- **Cadenas**: Longitud mínima y máxima
- **Fechas**: Rangos históricos, fechas futuras permitidas/denegadas

### Validación de Negación (Negative Validation)
- Especificar qué valores NO son aceptables
- Lista negra de patrones peligrosos, caracteres, secuencias
- **Ejemplo**: Bloquear scripts HTML, comandos shell, secuencias de inyección

### Validación de Afirmativa (Positive Validation)
- Solo permitir valores explícitamente permitidos
- Muy restrictivo, pero altamente seguro
- Usar cuando el conjunto de valores válidos es pequeño y conocido

## Relación entre Validación y Ataques Comunes

### Inyección de Comandos
- **SQL Injection**: Datos maliciosos en consultas SQL
- **Command Injection**: Ejecución de comandos del sistema operativo
- **LDAP Injection**: Inyección en directorios LDAP
- **XML Injection**: Manipulación de documentos XML

### Cross-Site Scripting (XSS)

La validación puede rechazar formatos inesperados, pero la defensa principal al insertar datos en HTML, atributos, JavaScript o URL es la codificación de salida contextual. Una política CSP puede aportar defensa adicional.
- Scripts maliciosos inyectados en salida al usuario
- Validación de contenido HTML, atributos, URLs
- **Encoding** apropiado en salida

### Path Traversal

Además de validar entradas, resolver y canonicalizar la ruta y comprobar que el resultado permanece dentro del directorio permitido. Las listas de bloqueo basadas solo en cadenas son frágiles.
- Acceso no autorizado a archivos fuera del directorio esperado
- Validación de rutas, uso de paths absolutos, denegación de "../"

### Buffer Overflow

La validación de rangos ayuda a limitar entradas, pero no reemplaza el uso de APIs con comprobación de límites, lenguajes memory-safe y controles de seguridad del compilador y del entorno.
- Datos excesivos que sobrescriben memoria
- Validación de tamaño máximo, límites de buffer

### Denial of Service (DoS)

La validación de tamaño y formato reduce algunas entradas costosas, pero debe combinarse con límites de tasa, cuotas, timeouts, límites de concurrencia y presupuestos de recursos.
- Datos masivos que colapsan el sistema
- Límites de tamaño, rate limiting, throttling

## Mejores Prácticas

### 1. Validar Siempre en el Servidor
- Nunca confiar en datos del cliente
- Cada endpoint de API debe validar sus entradas
- Middleware de validación centralizado para toda la aplicación

### 2. Usar Validación Entrante y Saliente
- Validar lo que entra al sistema
- Validar lo que sale del sistema (para prevenir XSS en respuestas)
- **Sanitizar vs. validar**: Preferir validar y rechazar en lugar de sanitizar

### 3. Aplicar Principio de Negación
- Definir qué es válido explícitamente
- Rechazar todo lo que no cumpla los criterios
- Menos propenso a omitir casos borde

### 4. Usar Bibliotecas Consolidadas
- No implementar validación desde cero
- Usar libraries bien establecidas para tu lenguaje
- **Ejemplos**: Validator.js (JavaScript), jsonschema, Apache Commons Validator

### 5. Error Messages Genéricos
- Mensajes de error genéricos en caso de fallo
- "Datos inválidos" en lugar de "El campo email es inválido"
- Evita filtrar información sobre implementación interna

### 6. Validar Datos Estructurados
- Usar JSON Schema, Protocol Buffers schemas, IDL definitions
- Validación automática de estructura y tipos
- Documentación automática de contratos

### 7. Tamaño Límites
- Longitud máxima de strings, tamaño de uploads
- Número de elementos en arrays/objetos
- Prevención de DoS por datos excesivos

### 8. Encoding y Escape
- **Encoding** HTML entities en salida
- URL encoding para parámetros en queries
- **Parameterized queries** para bases de datos (prevenir SQL injection)

## Patrones de Implementación

### Middleware de Validación (Express.js example)
```javascript
const { body, validationResult } = require('express-validator');

app.post('/api/users', [
  body('email').isEmail().withMessage('Email inválido'),
  body('age').isInt({ min: 18, max: 99 }).withMessage('Edad debe estar entre 18 y 99'),
], (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  // Proceed with valid data
});
```

### JSON Schema Validation
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "object",
  "properties": {
    "email": { "type": "string", "format": "email" },
    "age": { "type": "integer", "minimum": 18, "maximum": 99 }
  },
  "required": ["email", "age"]
}
```

### Middleware Genérico (Python)
```python
# Python example with Pydantic
from pydantic import BaseModel, EmailStr, validator

class UserCreate(BaseModel):
    email: EmailStr
    age: int
    
    @validator('age')
    def age_must_be_adult(cls, v):
        if v < 18:
            raise ValueError('Must be at least 18 years old')
        return v
```

## Integración con DevOps

### CI/CD Pipeline Checks
- Pre-commit hooks con validación de entrada estática
- Static code analysis que detecte falta de validación
- Lint rules que enforcen patrones de validación

### Testing de Validación
- **Unit tests** con datos inválidos intencionales
- **Integration tests** que verifiquen rechazo de entradas maliciosas
- **Fuzz testing** con inputs aleatorios o malformados

## Referencias

- OWASP Input Validation Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html
- OWASP XSS Prevention Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/XSS_Prevention_Cheat_Sheet.html
- OWASP SQL Injection Prevention Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html
- CWE-20: Improper Input Validation: https://cwe.mitre.org/data/definitions/20.html
- RFC 7159 - The JSON Text: https://tools.ietf.org/html/rfc7159
- Saltzer and Schroeder - The Protection of Information in Computer Systems (1975)

## Ejemplo de Aplicación

Sistema de API de reservas de restaurante:

**Endpoint**: `POST /api/reservations`

**Validación implementada**:
```javascript
// Validación de entrada completa
const reservationSchema = {
  type: 'object',
  properties: {
    customerName: { type: 'string', minLength: 1, maxLength: 100 },
    partySize: { type: 'integer', minimum: 1, maximum: 20 },
    date: { type: 'string', format: 'date' },
    time: { type: 'string', pattern: '^([01]?[0-9]|2[0-3]):[0-5][0-9]$' },
    specialRequests: { type: 'string', maxLength: 500 }
  },
  required: ['customerName', 'partySize', 'date', 'time'],
  additionalProperties: false
};
```

**Resultados esperados**:
- `partySize: 0` → Rechazado (mínimo 1)
- `partySize: 25` → Rechazado (máximo 20)
- `date: "not-a-date"` → Rechazado (formato inválido)
- `time: "25:99"` → Rechazado (patrón de hora inválido)
- Datos válidos → Procesados normalmente

**Output sanitization**: Las specialRequests se HTML-encode antes de almacenar o mostrar para prevenir XSS.