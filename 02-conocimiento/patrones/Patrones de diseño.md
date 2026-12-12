---
tipo: pattern
ambitos:
  - patrones
  - diseno
estado: draft
fuentes:
  - "[[Yourdon y Constantine - Structured Design (1979)]]"
  - "[[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]"
  - "[[IEEE 1471 - Arquitectura de sistemas]]"
  - "[[Cunningham - The WyCash Portfolio Management System (1992)]]"
---


# Patrones de diseño

Los **patrones de diseño** son soluciones probadas y reutilizables a problemas recurrentes en el diseño de software. Originados en la arquitectura de edificios (Alexander) y popularizados en software por *Design Patterns* (GoF, 1994), proporcionan un vocabulario compartido, capturan experiencia experta y promueven principios como cohesión alta, acoplamiento bajo y ocultamiento de información. Existen tres categorías clásicas (creacionales, estructurales, de comportamiento) más patrones arquitectónicos y de concurrencia/distribución.

La idea central es que **los patrones no son plantillas de código**, sino descripciones de problemas y sus soluciones estructurales que pueden adaptarse a contextos concretos. Un patrón bien aplicado encapsula variabilidad para que el cambio sea localizado; mal aplicado (sobre-ingeniería) añade complejidad accidental.

## Qué es un patrón de diseño

**Definición canónica (GoF, 1994):**
> "Cada patrón describe un problema que ocurre una y otra vez en nuestro entorno, y luego describe el núcleo de la solución a ese problema, de tal manera que puedas usar esta solución un millón de veces, sin hacerlo nunca de la misma manera dos veces."

**Formato canónico de patrón:**
| Elemento | Descripción |
|----------|-------------|
| **Nombre** | Vocabulario compartido (ej. *Strategy*, *Observer*) |
| **Intención** | Qué resuelve en una frase |
| **Motivación** | Escenario concreto que ilustra el problema |
| **Aplicabilidad** | Contextos donde encaja |
| **Estructura** | Diagrama de clases/objetos (UML) |
| **Participantes** | Clases/objetos y sus responsabilidades |
| **Colaboraciones** | Cómo interactúan los participantes |
| **Consecuencias** | Ventajas (+) y desventajas (-) |

**Principio rector:** *Problema → Principio → Patrón (si encaja)*. Aplicar patrones donde no hay variabilidad real (YAGNI) genera complejidad accidental.

## Principios de diseño subyacentes

Los patrones **materializan principios** establecidos:

| Principio | Fuente | Patrones que lo ejemplifican |
|-----------|--------|------------------------------|
| **Ocultamiento de información** | [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]] | Bridge, Proxy, Facade, Abstract Factory |
| **Cohesión funcional / Acoplamiento por datos** | [[Yourdon y Constantine - Structured Design (1979)]] | Strategy, Command, Observer, Mediator |
| **Abierto/Cerrado (OCP)** | SOLID / Bertrand Meyer | Strategy, Decorator, Template Method |
| **Inversión de dependencia (DIP)** | SOLID / Robert Martin | Abstract Factory, Plugin, Hexagonal |
| **Responsabilidad única (SRP)** | SOLID | Cada patrón asigna una responsabilidad clara |
| **Composición sobre herencia** | GoF principio #1 | Composite, Decorator, Strategy, Adapter |

## Catálogo GoF (23 patrones clásicos)

### Creacionales (5) — Mecanismos de instanciación
| Patrón | Problema clave | Solución esencial |
|--------|----------------|-------------------|
| **Abstract Factory** | Familias de productos relacionados sin especificar clases concretas | Interfaz para crear familias; fábricas concretas por familia |
| **Builder** | Construir objeto complejo paso a paso | Director + Builder interface + ConcreteBuilders |
| **Factory Method** | Subclases deciden qué clase instanciar | Método abstracto `create()` en Creator |
| **Prototype** | Clonar instancias existentes | `clone()` en prototipo; registro de prototipos |
| **Singleton** | Una única instancia global | Constructor privado + método estático `getInstance()` |

### Estructurales (7) — Composición de clases/objetos
| Patrón | Problema clave | Solución esencial |
|--------|----------------|-------------------|
| **Adapter** | Interfaz incompatible con la que el cliente espera | Wrapper que implementa Target y delega a Adaptee |
| **Bridge** | Desacoplar abstracción de implementación | Abstracción tiene referencia a Implementor; jerarquías paralelas |
| **Composite** | Tratar objetos individuales y composiciones uniformemente | Componente común + Leaf + Composite (contiene hijos) |
| **Decorator** | Añadir responsabilidades dinámicamente | Wrapper recursivo: Decorator implementa Component, delega |
| **Facade** | Interfaz unificada simple para subsistema complejo | Clase única que delega a clases internas |
| **Flyweight** | Compartir estado intrínseco entre muchos objetos | Factoría separa estado intrínseco (compartido) de extrínseco |
| **Proxy** | Sustituto que controla acceso a otro objeto | Mismo interface; añade control (lazy, remote, protection) |

### De comportamiento (11) — Algoritmos y responsabilidades
| Patrón | Problema clave | Solución esencial |
|--------|----------------|-------------------|
| **Chain of Responsibility** | Desacoplar emisor de receptor; múltiples manejadores | Cadena de handlers; cada uno decide manejar o pasar |
| **Command** | Encapsular petición como objeto | Interfaz `execute()`; ConcreteCommands + Invoker + Receiver |
| **Interpreter** | Evaluar lenguaje/gramática simple | Árbol de expresiones + `interpret(context)` |
| **Iterator** | Recorrer agregado sin exponer estructura | Interfaz `next()`, `hasNext()` |
| **Mediator** | Reducir acoplamiento many-to-many | Mediator centraliza; Colleagues solo conocen Mediator |
| **Memento** | Capturar/restaurar estado sin violar encapsulamiento | Originator crea Memento (opaco); Caretaker guarda |
| **Observer** | Notificar a múltiples dependientes (1:N) | Subject mantiene lista Observers; `notify()` llama `update()` |
| **State** | Cambiar comportamiento cuando estado interno cambia | Contexto delega a State objeto; States encapsulan comportamiento |
| **Strategy** | Familia de algoritmos intercambiables | Contexto usa Strategy interface; ConcreteStrategies implementan |
| **Template Method** | Esqueleto de algoritmo con pasos variables | Clase base define `template()` final; pasos en subclases |
| **Visitor** | Añadir operaciones sin modificar jerarquía | `accept(Visitor)` en Element; Visitor tiene `visit()` |

## Patrones arquitectónicos (granularidad mayor)

| Patrón | Ámbito | Descripción |
|--------|--------|-------------|
| **Layered (Capas)** | Aplicación | Separación en niveles; dependencias solo hacia abajo |
| **Hexagonal / Puertos y Adaptadores** | Aplicación | Núcleo puro; puertos (interfaces) en bordes; adaptadores implementan puertos |
| **Clean Architecture** | Aplicación | Reglas de dependencia hacia adentro: Entidades → Casos de uso → Controladores → Frameworks |
| **Microservicios** | Sistema | Descomposición por bounded contexts; servicios autónomos, deployables independientemente |
| **Event-Driven / CQRS / Event Sourcing** | Sistema | Separación Comando/Consulta; log de eventos como fuente de verdad; proyecciones para vistas |
| **Modular Monolith** | Sistema | Módulos cohesivos, débilmente acoplados en un solo despliegue; límites claros (API interna) |

## Patrones de concurrencia y distribución (POSA, Cloud Native)

| Patrón | Problema | Solución |
|--------|----------|----------|
| **Circuit Breaker** | Evitar cascada de fallos | Closed → Open (umbral fallos) → Half-Open (prueba) |
| **Retry con Backoff** | Fallos transitorios | Reintentar con espera exponencial + jitter |
| **Bulkhead** | Aislar fallos por partición | Pool de hilos/conexiones por cliente/operación |
| **Saga** | Transacción distribuida sin 2PC | Secuencia de operaciones locales + compensaciones |
| **Idempotent Receiver** | Procesar duplicado una vez | Clave idempotencia + registro de procesados |
| **Leader/Followers** | Múltiples hilos esperan eventos | Rotación de rol líder; evita *thundering herd* |
| **Reactor / Proactor** | Despachar eventos / I/O async | Demultiplexor + handlers / async completion |

## Ejemplos concretos con código

### Ejemplo 1: Strategy — Algoritmo intercambiable
```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

class PricingStrategy(ABC):
    @abstractmethod
    def calculate(self, order: 'Order') -> float:
        pass

class StandardPricing(PricingStrategy):
    def calculate(self, order: 'Order') -> float:
        return sum(item.price * item.qty for item in order.items)

class PromotionalPricing(PricingStrategy):
    def __init__(self, discount_pct: float):
        self.discount_pct = discount_pct
    def calculate(self, order: 'Order') -> float:
        base = sum(item.price * item.qty for item in order.items)
        return base * (1 - self.discount_pct)

@dataclass
class Order:
    items: list['OrderItem']
    pricing: PricingStrategy  # Inyección de dependencia (DIP)
    def total(self) -> float:
        return self.pricing.calculate(self)

# Uso: composición en tiempo de ejecución
order = Order(items=[...], pricing=PromotionalPricing(0.20))
print(order.total())
```
**Participantes**: `PricingStrategy` (abstracción), `Standard/PromotionalPricing` (concretos), `Order` (contexto).

### Ejemplo 2: Decorator — Responsabilidades añadidas dinámicamente
```python
from abc import ABC, abstractmethod
import time

class HttpClient(ABC):
    @abstractmethod
    def get(self, url: str) -> str:
        pass

class RealHttpClient(HttpClient):
    def get(self, url: str) -> str:
        return f"Response from {url}"

class HttpClientDecorator(HttpClient):
    def __init__(self, client: HttpClient):
        self._client = client
    def get(self, url: str) -> str:
        return self._client.get(url)

class LoggingDecorator(HttpClientDecorator):
    def get(self, url: str) -> str:
        print(f"[LOG] GET {url}")
        return super().get(url)

class CachingDecorator(HttpClientDecorator):
    def __init__(self, client: HttpClient):
        super().__init__(client)
        self._cache = {}
    def get(self, url: str) -> str:
        if url in self._cache:
            print(f"[CACHE] HIT {url}")
            return self._cache[url]
        result = super().get(url)
        self._cache[url] = result
        return result

class RetryDecorator(HttpClientDecorator):
    def __init__(self, client: HttpClient, max_retries: int = 3):
        super().__init__(client)
        self.max_retries = max_retries
    def get(self, url: str) -> str:
        for attempt in range(self.max_retries):
            try:
                return super().get(url)
            except Exception as e:
                if attempt == self.max_retries - 1:
                    raise
                time.sleep(2 ** attempt)

# Composición en tiempo de ejecución (orden importa)
client = RetryDecorator(CachingDecorator(LoggingDecorator(RealHttpClient())))
response = client.get("https://api.example.com/data")
```
**Participantes**: `HttpClient` (componente), `HttpClientDecorator` (base), `Logging/Caching/RetryDecorator` (concretos).

### Ejemplo 3: Factory Method — Delegar instanciación
```python
from abc import ABC, abstractmethod

class Document(ABC):
    @abstractmethod
    def render(self) -> str: pass
    @abstractmethod
    def save(self, path: str) -> None: pass

class PDFDocument(Document):
    def render(self): return "%PDF content"
    def save(self, path): print(f"Guardando PDF en {path}")

class WordDocument(Document):
    def render(self): return "Word binary content"
    def save(self, path): print(f"Guardando Word en {path}")

class DocumentCreator(ABC):
    @abstractmethod
    def create_document(self) -> Document: pass  # Factory Method
    
    def generate_report(self, data: dict) -> None:
        doc = self.create_document()  # Polimorfismo en creación
        content = doc.render()
        print(f"Generando reporte: {content[:20]}...")
        doc.save(f"/tmp/report_{type(doc).__name__}.out")

class PDFCreator(DocumentCreator):
    def create_document(self) -> Document:
        return PDFDocument()

class WordCreator(DocumentCreator):
    def create_document(self) -> Document:
        return WordDocument()

# Uso
creator: DocumentCreator = PDFCreator()
creator.generate_report({"title": "Informe Q4"})
```
**Participantes**: `Document` (producto), `PDF/WordDocument` (concretos), `DocumentCreator` (creador), `PDF/WordCreator` (creadores concretos).

### Ejemplo 4: Observer — Notificación desacoplada
```python
from abc import ABC, abstractmethod
from typing import List

class Observer(ABC):
    @abstractmethod
    def update(self, event: str, data: dict) -> None: pass

class Subject:
    def __init__(self):
        self._observers: List[Observer] = []
        self._state = {}
    
    def attach(self, observer: Observer) -> None:
        self._observers.append(observer)
    
    def _notify(self, event: str, data: dict) -> None:
        for obs in self._observers:
            obs.update(event, data)
    
    def set_state(self, key: str, value) -> None:
        self._state[key] = value
        self._notify("state_changed", {"key": key, "value": value, "state": self._state})

class UIObserver(Observer):
    def update(self, event: str, data: dict) -> None:
        print(f"[UI] Refresh: {data['key']} = {data['value']}")

class LoggingObserver(Observer):
    def update(self, event: str, data: dict) -> None:
        print(f"[LOG] {event}: {data}")

subject = Subject()
subject.attach(UIObserver())
subject.attach(LoggingObserver())
subject.set_state("user_count", 42)
```

### Ejemplo 5: Adapter — Interfaz incompatible → compatible
```python
import json
from abc import ABC, abstractmethod

class DataProvider(ABC):
    @abstractmethod
    def fetch_json(self) -> dict: pass

class LegacyXMLService:
    def get_data_xml(self) -> str:
        return """<data><user><id>1</id><name>Ana</name></user></data>"""

class XMLToJSONAdapter(DataProvider):
    def __init__(self, legacy: LegacyXMLService):
        self._legacy = legacy
    
    def fetch_json(self) -> dict:
        xml = self._legacy.get_data_xml()
        import xml.etree.ElementTree as ET
        root = ET.fromstring(xml)
        user = root.find('user')
        return {"id": int(user.find('id').text), "name": user.find('name').text}

def process_user(provider: DataProvider) -> None:
    data = provider.fetch_json()
    print(f"Usuario: {data['name']} (ID: {data['id']})")

legacy = LegacyXMLService()
adapter = XMLToJSONAdapter(legacy)
process_user(adapter)
```

### Ejemplo 6: Circuit Breaker — Resiliencia
```python
import time
from enum import Enum
from threading import Lock
from typing import Callable, TypeVar

T = TypeVar('T')

class CircuitState(Enum):
    CLOSED = "closed"
    OPEN = "open"
    HALF_OPEN = "half_open"

class CircuitBreaker:
    def __init__(self, failure_threshold: int = 5, recovery_timeout: float = 30.0, expected_exception: type = Exception):
        self.failure_threshold = failure_threshold
        self.recovery_timeout = recovery_timeout
        self.expected_exception = expected_exception
        self._failure_count = 0
        self._last_failure_time: float | None = None
        self._state = CircuitState.CLOSED
        self._lock = Lock()
    
    @property
    def state(self) -> CircuitState:
        with self._lock:
            if self._state == CircuitState.OPEN:
                if time.time() - self._last_failure_time >= self.recovery_timeout:
                    self._state = CircuitState.HALF_OPEN
            return self._state
    
    def call(self, func: Callable[[], T]) -> T:
        if self.state == CircuitState.OPEN:
            raise CircuitOpenError("Circuit breaker is OPEN")
        try:
            result = func()
            self._on_success()
            return result
        except self.expected_exception as e:
            self._on_failure()
            raise
    
    def _on_success(self) -> None:
        with self._lock:
            self._failure_count = 0
            self._state = CircuitState.CLOSED
    
    def _on_failure(self) -> None:
        with self._lock:
            self._failure_count += 1
            self._last_failure_time = time.time()
            if self._failure_count >= self.failure_threshold:
                self._state = CircuitState.OPEN

class CircuitOpenError(Exception):
    pass

# Uso
breaker = CircuitBreaker(failure_threshold=3, recovery_timeout=10.0)
try:
    breaker.call(call_payment_service)
except CircuitOpenError:
    # Fallback
    pass
```

## Confusiones frecuentes

| Confusión | Aclaración |
|-----------|-----------|
| **Patrón = Código copiado** | El patrón es la estructura y las colaboraciones; el código varía según lenguaje/contexto |
| **Patrones GoF = Arquitectura** | GoF = diseño de clases/objetos (micro). Arquitectura = subsistemas, despliegue, datos (macro) |
| **Más patrones = Mejor diseño** | Overengineering: aplicar patrones sin variabilidad real añade complejidad accidental (YAGNI) |
| **Patrones son universales** | Algunos GoF son workarounds de limitaciones OO; en FP/Go/Rust se simplifican (funciones, pattern matching, módulos) |
| **Patrón = Solución completa** | Un patrón resuelve un problema específico; la arquitectura combina múltiples patrones + decisiones |

## Idea clave

Los patrones de diseño son **vocabulario de diseño**, no recetas. Su valor está en nombrar problemas recurrentes y sus soluciones estructurales para que los equipos razonen a nivel de abstracción apropiado. La regla de oro: **identifica el problema y la variabilidad primero; elige el patrón (si encaja) después**. Sin variabilidad real, el patrón es ruido.

## Enlaces

- [[MOC - Diseño y Construcción]]
- [[MOC - Arquitectura]]
- [[Cohesión y acoplamiento]]
- [[Abstracción, modularidad y separación de responsabilidades]]
- [[principios-de-diseno|Principios de diseño]]
- [[que-es-arquitectura-y-que-decisiones-incluye|Qué es arquitectura y qué decisiones incluye]]
- [[arquitecturas-en-capas-hexagonal-y-limpia|Arquitecturas en capas, hexagonal y limpia]]
- [[microservicios|Microservicios]]
- Domain-Driven Design (DDD) (relación conceptual; sin nota específica en la biblioteca)
- [[refactorizacion|Refactorización]]
- [[Deuda técnica]]
- [[Yourdon y Constantine - Structured Design (1979)]]
- [[Parnas 1972 - On the Criteria To Be Used in Decomposing Systems into Modules]]
- [[IEEE 1471 - Arquitectura de sistemas]]
- [[Cunningham - The WyCash Portfolio Management System (1992)]]