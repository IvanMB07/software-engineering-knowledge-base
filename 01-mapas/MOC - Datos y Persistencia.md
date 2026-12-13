---
tipo: map
ambitos: [datos, bases-de-datos]
estado: draft
---

# MOC - Datos y Persistencia

Este bloque reúne los fundamentos y decisiones relacionados con la representación, almacenamiento, consulta y ciclo de vida de los datos. Su alcance abarca tanto el modelado lógico como las tecnologías y mecanismos que mantienen la información disponible y consistente.

Incluye bases de datos relacionales y no relacionales, transacciones, índices, migraciones, caché, replicación, particionamiento e integridad. Se relaciona con Arquitectura por las decisiones de persistencia y con Seguridad por la protección y retención de la información.

## Subtemas

- [[Modelado de datos]] ✅
- [[Bases de datos relacionales y no relacionales]] ✅
- [[Transacciones y consistencia]] ✅
- [[Índices y consultas]] ✅
- [[Migraciones de esquema]] ✅
- [[Caché]] ✅
- [[Replicación y particionamiento]] ✅
- [[Integridad, retención y ciclo de vida de datos]] ✅

## Relaciones con otros bloques

- **Arquitectura**: [[Replicación y particionamiento]], [[Monolitos y sistemas distribuidos]]. La distribución de datos condiciona la arquitectura.
- **Operaciones**: [[Migraciones de esquema]]. La evolución del esquema se despliega junto con el software.
- **Seguridad**: [[Privacidad y minimización de datos]], [[Integridad, retención y ciclo de vida de datos]]. Retención y borrado de datos personales.
- **Rendimiento**: [[Caché]], [[Índices y consultas]]. Dos formas de mejorar el acceso a datos, con costes distintos.

## Véase también

- [[01-mapas/Mapa de cobertura de Ingeniería del Software#5. Datos y persistencia]]
- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Seguridad]]
- [[01-mapas/MOC - IA aplicada a la Ingeniería del Software|IA aplicada a esta área]]
