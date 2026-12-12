---
tipo: concept
ambitos: [fundamentos, datos, seguridad]
estado: draft
fuentes:
  - "[[GDPR - Reglamento General de Protección de Datos]]"
  - "[[ISO-IEC 27701]]"
  - "[[NIST Privacy Framework]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---

# Privacidad y Minimización de Datos

## Qué es

La privacidad en ingeniería del software se refiere a la capacidad de un sistema para controlar la colección, uso, compartición y eliminación de información personal identificable (PII) y otros datos sensibles. La minimización de datos es un principio fundamental que establece que solo se deben coleccionar y procesar los datos estrictamente necesarios para el propósito explícito para el cual fueron obtenidos.

## Principio de Minimización de Datos

### Declaración Oficial (GDPR)

Según el Reglamento General de Protección de Datos (GDPR) de la UE:
> "The controller shall obtain and process personal data which are adequate, relevant and limited to what is necessary in relation to the purposes for which they are processed" (Artículo 5.1.c).

### Cinco Estrategias de Minimización

1. **Recolección Limitada**: Solicitar solo los datos necesarios para el propósito funcional
   - Campos obligatorios vs. opcionales claramente diferenciados
   - No recolectar "por si acaso" o datos futuribles
   - Formularios progresivos que revelan campos según sea necesario

2. **Limitación del Propósito**: Usar datos solo para los fines declarados
   - Documentar el propósito de cada dato collectado
   - Implementar controles para prevenir uso secundario no autorizado
   - Revisiones periódicas para evaluar y documentar el cumplimiento del propósito

3. **Limitación del Tiempo**: Retener datos solo el tiempo necesario
   - Políticas de retención definidas y documentadas
   - Eliminación automática después del período establecido
   - Excepción legal cuando la retención esté requerida por ley

4. **Limitación de Acceso**: Solo personal autorizado puede acceder a datos personales
   - Control de acceso basado en rol (RBAC) para datos sensibles
   - Principio de mínimo privilegio para acceso a datos
   - Auditoría de accesos y operaciones sobre datos personales

5. **Limitación de Exposición**: Datos minimizados en todos los entornos
   - Datos de prueba/anonimizados en entornos no producción
   - Encriptación de datos en tránsito y en reposo
   - Pseudonimización cuando sea posible

## Técnicas de Privacidad

### Anonimización
- **Eliminación de identificadores**: Remover nombres, IDs, emails, números de teléfono
- **Generalización**: Aumentar el rango de valores (ej. edad en rangos en lugar de exactos)
- **Suppresión**: Remover completamente ciertos campos
- **Limitación**: No combinar bases de datos para re-identificación

### Pseudonimización
- Reemplazar identificadores directos con seudónimos
- Mantener una tabla de mapeo separada y protegida
- Permite re-identificación con información adicional
- GDPR reconoce esto como medida de seguridad técnica

### Encriptación
- **En tránsito**: utilizar versiones y configuraciones TLS mantenidas por el proveedor y la política criptográfica; TLS 1.2 o superior suele ser el mínimo operativo, con preferencia por TLS 1.3 cuando sea compatible.
- **En reposo**: seleccionar algoritmos y tamaños de clave aprobados para el contexto, y proteger también copias de seguridad y exportaciones.
- **Gestión de claves**: separar claves de los datos, limitar su acceso, registrar su uso y establecer procedimientos de rotación y recuperación.
- **Algoritmos post-cuánticos**: Preparación para cripto del futuro

### Differential Privacy
- Añadir ruido calibrado a resultados estadísticos para limitar la influencia de registros individuales.
- Definir y controlar el presupuesto de privacidad (por ejemplo, epsilon y delta); la privacidad diferencial depende de la composición de consultas y del mecanismo.
- Usado en telemetría, analytics, y reportes agregados

### K-Anonymity y L-Diversity
- En k-anonymity, cada clase de equivalencia de cuasi-identificadores contiene al menos k registros.
- K-anonymity reduce determinados riesgos de vinculación, pero no elimina por sí sola la reidentificación ni la divulgación de atributos sensibles; deben evaluarse ataques y contexto.
- Útil para datasets de investigación y estadística

## Arquitectura Privada

### Diseño desde el Inicio (Privacy by Design)

1. **Identificación de datos personales**: Mapeo de todos los datos PII que fluyen por el sistema
2. **Mapa de flujos**: Documentar cómo se mueven los datos entre componentes
3. **Puntos de consentimiento**: Designar dónde y cómo se obtiene el consentimiento del usuario
4. **Puntos de eliminación**: Designar dónde se pueden eliminar/anonimizar datos
5. **Capas de protección**: Múltiples controles a lo largo del flujo de datos

### Mapa de Flujo de Datos (Data Flow Diagram)

```
Usuario → [Frontend] → [API Gateway] → [Auth Service] → [User Service] → [Database]
     ↓                      ↓                      ↓                      ↓
  Consent              Pseudonymization     Access Controls      Encryption
```

### Zonas de Datos

- **Zona Pública**: Datos que pueden ser visibles públicamente
- **Zona Confidencial**: Datos que requieren autenticación para acceder
- **Zona Restringida**: Datos sensibles (salud, finanzas, biométricos)
- **Zona Privada**: Datos bajo control estricto del usuario

## Cumplimiento Regulatorio

### Marcos Principales

1. **GDPR (UE)**: Reglamento General de Protección de Datos
   - Derechos del usuario: acceso, rectificación, supresión, portabilidad
   - Notificación de brechas: 72 horas para reportar brechas de datos personales
   - Responsable del tratamiento vs. Encargado del tratamiento
   - Designación de DPO (Data Protection Officer) en ciertos casos

2. **CCPA/CPRA (California)**: California Consumer Privacy Act
   - Derechos de consumidores californianos
   - Obligaciones de businesses que recolectan datos de residentes de CA
   - Opt-out de venta de información personal

3. **HIPAA (EE.UU.)**: Health Insurance Portability and Accountability Act
   - Datos de salud protegidos (PHI)
   - Requerimientos para entidades cubiertas y associates
   - Breach notification rules

4. **LGPD (Brasil)**: Lei General de Protección de Datos
   - Modelo similar a GDPR para Brasil
   - Derechos similares y bases legales para procesamiento

5. **PIPEDA (Canadá)**: Personal Information Protection and Electronic Documents Act
   - Principios de protección de información en sector privado

### Principios Cruzados

- **Transparencia**: Los usuarios saben qué datos se recolectan y por qué
- **Responsabilidad**: Las organizaciones demuestran cumplimiento
- **Seguridad**: Medidas técnicas y organizativas para proteger datos
- **Derechos del usuario**: Mecanismos para ejercer derechos de privacidad

## Implementación Práctica

### En Aplicaciones Web

```html
<!-- Ejemplo de formulario con minimización -->
<form data-purpose="account-creation">
  <label>Nombre: <input type="text" name="firstName" required></label>
  <label>Email: <input type="email" name="email" required></label>
  <!-- No solicitar: dirección, teléfono, fecha nacimiento, unless necessary -->
</form>
```

```javascript
// Ejemplo de cliente-side pseudonimización
function pseudonymize(id) {
  // Hash determinista pero sin asociación directa con identidad
  const hash = simpleHash(id);
  return `user_${hash.substring(0, 8)}`;
}

// Usar en lugar de IDs reales en URLs, logs, etc.
```

### En Base de Datos

```sql
-- Tabla con minimización
CREATE TABLE users (
  id UUID PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  -- Datos sensibles en tabla separada o encriptados
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabla separada de datos opcionales (solo si necesario)
CREATE TABLE user_profiles (
  user_id UUID REFERENCES users(id),
  full_name VARCHAR(255),
  phone VARCHAR(20),
  address TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (user_id)
);
```

### En APIs

```python
# FastAPI example con validación y minimización
@app.post("/api/users")
def create_user(user: UserCreate):
    # Solo los campos necesarios son aceptados
    # Campos extras son rechazados (extra fields forbidden)
    return db.create_user({
        "email": user.email,
        "password_hash": hash_password(user.password)
    })
```

## Referencias

- GDPR Official Text: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32016R0679
- NIST Privacy Framework: https://www.nist.gov/privacy-framework
- ISO/IEC 27701: https://www.iso.org/standard/68170.html - Extensión de ISO 27001 para PII
- OECD Guidelines on Privacy and Data Protection: https://www.oecd.org/internet/privacy/
- CNIL (French Data Protection Authority) Guidelines: https://www.cnil.fr/
- SWEBOK Section 13: Software Security - Privacy: https://sebokwiki.org/wiki/Software_Security

## Ejemplo de Aplicación

Para una aplicación de redes sociales:

### Recolección mínima
- **Solicitado**: Nombre de usuario, correo electrónico, contraseña
- **No solicitado**: Estado civil, ocupación, intereses políticos, ubicación GPS a menos que sea funcionalidad central

### Pseudonimización en acción
- IDs de usuario: `user_5f3a2b1c` en lugar de `12345`
- En comentarios y metadata: Usar seudónimos en lugar de nombres reales
- Datos públicamente visibles: Solo lo que el usuario decide compartir

### Retención y eliminación
- Política: Datos de cuenta inactivos (>2 años sin login) se anonimizan automáticamente
- Funcionalidad: "Borrar mi cuenta" elimina datos personales y pseudonimiza contribuciones
- Logs: Datos de usuario en logs se hash antes de almacenar

### Transparencia
- Política de privacidad clara en el onboarding
- Configuración de privacidad accesible y comprensible
- Actualizaciones notificadas cuando cambien prácticas de datos