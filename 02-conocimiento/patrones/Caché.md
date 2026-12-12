---
tipo: pattern
ambitos: [datos, rendimiento, arquitectura]
estado: draft
fuentes:
  - "[[Kleppmann - Designing Data-Intensive Applications]]"
  - "[[Microsoft Learn - Cache-Aside Pattern]]"
  - "[[AWS Well-Architected - Reliability Pillar]]"
---

# Caché

Problema

Latencia alta, carga excesiva sobre el origen de verdad (base de datos, servicio remoto) y coste de cómputo repetido al atender solicitudes frecuentes de los mismos datos o resultados de cálculos costosos.

Contexto

Un sistema necesita atender solicitudes de lectura (o cómputo) más rápido de lo que el origen de verdad puede responder, reducir la carga sobre ese origen o evitar recalcular resultados costosos. En el patrón cache-aside, la caché es una capa de almacenamiento auxiliar que mantiene copias de datos o resultados de cómputo para atender solicitudes futuras con menor latencia que el origen. Sus entradas suelen ser derivadas, expirables y potencialmente obsoletas. Otros usos de almacenes en memoria como almacenamiento primario quedan fuera del alcance de este patrón. Se rige por el acierto (hit) y el fallo (miss): en un hit se devuelve el dato desde el caché; en un miss se consulta el origen y, opcionalmente, se almacena en el caché para próximas veces.

Solución

Introducir una capa de caché entre el consumidor y el origen de verdad, definida por ubicación, política de invalidación, estrategia de lectura y algoritmo de evicción. En cache-aside, el origen de datos sigue siendo la referencia autoritativa; por ello deben definirse la expiración, la invalidación y el comportamiento degradado cuando la caché no está disponible.

Estructura

- Capa de caché: local en proceso (memoria), caché distribuido (Redis, Memcached), CDN, caché del navegador/HTTP (`Cache-Control`), caché de consulta de base de datos, ORM second-level cache.
- Clave de caché: identificador usado para almacenar y recuperar la copia.
- TTL/expiración: tiempo de vida de cada entrada (time-to-live).
- Política de evicción cuando se llena: LRU, LFU, FIFO o aleatoria. La expiración por TTL es un mecanismo temporal complementario; no es, por sí sola, una política de selección de entradas para expulsar cuando se agota la capacidad.
- Estrategia de lectura/escritura: cache-aside (lazy loading), read-through, write-through, write-behind (write-back), write-around.
- Invalidación: explícita al escribir/actualizar, versión de clave, purga selectiva.
- Métricas: hit ratio, miss ratio, latencia de hit/miss, uso de memoria, evictiones por segundo.

Consecuencias

Positivas: menor latencia, menor carga sobre el origen de verdad, menor coste de cómputo repetido, mejor experiencia de usuario y mayor escalabilidad.

Negativas / riesgos: datos obsoletos (consistencia eventual), complejidad de la invalidación, cache stampede / thundering herd cuando muchas peticiones fallan al mismo tiempo, consumo de memoria, fallo del caché (requiere degradación graceful para no bloquear la aplicación) y una dependencia operativa adicional. Write-behind añade riesgo de pérdida de escrituras aún no persistidas si falla la caché antes de vaciar el buffer; requiere garantías de durabilidad y recuperación apropiadas.

Mitigaciones: bloqueo por clave al recalcular, expiración con jitter aleatorio, actualización en fondo, monitoreo del hit ratio y circuit breaker o degradación graceful si el caché no está disponible.

Ejemplo de implementación

- Redis con TTL: `SET user:42 "{...}" EX 300`; lectura con `GET user:42`.
- Patrón cache-aside en la aplicación: consultar caché; si miss, consultar la base de datos, escribir el resultado en caché con TTL y devolverlo.
- HTTP/CDN: cabecera `Cache-Control: public, max-age=3600` solo para respuestas realmente públicas y compartibles; para respuestas personalizadas o sensibles, elegir `private` o `no-store` según el caso. Distribución en borde con CloudFront o Cloudflare.
- Django: decorador `cache_page`, `cache.set`/`cache.get` y configuración de `CACHES` (LocMem, Redis, Memcached).
- ASP.NET Core: `IMemoryCache.Set`/`Get` con `MemoryCacheEntryOptions` (`SlidingExpiration`, `AbsoluteExpiration`).
- Hibernate: second-level cache sobre entidades (`@Cacheable`, ehcache/Infinispan).
- Mitigación de cache stampede: adquirir un bloqueo por clave con token único y expiración (por ejemplo, `SET lock:product:42 <token> NX PX 10000` en Redis), liberar solo si el token coincide y combinar con jitter o actualización en segundo plano. El TTL limita bloqueos abandonados, pero puede expirar mientras el trabajo sigue activo; considerar renovación de lease o fencing tokens en operaciones largas, además de carreras y fallos.

## Enlaces

- [[Bases de datos relacionales y no relacionales]]
- [[Índices y consultas]]
- [[Estado y concurrencia]]
- [[Comunicación síncrona y asíncrona]]
- [[Resiliencia y tolerancia a fallos]]
- [[01-mapas/MOC - Datos y Persistencia]]
- [[01-mapas/MOC - Arquitectura]]
- [[01-mapas/MOC - Operaciones y DevOps]]
