# Research — Caché

## Síntesis

El caché es un patrón de diseño que guarda copias de datos en una capa de almacenamiento más rápida y cercana al consumidor para reducir latencia y carga sobre el origen de verdad. La investigación confirma que es un patrón recurrente con decisiones estructurales claras (ubicación, política de invalidación, estrategia de lectura, evicción y consistencia), apto para documentarse como patrón y no como tecnología concreta.

## 1. Definición clara y precisa

Un **caché** es una capa de almacenamiento transitoria que mantiene copias de datos (o resultados de cómputo) para atender solicitudes futuras más rápido que accediendo al origen de verdad (base de datos, servicio remoto, cálculo costoso). Se rige por el acierto (hit) y el fallo (miss): en un hit se devuelve el dato desde el caché; en un miss se consulta el origen y, opcionalmente, se almacena en el caché para próximas veces. No es una base de datos principal: su contenido es derivado, volátil y reconstruible.

## 2. Fuentes autorizadas

Fuentes del repositorio (03-fuentes):
- [[SWEBOK Guide v4.0 - IEEE Computer Society]] — atributos de calidad (rendimiento/eficiencia) y arquitectura.
- [[ISO-IEC 25010 - Calidad de sistemas y software]] / [[ISO-IEC 25010-2023 - Modelo de calidad del producto]] — eficiencia de desempeño (tiempo de respuesta, consumo de recursos).

Fuentes canónicas externas (títulos y autores verificables; documentación de proveedor, consultar edición vigente):
- Martin Kleppmann, *"Designing Data-Intensive Applications"* (O'Reilly, 2017) — caché, consistencia y materiales derivados.
- Michael T. Nygard, *"Release It!"* (2nd ed., 2018) — fallos de caché, cache stampede, timeouts.
- Martin Fowler, *"Patterns of Enterprise Application Architecture"* (2002) — conceptos de caché en capa de datos/presentación.
- Microsoft Learn / Azure Architecture — "Caching pattern", "Cache-aside pattern", Azure Cache for Redis.
- AWS Well-Architected Framework — pilar de Excelencia del desempeño (caché, CDN).
- Documentación oficial: Redis, Memcached, Hibernate (second-level cache), Django cache framework, ASP.NET Core `IMemoryCache`/`IDistributedCache`.

## 3. Nivel de confianza: alta

Patrón consolidado y ampliamente documentado en arquitectura de software, diseño de sistemas intensivos en datos y guías de proveedores cloud. Los detalles de configuración (TTL, tamaño, motor) dependen del contexto, pero los principios son universales.

## 4. Elementos clave que debe contener la nota final

- Problema que resuelve: latencia alta, carga excesiva en el origen de verdad, coste de cómputo repetido.
- Origen de verdad vs caché: el caché es una copia, nunca la fuente autoritativa; los datos pueden estar desactualizados (stale).
- Estrategias de lectura: cache-aside (lazy loading), read-through, write-through, write-behind (write-back), write-around.
- Políticas de invalidación y expiración: TTL (time-to-live), invalidación explícita al escribir/actualizar, versión de clave, purga selectiva.
- Algoritmos de evicción cuando se llena: LRU, LFU, FIFO, TTL-based, política aleatoria.
- Problemas y mitigaciones: cache stampede / thundering herd (bloqueo por clave, probabilístico, expiración jitterada), consistencia eventual, datos obsoletos, tamaño y memoria, fallo del caché (degradación graceful, no bloquear la app).
- Ubicación: caché local en proceso (memoria), caché distribuido (Redis, Memcached), CDN, caché del navegador/HTTP (`Cache-Control`), caché de consulta de base de datos, ORM second-level cache.
- Métricas: hit ratio, miss ratio, latencia de hit/miss, uso de memoria, evictiones por segundo.

## 5. Posibles wikilinks internos a otras notas de la SEKB

- [[Bases de datos relacionales y no relacionales]] (origen de verdad)
- [[Índices y consultas]] (caché de consultas)
- [[Estado y concurrencia]] (caché local/compartido, consistencia)
- [[Comunicación síncrona y asíncrona]] (caché en llamadas a servicios)
- [[Resiliencia y tolerancia a fallos]] (degradación graceful, circuit breaker)
- [[Observabilidad: logs, métricas y trazas]] (métricas de caché)
- [[MOC - Datos y Persistencia]]
- [[MOC - Arquitectura]]
- [[MOC - Operaciones y DevOps]]

## 6. Ejemplos prácticos aplicables

- Redis `GET/SET` con `EX` (TTL): `SET user:42 "{...}" EX 300`; `GET user:42`.
- Patrón cache-aside en aplicación: consultar caché → si miss, consultar BD, escribir en caché con TTL, devuir.
- HTTP/CDN: cabecera `Cache-Control: public, max-age=3600`; CloudFront/Cloudflare en borde.
- Django: `cache_page` decorator, `cache.set/get`, configuración de `CACHES` (LocMem, Redis, Memcached).
- ASP.NET Core: `IMemoryCache.Set/Get` con `MemoryCacheEntryOptions { SlidingExpiration, AbsoluteExpiration }`.
- Hibernate: second-level cache (`@Cacheable`, ehcache/Infinispan) sobre entidades.
- Mitigación de cache stampede: bloqueo por clave al recalcular (`SET lock:NX`), expiración con jitter aleatorio, actualización en fondo.

## Alcance y cautelas

Esta síntesis se utiliza como base de la nota de conocimiento asociada (`02-conocimiento/patrones/Caché.md`). No sustituye la lectura íntegra de normas de pago ni documentación oficial del motor elegido. Las recomendaciones dependientes de producto o proveedor se presentan como ejemplos contextuales, no como reglas universales.
