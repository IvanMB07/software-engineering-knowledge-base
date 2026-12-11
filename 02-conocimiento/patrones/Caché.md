---
tipo: pattern
ambitos: [datos, rendimiento, arquitectura]
estado: draft
fuentes:
  - [[SWEBOK Guide v4.0 - IEEE Computer Society]]
  - [[ISO-IEC 25010 - Calidad de sistemas y software]]
  - [[ISO-IEC 25010-2023 - Modelo de calidad del producto]]
  - Martin Kleppmann, "Designing Data-Intensive Applications" (O'Reilly, 2017)
  - Michael T. Nygard, "Release It!" (2nd ed., 2018)
  - Martin Fowler, "Patterns of Enterprise Application Architecture" (2002)
  - Microsoft Learn / Azure Architecture — "Caching pattern", "Cache-aside pattern", Azure Cache for Redis
  - AWS Well-Architected Framework — pilar de Excelencia del desempeño (caché, CDN)
  - Documentación oficial: Redis, Memcached, Hibernate (second-level cache), Django cache framework, ASP.NET Core IMemoryCache/IDistributedCache
---

# Caché

Problema

Latencia alta, carga excesiva sobre el origen de verdad (base de datos, servicio remoto) y coste de cómputo repetido al atender solicitudes frecuentes de los mismos datos o resultados de cálculos costosos.

Contexto

Un sistema necesita atender solicitudes de lectura (o cómputo) más rápido de lo que el origen de verdad puede responder, reducir la carga sobre ese origen o evitar recalcular resultados costosos. Un caché es una capa de almacenamiento transitoria que mantiene copias de datos (o resultados de cómputo) para atender solicitudes futuras más rápido que accediendo al origen de verdad. No es una base de datos principal: su contenido es derivado, volátil y reconstruible, y puede estar desactualizado (stale). Se rige por el acierto (hit) y el fallo (miss): en un hit se devuelve el dato desde el caché; en un miss se consulta el origen y, opcionalmente, se almacena en el caché para próximas veces.

Solución

Introducir una capa de caché entre el consumidor y el origen de verdad, definida por ubicación, política de invalidación, estrategia de lectura y algoritmo de evicción. El caché nunca es la fuente autoritativa; los datos pueden estar desactualizados y debe planificarse la invalidación y la degradación graceful si el caché falla.

Estructura

- Capa de caché: local en proceso (memoria), caché distribuido (Redis, Memcached), CDN, caché del navegador/HTTP (`Cache-Control`), caché de consulta de base de datos, ORM second-level cache.
- Clave de caché: identificador usado para almacenar y recuperar la copia.
- TTL/expiración: tiempo de vida de cada entrada (time-to-live).
- Política de evicción cuando se llena: LRU, LFU, FIFO, TTL-based o política aleatoria.
- Estrategia de lectura/escritura: cache-aside (lazy loading), read-through, write-through, write-behind (write-back), write-around.
- Invalidación: explícita al escribir/actualizar, versión de clave, purga selectiva.
- Métricas: hit ratio, miss ratio, latencia de hit/miss, uso de memoria, evictiones por segundo.

Consecuencias

Positivas: menor latencia, menor carga sobre el origen de verdad, menor coste de cómputo repetido, mejor experiencia de usuario y mayor escalabilidad.

Negativas / riesgos: datos obsoletos (consistencia eventual), complejidad de la invalidación, cache stampede / thundering herd cuando muchas peticiones fallan al mismo tiempo, consumo de memoria, fallo del caché (requiere degradación graceful para no bloquear la aplicación) y una dependencia operativa adicional.

Mitigaciones: bloqueo por clave al recalcular, expiración con jitter aleatorio, actualización en fondo, monitoreo del hit ratio y circuit breaker o degradación graceful si el caché no está disponible.

Ejemplo de implementación

- Redis con TTL: `SET user:42 "{...}" EX 300`; lectura con `GET user:42`.
- Patrón cache-aside en la aplicación: consultar caché; si miss, consultar la base de datos, escribir el resultado en caché con TTL y devolverlo.
- HTTP/CDN: cabecera `Cache-Control: public, max-age=3600`; distribución en borde con CloudFront o Cloudflare.
- Django: decorador `cache_page`, `cache.set`/`cache.get` y configuración de `CACHES` (LocMem, Redis, Memcached).
- ASP.NET Core: `IMemoryCache.Set`/`Get` con `MemoryCacheEntryOptions` (`SlidingExpiration`, `AbsoluteExpiration`).
- Hibernate: second-level cache sobre entidades (`@Cacheable`, ehcache/Infinispan).
- Mitigación de cache stampede: `SET lock:NX` por clave al recalcular, expiración con jitter aleatorio y actualización en fondo.

## Enlaces

- [[Bases de datos relacionales y no relacionales]]
- [[Índices y consultas]]
- [[Estado y concurrencia]]
- [[Comunicación síncrona y asíncrona]]
- [[Resiliencia y tolerancia a fallos]]
- [[01-mapas/MOC - Datos y Persistencia]]
- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Operaciones y DevOps]]
