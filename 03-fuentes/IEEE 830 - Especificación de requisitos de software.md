---
tipo: source
ambitos:
  - requisitos
  - calidad
estado: draft
aliases:
  - "IEEE 830 - EspecificaciÃ³n de requisitos de software"
---

# IEEE 830 - Especificación de requisitos de software

**Referencia completa**: IEEE Std 830-1998 (R2009) *IEEE Recommended Practice for Software Requirements Specifications*

**Organismo**: IEEE Computer Society

**Versión**: 1998 (reafirmada 2009)

**Alcance**: Estándar IEEE que define la estructura, contenido y cualidades de una Especificación de Requisitos de Software (SRS, Software Requirements Specification). Proporciona una plantilla y criterios de calidad para escribir requisitos claros, completos, consistentes y verificables.

## Contenido principal

### Estructura recomendada de un SRS (IEEE 830)

1. **Introducción**
   - Propósito
   - Alcance
   - Definiciones, acrónimos, abreviaturas
   - Referencias
   - Visión general

2. **Descripción general**
   - Perspectiva del producto
   - Funciones del producto
   - Características de los usuarios
   - Restricciones generales
   - Suposiciones y dependencias

3. **Requisitos específicos**
   - Requisitos funcionales
   - Requisitos no funcionales (atributos de calidad)
   - Requisitos de interfaz (usuario, hardware, software, comunicaciones)
   - Requisitos de datos
   - Requisitos de seguridad

### Cualidades de una buena especificación (IEEE 830)

| Cualidad | Descripción |
|----------|-------------|
| **Correcta** | Cada requisito refleja una necesidad real del stakeholder |
| **No ambigua** | Una sola interpretación posible |
| **Completa** | Incluye todos los requisitos significativos |
| **Consistente** | Sin contradicciones entre requisitos |
| **Verificable** | Cada requisito puede probarse (test, inspección, análisis, demostración) |
| **Modificable** | Estructura que permite cambios localizados |
| **Trazable** | Cada requisito vinculado a su origen y a su implementación/test |

### Clasificación de requisitos (IEEE 830 + ISO/IEC 25010)

| Categoría | Subcategorías |
|-----------|---------------|
| **Funcionales** | Qué debe hacer el sistema (casos de uso, funciones, flujos) |
| **No funcionales (Calidad)** | Rendimiento, seguridad, usabilidad, fiabilidad, mantenibilidad, portabilidad |
| **De interfaz** | Usuario (UI), hardware, software (APIs), comunicaciones |
| **De datos** | Entidades, relaciones, integridad, volumetría, retención |
| **De restricciones** | Regulatorias, tecnológicas, organizativas, contractuales |

## Relación con otros estándares

| Estándar | Relación |
|----------|----------|
| **ISO/IEC 12207** | Proceso "Gestión de requisitos" mapea a actividades de IEEE 830 |
| **ISO/IEC 25010** | Modelo de calidad para requisitos no funcionales |
| **IEEE 1074** | Detalla actividades de "Gestión de requisitos" (elicitation, análisis, especificación, validación) |
| **IEEE 1012** | V&V de la SRS (inspecciones, revisiones, prototipado) |
| **SWEBOK KA "Software Requirements"** | Mapea áreas de conocimiento a estructura IEEE 830 |

## Uso en la práctica

- **Plantilla base** para SRS en proyectos contractuales y regulados
- **Checklist de calidad** en revisiones de requisitos (inspecciones formales)
- **Base para trazabilidad**: cada requisito → ID único → caso de uso / test / código
- **Referencia en contratos**: "El SRS cumplirá IEEE 830-1998"
- **Formación**: referencia estándar en cursos de ingeniería de requisitos

## Enlaces

- [[Problema, necesidad y oportunidad]]
- [[Requisitos funcionales y no funcionales]]
- [[Descubrimiento, análisis y especificación de requisitos]]
- [[Atributos de calidad y restricciones]]
- [[ISO-IEC 12207 - Ciclo de vida del software]]
- [[ISO-IEC 25010 - Calidad de sistemas y software]]
- [[SWEBOK Guide v4.0 - IEEE Computer Society]]