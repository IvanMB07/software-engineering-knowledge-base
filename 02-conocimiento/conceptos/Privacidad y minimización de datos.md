---
tipo: concept
ambitos: [fundamentos, datos, seguridad]
estado: validated
revisado: 2026-12-12
fuentes:
  - "[[GDPR - Reglamento General de Protección de Datos]]"
  - "[[ISO-IEC 27701]]"
  - "[[NIST Privacy Framework]]"
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
---

# Privacidad y Minimización de Datos

## Qué es

La privacidad en ingeniería del software comprende cómo un sistema recoge, utiliza, comparte, conserva y elimina datos personales y otra información sensible. En el RGPD, dato personal es cualquier información sobre una persona física identificada o identificable; no se limita a identificadores directos ni al concepto estadounidense de PII. La minimización exige que los datos sean adecuados, pertinentes y limitados a lo necesario para los fines del tratamiento.

## Principio de Minimización de Datos

### Declaración Oficial (GDPR)

Según el Reglamento General de Protección de Datos (GDPR) de la UE:
> El tratamiento debe limitarse a datos «adecuados, pertinentes y limitados a lo necesario» para los fines (artículo 5.1.c, traducción del RGPD).

### Principios y controles relacionados con la minimización

1. **Recolección Limitada**: Solicitar solo los datos necesarios para el propósito funcional
   - Campos obligatorios vs. opcionales claramente diferenciados
   - No recolectar "por si acaso" o datos futuribles
   - Formularios progresivos que revelan campos según sea necesario

2. **Limitación del Propósito**: Usar datos solo para los fines declarados
   - Documentar el propósito de cada dato recogido
   - Implementar controles para prevenir uso secundario no autorizado
   - Revisiones periódicas para evaluar y documentar el cumplimiento del propósito

3. **Limitación del Tiempo**: Retener datos solo el tiempo necesario
   - Políticas de retención definidas y documentadas
   - Eliminación automática después del período establecido
   - Conservar datos más tiempo solo cuando exista una base y justificación aplicable, como una obligación legal; documentar el alcance y el plazo.

4. **Limitación de Acceso**: Solo personal autorizado puede acceder a datos personales
   - Control de acceso basado en rol (RBAC) para datos sensibles
   - Principio de mínimo privilegio para acceso a datos
   - Auditoría de accesos y operaciones sobre datos personales

5. **Limitación de Exposición**: Datos minimizados en todos los entornos
   - Preferir datos sintéticos en entornos no productivos. Si se usan datos anonimizados, comprobar el riesgo de reidentificación; los datos seudonimizados siguen siendo datos personales y requieren controles.
   - Encriptación de datos en tránsito y en reposo
   - Pseudonimización cuando sea posible

## Técnicas de Privacidad

### Anonimización
- **Eliminación de identificadores**: Remover nombres, IDs, emails, números de teléfono
- **Generalización**: Aumentar el rango de valores (ej. edad en rangos en lugar de exactos)
- **Suppresión**: Remover completamente ciertos campos
- **Riesgo de vinculación:** evaluar si los datos pueden reidentificarse al combinarse con fuentes auxiliares; no asumir que eliminar identificadores directos garantiza anonimato.

### Pseudonimización
- Reemplazar identificadores directos con seudónimos
- Mantener una tabla de mapeo separada y protegida
- Permite re-identificación con información adicional
- GDPR reconoce esto como medida de seguridad técnica

### Cifrado
- **En tránsito**: utilizar versiones y configuraciones TLS mantenidas por el proveedor y la política criptográfica; TLS 1.2 o superior suele ser el mínimo operativo, con preferencia por TLS 1.3 cuando sea compatible.
- **En reposo**: seleccionar algoritmos y tamaños de clave aprobados para el contexto, y proteger también copias de seguridad y exportaciones.
- **Gestión de claves**: separar claves de los datos, limitar su acceso, registrar su uso y establecer procedimientos de rotación y recuperación.
- **Criptografía poscuántica:** planificar la transición hacia algoritmos normalizados y revisar dependencias y protocolos; no introducir algoritmos experimentales sin evaluación.

### Differential Privacy
- Añadir ruido calibrado a resultados estadísticos para limitar la influencia de registros individuales.
- Definir y controlar el presupuesto de privacidad (por ejemplo, epsilon y delta); la privacidad diferencial depende de la composición de consultas y del mecanismo.
- Usado en telemetría, analytics, y reportes agregados

### K-anonymity y L-diversity
- En k-anonymity, cada clase de equivalencia definida por cuasi-identificadores contiene al menos k registros indistinguibles respecto de esos atributos.
- L-diversity exige diversidad suficiente de valores sensibles dentro de cada clase de equivalencia; su definición concreta depende de la variante utilizada.
- K-anonymity y L-diversity reducen ciertos riesgos, pero no eliminan por sí solas la reidentificación, la homogeneidad ni la inferencia de atributos sensibles. Deben evaluarse el contexto, los datos auxiliares y los ataques posibles.
- Son técnicas para escenarios de publicación o análisis de datos; no convierten automáticamente un conjunto de datos en anónimo.

## Arquitectura Privada

### Diseño desde el Inicio (Privacy by Design)

1. **Identificación de datos personales**: mapear los datos personales que fluyen por el sistema y los roles que intervienen. PII es un término utilizado en marcos estadounidenses; el RGPD utiliza el concepto de dato personal.
2. **Mapa de flujos**: Documentar cómo se mueven los datos entre componentes
3. **Base jurídica y transparencia**: identificar la base jurídica aplicable a cada finalidad y explicar el tratamiento. El consentimiento es una de las posibles bases jurídicas, no un requisito universal para todo tratamiento.
4. **Puntos de eliminación**: Designar dónde se pueden eliminar/anonimizar datos
5. **Capas de protección**: Múltiples controles a lo largo del flujo de datos

### Mapa de Flujo de Datos (Data Flow Diagram)

```
Usuario → [Frontend] → [API Gateway] → [Auth Service] → [User Service] → [Database]
     ↓                      ↓                      ↓                      ↓
  Consent              Pseudonymization     Access Controls      Encryption
```

### Clasificación y zonas de datos

La siguiente taxonomía es un ejemplo de clasificación organizativa, no un estándar universal:

- **Pública:** datos autorizados para difusión.
- **Interna:** información de uso interno.
- **Confidencial:** información con acceso limitado.
- **Restringida:** datos de alta sensibilidad (por ejemplo, salud, finanzas o biométricos) con controles reforzados.

## Cumplimiento Regulatorio

### Marcos Principales

1. **GDPR (UE)**: Reglamento General de Protección de Datos
   - Derechos del usuario: acceso, rectificación, supresión, portabilidad
   - Notificación de brechas: cuando una violación de datos personales pueda entrañar un riesgo para los derechos y libertades, el responsable la notificará a la autoridad de control sin dilación indebida y, cuando sea posible, dentro de las 72 horas desde que tenga constancia. Si es probable que entrañe un alto riesgo, también deberá comunicarse a las personas afectadas sin dilación indebida, salvo las excepciones previstas en el RGPD.
   - Responsable del tratamiento vs. Encargado del tratamiento
   - Designación de DPO (Data Protection Officer) en ciertos casos

2. **CCPA/CPRA (California)**: California Consumer Privacy Act, modificada por California Privacy Rights Act.
   - Derechos de consumidores y residentes cubiertos por la normativa.
   - Sus obligaciones se aplican a empresas que cumplen los criterios de ámbito y umbrales legales; no a cualquier empresa que trate datos de una persona residente en California.
   - Incluye mecanismos de exclusión de la venta o compartición de información personal en los supuestos cubiertos.

3. **HIPAA (EE.UU.)**: Health Insurance Portability and Accountability Act
   - Datos de salud protegidos (PHI)
   - Requisitos para *covered entities* y *business associates* dentro del ámbito de HIPAA.
   - Breach notification rules

4. **LGPD (Brasil)**: Lei Geral de Proteção de Dados Pessoais
   - Modelo similar a GDPR para Brasil
   - Derechos similares y bases legales para procesamiento

5. **PIPEDA (Canadá)**: Personal Information Protection and Electronic Documents Act
   - Principios de protección de información en actividades comerciales y determinados ámbitos federales; revisar también las leyes provinciales sustancialmente similares y la aplicabilidad concreta.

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
// Ejemplo ilustrativo de pseudonimización en servidor (Node.js)
import { createHmac } from 'node:crypto';

function pseudonymize(identifier, secretKey) {
  // La clave se obtiene de un gestor de secretos; no se incluye en el código.
  return createHmac('sha256', secretKey)
    .update(identifier, 'utf8')
    .digest('hex');
}

// El resultado sigue siendo dato personal pseudonimizado si puede vincularse
// a una persona mediante información adicional o correlación.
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
- NIST Privacy Framework 1.1 (diciembre de 2026): https://csrc.nist.gov/pubs/cswp/40/nist-privacy-framework-11/final. La versión 1.0 (2020) es antecedente histórico.
- ISO/IEC 27701:2025: https://www.iso.org/standard/27701 — estándar de sistema de gestión de información de privacidad (PIMS), edición independiente publicada en octubre de 2025; puede integrarse con ISO/IEC 27001, pero ya no es una mera extensión de la edición 2019.
- OECD Guidelines on Privacy and Data Protection: https://www.oecd.org/internet/privacy/
- CNIL (French Data Protection Authority) Guidelines: https://www.cnil.fr/
- SWEBOK Section 13: Software Security - Privacy: https://sebokwiki.org/wiki/Software_Security

## Ejemplo de Aplicación

Para una aplicación de redes sociales:

### Recolección mínima
- **Solicitado**: Nombre de usuario, correo electrónico, contraseña
- **No solicitado**: Estado civil, ocupación, intereses políticos, ubicación GPS a menos que sea funcionalidad central

### Pseudonimización en acción

La seudonimización reduce la vinculación directa, pero los datos siguen siendo personales cuando pueden atribuirse a una persona mediante información adicional; proteger por separado la tabla de correspondencia o la clave.

- IDs de usuario: `user_5f3a2b1c` en lugar de `12345`
- En comentarios y metadata: Usar seudónimos en lugar de nombres reales
- Datos públicamente visibles: Solo lo que el usuario decide compartir

### Retención y eliminación
- Política: definir el plazo de conservación por finalidad, base jurídica, obligaciones aplicables y necesidad operativa; no utilizar dos años como plazo universal. Al vencer el plazo, ejecutar un proceso revisado de supresión o anonimización.
- Funcionalidad: "Borrar mi cuenta" inicia un flujo que identifica los datos y sistemas afectados, evalúa obligaciones de conservación y excepciones, y aplica supresión o anonimización cuando corresponda. Las contribuciones solo se conservan seudonimizadas si existe base jurídica y no permiten reidentificación razonable.
- Logs: minimizar identificadores; cuando sea necesario correlacionar eventos, usar seudonimización mediante HMAC con clave protegida y rotación planificada. Un hash simple de identificadores previsibles puede revertirse mediante ataques de diccionario y no equivale a anonimización.

### Transparencia
- Política de privacidad clara en el onboarding
- Configuración de privacidad accesible y comprensible
- Actualizaciones notificadas cuando cambien prácticas de datos