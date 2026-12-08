# Mapa de cobertura de Ingeniería del Software

Este mapa organiza los conceptos que la biblioteca pretende desarrollar. Es una guía de cobertura y aprendizaje, no una secuencia rígida ni una lista que haya que completar mecánicamente. Cada concepto tendrá una nota principal y se enlazará con sus dependencias, aplicaciones y especializaciones.

## 1. Fundamentos de Ingeniería del Software

- [[Software e Ingeniería del Software]]
- Ciclo de vida y proceso de desarrollo
- Sistemas, componentes e interfaces
- Abstracción, modularidad y separación de responsabilidades
- Cohesión y acoplamiento
- Complejidad y gestión de la complejidad
- Deuda técnica
- Evolución y mantenimiento del software

## 2. Problemas, requisitos y producto

- Problema, necesidad y oportunidad
- Stakeholders y usuarios
- Requisitos funcionales y no funcionales
- Atributos de calidad y restricciones
- Descubrimiento, análisis y especificación de requisitos
- Priorización y trazabilidad
- Historias de usuario y casos de uso
- Validación de requisitos
- Producto, alcance y valor

## 3. Diseño y construcción de software

- Modelado y diseño de software
- Diseño orientado a objetos y otros paradigmas
- API y contratos
- Manejo de errores
- Estado y concurrencia
- Inmutabilidad
- Patrones de diseño
- Principios de diseño
- Legibilidad y mantenibilidad del código
- Refactorización

## 4. Arquitectura de software

- Qué es arquitectura y qué decisiones incluye
- Atributos de calidad y trade-offs
- Límites, módulos y dependencias
- Arquitecturas en capas, hexagonal y limpia
- Monolitos y sistemas distribuidos
- Microservicios
- Comunicación síncrona y asíncrona
- Eventos y mensajería
- Resiliencia y tolerancia a fallos
- Decisiones arquitectónicas y ADR

## 5. Datos y persistencia

- Modelado de datos
- Bases de datos relacionales y no relacionales
- Transacciones y consistencia
- Índices y consultas
- Migraciones de esquema
- Caché
- Replicación y particionamiento
- Integridad, retención y ciclo de vida de datos

## 6. Verificación, pruebas y calidad

- Verificación y validación
- Calidad del software
- Niveles y tipos de pruebas
- Pruebas unitarias, de integración y extremo a extremo
- Dobles de prueba
- Diseño para la comprobabilidad
- Cobertura y límites de las métricas
- Pruebas de rendimiento y seguridad
- Revisión de código
- Integración continua y calidad automatizada

## 7. Seguridad, privacidad y confianza

- Modelado de amenazas
- Principios de seguridad
- Autenticación y autorización
- Gestión de secretos
- Validación de entradas
- Seguridad de dependencias y cadena de suministro
- Privacidad y minimización de datos
- Registro seguro y respuesta a incidentes

## 8. Entrega, operación y evolución

- Control de versiones y colaboración
- Estrategias de branching y revisión
- Build, integración y despliegue continuos
- Entornos y configuración
- Contenedores e infraestructura como código
- Observabilidad: logs, métricas y trazas
- Fiabilidad, disponibilidad y recuperación
- Gestión de cambios y releases
- Incidentes y aprendizaje operativo

## 9. Procesos, equipo y gestión

- Ciclo de desarrollo y modelos de proceso
- Ágil, Scrum, Kanban y cuándo aplican
- Estimación, planificación y priorización
- Trabajo en equipo y colaboración
- Gestión de riesgos
- Documentación técnica
- Revisiones y retrospectivas
- Métricas de flujo y resultados

## 10. Tecnologías y herramientas

Este bloque cataloga tecnologías concretas y las conecta con los fundamentos pertinentes, prácticas, procedimientos y configuraciones.

- Lenguajes y paradigmas
- Frameworks y bibliotecas
- Herramientas de desarrollo
- Plataformas cloud
- Sistemas de build y CI/CD
- Herramientas de testing, observabilidad y seguridad

## Relaciones entre bloques

Los bloques son vistas de navegación, no compartimentos estancos. Por ejemplo, los requisitos no funcionales se relacionan con atributos de calidad, que condicionan trade-offs arquitectónicos y pueden verificarse mediante pruebas de rendimiento y observabilidad.

Cada nota debe enlazar a conceptos previos que ayuden a comprenderla y a conceptos posteriores que permitan aplicarla. Evita duplicar notas por aparecer en varias áreas: una nota tiene un único tipo y lugar principal, y los demás mapas la enlazan.

## Uso del mapa

- Los elementos sin enlace son temas candidatos, no notas existentes.
- Convierte un elemento en nota cuando el usuario autorice el tema o lote.
- Antes de crearla, busca notas equivalentes y enlaces existentes.
- Mantén este mapa actualizado al crear notas; enlaza cada concepto desde su bloque.
- Revisa la cobertura con el tiempo: el mapa puede ampliarse o reorganizarse si aparece una necesidad real.
