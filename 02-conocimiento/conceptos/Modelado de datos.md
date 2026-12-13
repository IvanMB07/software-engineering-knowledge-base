---
tipo: concept
ambitos: [datos, fundamentos]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[Codd 1970 - A Relational Model of Data for Large Shared Data Banks]]"
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[ISO-IEC 9075-2 2023 - SQL Foundation]]"
---

# Modelado de datos

Actividad de análisis y diseño que define qué datos necesita un sistema, cómo se estructuran, cómo se relacionan y qué reglas les gobiernan, independiente de la tecnología de almacenamiento. Constituye el puente entre los requisitos funcionales y la capa de persistencia.

## Contexto

Antes de elegir un gestor de almacenamiento o escribir consultas, un equipo debe entender qué datos maneja el negocio, cómo se relacionan y qué reglas les aplican. Sin ese modelo, las decisiones de persistencia acoplan el esquema a una sola consulta o tecnología, con riesgo de perder integridad, introducir redundancia y dificultar la evolución del sistema.

## Explicación

**Modelado de datos** es la actividad de ingeniería de software que identifica, estructura y documenta los datos de un dominio —entidades, atributos, relaciones, cardinalidades, claves e integridad— de modo independiente del gestor de almacenamiento final. Su resultado atraviesa tres niveles:

1. **Conceptual**: qué datos guarda el negocio y cómo se relacionan (diagrama Entidad-Relación, lenguaje del dominio, sin sesgo tecnológico).
2. **Lógico**: cómo se representan en un modelo concreto (por ejemplo, relacional: tablas, columnas, claves primarias/foráneas, normalización), sin decidir aún el producto.
3. **Físico**: implementación real en un SGBD (tipos de datos, índices, particiones, almacenamiento).

Objetivo principal: que los datos persistan de forma correcta, comprensible y mantenible, desacoplando las reglas del negocio de la tecnología de persistencia.

Bloques de construcción: entidad, atributo, relación, cardinalidad (1:1, 1:N, N:M), clave primaria, clave foránea y restricciones de integridad. La normalización (especialmente 2FN y 3FN) ayuda a reducir determinadas redundancias y anomalías de actualización; la desnormalización puede justificarse por patrones de lectura medidos o en almacenes analíticos.

El modelo de datos no es el modelo de dominio (DDD, bounded context): un mismo concepto del negocio ("Producto") puede modelarse distinto en Facturación (precio e impuestos) que en Inventario (SKU y stock). Las notaciones habituales son el diagrama Entidad-Relación y el diagrama de clases UML.

## Ejemplo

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
    total         NUMERIC(12,2) NOT NULL CHECK (total >= 0) -- Snapshot del pedido; mantenerlo coherente con sus líneas
);

CREATE TABLE producto (
    producto_id   UUID PRIMARY KEY,
    nombre        TEXT NOT NULL
);

CREATE TABLE linea_pedido (
    linea_pedido_id UUID PRIMARY KEY,
    pedido_id       UUID NOT NULL REFERENCES pedido(pedido_id),
    producto_id     UUID NOT NULL REFERENCES producto(producto_id),
    cantidad        INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(12,2) NOT NULL CHECK (precio_unitario >= 0)
);
```

**Normalización:** separar `direccion` de `cliente` a una tabla propia `cliente_direccion` evita redundancia cuando un cliente tiene varias direcciones y simplifica actualizaciones.

**DDD:** en el bounded context "Facturación", `Producto` incluye precio e impuestos; en "Inventario", `Producto` incluye SKU y stock. Dos modelos de dominio, una misma entidad del negocio.

## Límites y confusiones frecuentes

No es diseño de consultas ni elección de SGBD. Modelar para una sola consulta acopla el esquema; ignorar las reglas de negocio rompe la integridad. Esta nota cubre modelado relacional tradicional; el modelado para NoSQL (documento, grafo) corresponde a la nota "Bases de datos relacionales y no relacionales". No se profundizan diseños dimensionales (estrella/copo de nieve) ni herramientas de modelado concretas.

## Visualización

| Nivel | Qué define | Artefacto típico | ¿Tecnología? |
|---|---|---|---|
| Conceptual | Datos del negocio y sus relaciones | Diagrama Entidad-Relación | No |
| Lógico | Estructura en un modelo concreto | Tablas, columnas, claves, normalización | No (independiente del producto) |
| Físico | Implementación en el SGBD | Tipos de datos, índices, particiones, DDL | Sí |

## Enlaces

- [[Estado y concurrencia]]
- [[Modelado y diseño de software]]
- [[Atributos de calidad y trade-offs]]
- [[Requisitos funcionales y no funcionales]]
- [[Bases de datos relacionales y no relacionales]]
- [[Transacciones y consistencia]]
- [[01-mapas/MOC - Datos y Persistencia]]
- [[01-mapas/Mapa de cobertura de Ingeniería del Software#5. Datos y persistencia]]
- [[Migraciones de esquema]] — la evolución del modelo se ejecuta como migraciones versionadas.
- [[Índices y consultas]] — el modelo condiciona qué índices y consultas resultan eficientes.
- [[Integridad, retención y ciclo de vida de datos]] — las reglas de integridad y retención se derivan del modelo.
