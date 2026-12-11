# Research — Modelado de datos (datos-001)

## Síntesis

El modelado de datos es la actividad de análisis y diseño que define qué datos necesita un sistema, cómo se estructuran, cómo se relacionan y qué reglas les gobiernan, independiente de la tecnología de almacenamiento. Produce tres niveles —conceptual, lógico y físico— y constituye el puente entre requisitos funcionales y la capa de persistencia. Los hallazgos están respaldados por el modelo relacional de Codd (1970), tratados canónicos de bases de datos (Date; Elmasri & Navathe; Silberschatz et al.), SWEBOK v4.0 (diseño de datos dentro del diseño de software) y DDD de Evans para la distinción modelo de datos / modelo de dominio.

## Definición

**Modelado de datos**: actividad de ingeniería de software que identifica, estructura y documenta los datos de un dominio —entidades, atributos, relaciones, cardinalidades, claves e integridad— de modo independiente del gestor de almacenamiento final. Su resultado atraviesa tres niveles:

1. **Conceptual**: qué datos guarda el negocio y cómo se relacionan (diagrama Entidad-Relación, lenguaje del dominio, sin sesgo tecnológico).
2. **Lógico**: cómo se representan en un modelo concreto (p. ej. relacional: tablas, columnas, claves primarias/foráneas, normalización), sin decidir aún el producto.
3. **Físico**: implementación real en un SGBD (tipos de datos, índices, particiones, almacenamiento).

Objetivo principal: que los datos persistan de forma correcta, comprensible y mantenible, desacoplando las reglas del negocio de la tecnología de persistencia.

## Fuentes autorizadas

- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — áreas de diseño de software y fundamentos de ingeniería (diseño de datos como parte del diseño; cuerpo de conocimiento de IEEE Computer Society). Nota: sección exacta no re-verificada contra el texto completo de v4.0.
- [[IEEE 610.12-1990 - Glosario de terminología de Ingeniería del Software]] — definición de "data model" y términos relacionados.
- Codd, E. F. (1970). "A Relational Model of Data for Large Shared Data Banks". *Communications of the ACM*, 13(6), 377-387. Fundamento del modelo relacional y de las relaciones, claves e integridad.
- Date, C. J. *An Introduction to Database Systems*. Niveles conceptual/lógico/físico, claves, normalización.
- Elmasri, R. & Navathe, S. *Fundamentals of Database Systems*. Modelado Entidad-Relación y diseño de esquema.
- Silberschatz, A., Korth, H. & Sudarshan, S. *Database System Concepts*. Arquitectura de niveles de datos y esquema físico.
- Evans, E. *Domain-Driven Design* (2003). Distinción modelo de datos (persistencia) vs modelo de dominio (negocio) y bounded contexts.

**Pendiente de registrar en `03-fuentes/`:** Codd 1970; Date; Elmasri & Navathe; Silberschatz et al.; Evans 2003. Las wikilinks `[[...]]` solo se aplican a notas source ya existentes.

## Nivel de confianza: alta

Alta en la definición general, los tres niveles conceptual/lógico/físico y los elementos del modelo relacional. Media en la asignación de secciones exactas de SWEBOK v4.0 (no re-leído el texto completo) y en la afirmación de qué tratado cubre cada detalle concreto.

## Elementos clave que debe contener la nota final

- Definición y propósito: puente entre requisitos y persistencia; independencia tecnológica del modelo conceptual.
- Tres niveles (conceptual, lógico, físico) con ejemplos de artefacto por nivel (ERD, diagrama de clases relacional, DDL).
- Bloques de construcción: entidad, atributo, relación, cardinalidad (1:1, 1:N, N:M), clave primaria, clave foránea, restricciones de integridad.
- Normalización (1FN, 2FN, 3FN) y cuándo justifica denormalizar (lecturas frecuentes, almacenes analíticos).
- Diferencia modelo de datos vs modelo de dominio (DDD, bounded context): un mismo concepto ("Producto") puede modelarse distinto en Facturación e Inventario.
- Notaciones habituales: diagrama Entidad-Relación y diagrama de clases UML.
- Límites y confusiones frecuentes: no es diseño de consultas ni elección de SGBD; modelar para una sola consulta acopla el esquema; ignorar reglas de negocio rompe integridad.

## Posibles wikilinks internos

- [[Estado y concurrencia]] — distingue estado efímero (memoria) vs persistente (BD, archivos, event store), directamente relacionado con el destino físico de los datos modelados.
- [[Modelado y diseño de software]] — diseño general del que el modelado de datos es una vista especializada.
- [[Atributos de calidad y trade-offs]] — mantenibilidad y complejidad del esquema de datos.
- [[Requisitos funcionales y no funcionales]] — los datos como requisito no funcional (integridad, volumen, retención).
- [[Bases de datos relacionales y no relacionales]] (datos-002) — nota futura de esta misma ejecución; tecnología destino del modelo lógico/físico.
- [[Transacciones y consistencia]] (datos-003) — nota futura; reglas de integridad que el modelo de datos debe expresar.
- [[01-mapas/MOC - Datos y Persistencia]] — mapa padre del bloque.
- [[01-mapas/Mapa de cobertura de Ingeniería del Software#5. Datos y persistencia]] — cobertura del área.

## Ejemplos prácticos

**Entidad-relación (pedidos):**
```
Cliente 1:N Pedido
Pedido 1:N Línea de pedido
Producto 1:N Línea de pedido
Pedido N:M Producto (a través de Línea de pedido)
```
Claves: `cliente_id` (PK de Cliente), `pedido_id` (PK de Pedido, FK `cliente_id` en Pedido), `producto_id` (PK de Producto).

**DDL derivada del modelo lógico (SQL):**
```sql
CREATE TABLE cliente (
    cliente_id    UUID PRIMARY KEY,
    nombre        TEXT NOT NULL,
    email         TEXT NOT NULL UNIQUE,
    creado_en     TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE pedido (
    pedido_id     UUID PRIMARY KEY,
    cliente_id    UUID NOT NULL REFERENCES cliente(cliente_id),
    estado        TEXT NOT NULL CHECK (estado IN ('borrador','pagado','enviado','cancelado')),
    total         NUMERIC(12,2) NOT NULL CHECK (total >= 0)
);
```

**Normalización:** separar `direccion` de `cliente` a una tabla propia `cliente_direccion` evita redundancia cuando un cliente tiene varias direcciones y simplifica actualizaciones.

**DDD:** en el bounded context "Facturación", `Producto` incluye precio e impuestos; en "Inventario", `Producto` incluye SKU y stock. Dos modelos de dominio, una misma entidad del negocio.

## Alcance y cautelas

Esta investigación cubre el modelado relacional tradicional; el modelado para almacenes NoSQL (documento, grafo) queda para la nota datos-002. No se profundiza en diseños dimensionales (estrella/copo de nieve) ni en herramientas de modelado concretas. Las citas a libros canónicos no van acompañadas de citas de página porque no se re-leyeron los textos para esta ejecución.