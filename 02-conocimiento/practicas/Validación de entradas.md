---
tipo: practice
ambitos: [calidad, seguridad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[OWASP Input Validation Cheat Sheet]]"
  - "[[RFC 8259 - The JSON Data Interchange Format]]"
---

# Validación de Entradas

## Qué es

La validación de entradas comprueba que los datos recibidos por un sistema cumplen los formatos, rangos, tipos y restricciones sintácticas y semánticas esperados antes de que la aplicación los procese. Es una medida de robustez y seguridad que reduce datos inesperados, pero no sustituye autorización, codificación contextual de salida, consultas parametrizadas, canonicalización, límites de recursos ni controles de ejecución.

## Objetivo

El objetivo principal es rechazar o gestionar datos malformados e inesperados en los límites del sistema y reducir el riesgo de que afecten a la lógica de negocio, bases de datos o servicios externos. La validación es un control complementario: las inyecciones, XSS, path traversal y agotamiento de recursos requieren además controles específicos como consultas parametrizadas, codificación contextual, canonicalización, cuotas y límites de tasa.

## Tipos de Validación

### Validación del Lado del Cliente (Client-Side)
- **Propósito**: Mejora de experiencia de usuario, retroalimentación rápida
- **Limitaciones**: Puede ser eludida, no debe ser la única medida de seguridad
- **Implementación**: JavaScript, validaciones HTML5, frameworks frontend

### Validación del lado del servidor (Server-Side)
- **Propósito**: aplicar las reglas de aceptación en el límite de confianza del servidor y proteger la integridad de la aplicación.
- **Requisito**: implementar validación del servidor aunque exista validación en el cliente, porque esta última puede eludirse.
- **Implementación**: validar entradas de API, formularios, mensajes, ficheros y datos recibidos de otros componentes cuando crucen un límite de confianza.

### Capas de validación de entradas
1. **Entrada de red**: límites de tamaño, formato, tipo y estructura del protocolo.
2. **Entrada de negocio**: reglas semánticas del dominio, permisos y consistencia entre campos.
3. **Entrada de persistencia**: restricciones compatibles con el esquema y las invariantes de almacenamiento.

La codificación y serialización de salida se aplican en el punto de generación de la respuesta y son controles distintos de la validación de entradas.

## Técnicas de Validación

### Validación de Formato
- **Estructuras esperadas**: Email, URL, UUID, fechas, números
- **Expresiones regulares**: Patrones estandarizados para validación compleja
- Para direcciones de correo, utilizar una biblioteca mantenida y una política compatible con los formatos admitidos; la comprobación sintáctica no demuestra que el buzón exista ni que el usuario lo controle.

### Validación de Tipo
- Asegurar que el dato sea del tipo esperado (string, number, boolean, array, object)
- Type checking en tiempo de ejecución
- Conversión segura con manejo de errores

### Validación de Rangos
- **Numéricos**: Min/max values, tamaño permitido
- **Cadenas**: Longitud mínima y máxima
- **Fechas**: Rangos históricos, fechas futuras permitidas/denegadas

### Validación por lista de bloqueo (Denylist)
- Identificar patrones concretos que deban rechazarse por una razón específica del campo o protocolo.
- No intentar enumerar todas las cadenas maliciosas: las listas de bloqueo son incompletas y pueden rechazar entradas legítimas.
- Usarla, si procede, como control complementario; no como defensa principal frente a inyección o XSS.


### URLs utilizadas por el servidor (SSRF)

Si la aplicación obtiene recursos desde una URL proporcionada por el usuario, validar solo la sintaxis no evita SSRF. Aplicar una allowlist de destinos cuando sea viable, restringir rangos de red internos y metadatos de nube, controlar redirecciones y DNS, y limitar el tráfico saliente del servicio.

### Validación positiva (Allowlist)
- Definir qué valores, formatos, rangos, longitudes y estructuras acepta cada campo.
- Rechazar valores que no cumplan las reglas definidas, preservando los caracteres legítimos que el dominio permita.
- Para campos con un conjunto finito de opciones, comprobar pertenencia exacta a la lista permitida; para texto libre, combinar formato, longitud, normalización cuando proceda y límites de recursos.

## Relación entre Validación y Ataques Comunes

### Inyección de Comandos
- **SQL Injection**: Datos maliciosos en consultas SQL
- **Command Injection**: Ejecución de comandos del sistema operativo
- **LDAP Injection**: Inyección en directorios LDAP
- **XML Injection / XXE**: manipulación de documentos XML y, cuando el parser permite entidades externas inseguras, lectura de recursos locales o solicitudes a destinos internos.

### Cross-Site Scripting (XSS)

La validación puede rechazar formatos inesperados, pero la defensa principal al insertar datos en HTML, atributos, JavaScript o URL es la codificación de salida contextual. Una política CSP puede aportar defensa adicional.
- Scripts maliciosos inyectados en salida al usuario
- Sanitización con una biblioteca mantenida cuando el producto admita HTML enriquecido.
- Codificación contextual en el punto de salida; no insertar datos no confiables directamente en HTML, atributos, JavaScript o CSS.

### Path Traversal

Además de validar entradas, resolver y canonicalizar la ruta y comprobar que el resultado permanece dentro del directorio permitido. Las listas de bloqueo basadas solo en cadenas son frágiles.
- Acceso no autorizado a archivos fuera del directorio esperado
- Resolver y canonicalizar la ruta, comprobar que permanece bajo el directorio autorizado y aplicar permisos mínimos; bloquear la cadena `../` por sí sola no es una defensa suficiente.

### Buffer Overflow

La validación de rangos ayuda a limitar entradas, pero no reemplaza el uso de APIs con comprobación de límites, lenguajes memory-safe y controles de seguridad del compilador y del entorno.
- Datos excesivos que sobrescriben memoria
- Validación de tamaño máximo, límites de buffer

### Denial of Service (DoS)

La validación de tamaño y formato reduce algunas entradas costosas, pero debe combinarse con límites de tasa, cuotas, timeouts, límites de concurrencia y presupuestos de recursos.
- Datos masivos que colapsan el sistema
- Límites de tamaño, rate limiting, throttling

## Mejores Prácticas

### 1. Validar en el servidor
- Validar los datos en cada límite de confianza, aunque el cliente también aplique comprobaciones para mejorar la experiencia.
- Cada endpoint de API debe aplicar reglas sintácticas y semánticas adecuadas al contrato.
- Centralizar reglas compartidas cuando ayude a evitar divergencias, sin ocultar validaciones específicas del dominio.

### 2. Separar validación de entrada y codificación de salida
- Validar los datos recibidos según las reglas del campo y del dominio.
- Codificar la salida según el contexto de destino (HTML, atributo, JavaScript, CSS, URL) al renderizar o serializar; la validación de entrada no sustituye esta codificación.
- Para contenido HTML enriquecido, utilizar una biblioteca de sanitización mantenida y configurada para el contexto, además de codificación de salida cuando corresponda.

### 3. Definir reglas positivas de aceptación
- Especificar qué formatos, rangos, longitudes y estructuras son válidos.
- Rechazar valores fuera de esas reglas y probar casos límite.
- No confundir una lista de bloqueo con una defensa completa frente a entradas maliciosas.

### 4. Usar Bibliotecas Consolidadas
- No implementar validación desde cero
- Usar libraries bien establecidas para tu lenguaje
- **Ejemplos**: Validator.js (JavaScript), jsonschema, Apache Commons Validator

### 5. Mensajes de error seguros y útiles
- Informar al usuario del campo o regla que debe corregir cuando sea apropiado.
- No revelar detalles internos, trazas, consultas, rutas del sistema ni secretos.
- En autenticación y recuperación de cuentas, evitar mensajes que permitan enumerar usuarios cuando ese riesgo sea relevante.

### 6. Validar Datos Estructurados
- Usar JSON Schema, Protocol Buffers schemas e IDL definitions.
- Configurar el validador para comprobar las restricciones semánticas que la aplicación necesita; en JSON Schema Draft 7, la implementación de `format` puede ser anotativa o una aserción según el validador.
- Validación automática de estructura y tipos y documentación de contratos.

### 7. Tamaño Límites
- Longitud máxima de strings, tamaño de uploads
- Número de elementos en arrays/objetos
- Prevención de DoS por datos excesivos

### 8. Codificación contextual y consultas seguras
- Aplicar codificación específica del contexto al insertar datos no confiables en HTML, atributos, JavaScript, CSS o URL.
- Codificar componentes de URL según el componente y el protocolo; la codificación URL no sustituye validación ni autorización.
- Utilizar consultas parametrizadas para valores SQL y listas permitidas para elementos estructurales que no admitan parámetros.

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
from pydantic import BaseModel, ConfigDict, EmailStr, field_validator

# EmailStr requiere el paquete email-validator.
class UserCreate(BaseModel):
    model_config = ConfigDict(extra='forbid')
    email: EmailStr
    age: int

    @field_validator('age')
    @classmethod
    def age_must_be_adult(cls, value: int) -> int:
        if value < 18:
            raise ValueError('Must be at least 18 years old')
        return value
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
- RFC 8259 - The JavaScript Object Notation (JSON) Data Interchange Format: https://www.rfc-editor.org/rfc/rfc8259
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

**Output encoding**: codificar `specialRequests` según el contexto cuando se renderiza (por ejemplo, HTML text node). No codificar HTML antes de almacenar; si se admite HTML enriquecido, sanitizarlo con una biblioteca mantenida y una política allowlist.