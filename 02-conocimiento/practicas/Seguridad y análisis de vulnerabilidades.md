---
tipo: practice
ambitos: [ia, seguridad]
estado: draft
fuentes:
  - "[[SWEBOK Guide v4.0 - IEEE Computer Society]]"
  - "[[IEEE 1012 - Verificación y validación de software]]"
  - "[[NIST SP 800-30]]"
  - "[[NIST SP 800-53]]"
  - "[[OWASP ZAP Documentation]]"
  - "[[OWASP Input Validation Cheat Sheet]]"
  - "[[OWASP Dependency-Check]]"
  - "[[SLSA Framework]]"
  - "[[NIST SP 800-218 - Secure Software Development Framework]]"
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
---

# Seguridad y análisis de vulnerabilidades con IA

## Objetivo

Aplicar IA (LLM y análisis de código basado en ML) a la seguridad del software a lo largo del SDLC: detección de vulnerabilidades en código y dependencias (SAST/SCA/DAST/IAST), análisis de secretos expuestos, modelado de amenazas asistido, fuzzing, generación de parches sugeridos, priorización de hallazgos y respuesta a incidentes. Incluye también la seguridad de sistemas de IA propios (prompt injection, filtración de datos, envenenamiento de modelos).

En bases de código grandes y con cambios frecuentes, la revisión manual puede no cubrir todos los riesgos. Las herramientas de análisis y la IA pueden apoyar controles automatizados en commits y PR, explicar hallazgos, sugerir correcciones y priorizar por severidad, explotabilidad y contexto del activo. Pueden generar falsos positivos, proponer correcciones inseguras o pasar por alto fallos de lógica de negocio; los hallazgos relevantes deben verificarse y las correcciones deben probarse.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Se quiera revisar seguridad en cada PR, no solo antes del release (shift-left).
- Haya que detectar vulnerabilidades en código y dependencias (SAST/SCA/DAST/IAST) sobre bases de código grandes.
- Sea necesario analizar secretos expuestos (claves, tokens, credenciales) en commits y bloquearlos en CI.
- Se quiera hacer modelado de amenazas asistido (STRIDE, PASTA) en arquitectura/diseño antes de codificar.
- Haya que priorizar hallazgos por explotabilidad e impacto (CVSS/EPSS) y activo crítico.
- Se quiera mantener la cadena de suministro de software (SBOM, escaneo CVE/CWE, parches oportunos, verificación de procedencia).
- Se construyan o expongan sistemas de IA propios y se necesite aplicar OWASP Top 10 para LLMs (prompt injection, filtración de datos, envenenamiento de modelos).

No integrar correcciones sugeridas por IA sin revisión y pruebas proporcionales al riesgo. Los hallazgos automatizados deben clasificarse y verificarse antes de tomar decisiones; no todos requieren el mismo nivel de análisis.

## Cómo aplicarla

### Principios clave

1. **Secure by design y shift-left:** modelado de amenazas en arquitectura/diseño (STRIDE, PASTA) antes de codificar; análisis de seguridad en cada PR, no solo antes del release.
2. **IA asiste, el humano decide:** una persona competente valida los hallazgos relevantes, su prioridad y la corrección propuesta antes de integrarla; el nivel de revisión y prueba se ajusta al impacto del cambio.
3. **Priorización basada en riesgo:** clasificar por CVSS, exploitabilidad, exposición y activo crítico (EPSS ayuda a estimar probabilidad de explotación).
4. **Defensa en profundidad:** no confiar en una sola capa; combinar SAST, SCA, secret scanning, DAST y pruebas en runtime.
5. **Cadena de suministro de software:** mantener inventario de componentes (SBOM), escanear avisos y vulnerabilidades conocidas y verificar procedencia e integridad de artefactos (por ejemplo, con SLSA). Un SBOM y la procedencia SLSA son evidencias distintas y complementarias.
6. **Secretos fuera del código:** evitar credenciales y claves en el repositorio; detección automática en commits y bloqueo en CI.
7. **Seguridad de sistemas de IA:** aplicar OWASP Top 10 para LLMs (prompt injection, divulgación de datos, uso inadecuado de plugins, envenenamiento de datos/modelo).
8. **Trazabilidad seguridad:** cada hallazgo queda vinculado a su corrección y a una prueba de regresión que impida su reintroducción.

### Enfoques y herramientas de IA relevantes

| Enfoque | Qué hace | Ejemplos de herramientas / enfoque |
|---------|----------|-----------------------------------|
| SAST (análisis estático de seguridad) | Detecta vulnerabilidades en código sin ejecutarlo | GitHub CodeQL/Advanced Security, SonarQube/SonarQube Cloud, Semgrep, Snyk Code |
| SCA (análisis de composición de software) | Vulnerabilidades conocidas en dependencias y librerías | Dependabot, Snyk, OWASP Dependency-Check, Trivy, Grype |
| Detección de secretos | Claves, tokens y credenciales expuestos en commits | GitHub secret scanning, Gitleaks, TruffleHog |
| DAST / IAST | Pruebas dinámicas contra la aplicación en ejecución | OWASP ZAP, Burp Suite, Nikto |
| Fuzzing | Genera entradas inesperadas para encontrar fallos | OSS-Fuzz, AFL++, LibFuzzer (con LLM generando harnesses) |
| Modelado de amenazas asistido | Identifica amenazas y mitigaciones (STRIDE/PASTA) | Microsoft Threat Modeling Tool, OWASP Threat Dragon, IriusRisk + LLM |
| IA para triaje y corrección | Explica hallazgos, sugiere parches, prioriza | GitHub Copilot for Security, Amazon Q Developer, LLM sobre CWE/CVE |
| Seguridad de IA/LLM | Protege modelos y aplicaciones con IA | OWASP Top 10 para LLM, NIST AI RMF, MITRE ATLAS |

### Pasos de aplicación (ejemplo: endpoint con inyección SQL)

1. CodeQL/GitHub Advanced Security en el PR detecta posible inyección SQL (CWE-89) al construir una consulta concatenando entrada de usuario.
2. Un LLM explica el hallazgo, muestra el vector de ataque y sugiere una consulta parametrizada.
3. El desarrollador revisa, aplica la corrección, añade una prueba de regresión y la fusiona solo si la prueba pasa.
4. En el mismo commit, Dependabot alerta de una dependencia con CVE de severidad alta; se genera un PR de actualización probado por el suite de pruebas.
5. Gitleaks detecta una API key hardcodeada mediante un hook local o un control de CI configurado; el pipeline puede bloquear la integración según la política del repositorio.

**Resultado ilustrativo:** el flujo deja trazabilidad entre hallazgo confirmado, corrección y prueba, y mantiene controles de inventario y procedencia; no implica que todas las vulnerabilidades se detecten antes de producción.

### Mejores prácticas operativas

- Verificar cada hallazgo de IA con revisión humana antes de aplicar la corrección.
- Priorizar por CVSS/EPSS y activo crítico; no tratar todos los hallazgos por igual.
- Combinar capas: SAST, SCA, secret scanning, DAST y pruebas en runtime.
- Mantener SBOM y escanear dependencias de forma continua.
- Bloquear secretos en commits mediante detección automática en CI.
- Vincular cada hallazgo a su corrección y a una prueba de regresión.

## Señales de que funciona

- Los checks de seguridad definidos como obligatorios por la política del repositorio se ejecutan antes del merge; el alcance depende del riesgo y de la estrategia de ramas.
- Los hallazgos de IA se verifican por un humano y se vinculan a corrección y prueba de regresión.
- Se reduce el tiempo entre detección, validación y corrección de vulnerabilidades; algunas se detectarán en producción, por lo que también se requiere respuesta y aprendizaje operativo.
- La cadena de suministro tiene SBOM actualizado y dependencias parcheadas oportunamente.
- Los secretos expuestos se detectan y bloquean en commits.

## Enlaces

- [[SWEBOK Guide v4.0 - IEEE Computer Society]]
- [[IEEE 1012 - Verificación y validación de software]]
- [[Modelado de amenazas]]
- [[Seguridad de dependencias y cadena de suministro]]
- [[Validación de entradas]]
- [[Pruebas de rendimiento y seguridad]]
- [[Gestión de secretos]]
- [[Autenticación y autorización]]
- [[Herramientas de testing, observabilidad y seguridad]] — herramientas SAST, DAST y SCA que ejecuta este análisis.
