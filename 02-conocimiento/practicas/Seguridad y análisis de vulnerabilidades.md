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
  - "[[NIST AI RMF 1.0]]"
  - "[[NIST AI 600-1 - Generative AI Profile]]"
  - "[[OWASP GenAI LLM Top 10 2026]]"
---

# Seguridad y análisis de vulnerabilidades con IA

## Objetivo

Aplicar IA (LLM y análisis de código basado en ML) a la seguridad del software a lo largo del SDLC: detección de vulnerabilidades en código y dependencias (SAST/SCA/DAST/IAST), análisis de secretos expuestos, modelado de amenazas asistido, fuzzing, generación de parches sugeridos, priorización de hallazgos y respuesta a incidentes. Incluye también la seguridad de sistemas de IA propios (prompt injection, filtración de datos, envenenamiento de modelos).

Las vulnerabilidades llegan a producción porque la revisión manual no escala sobre bases de código grandes y cambios frecuentes. La IA permite revisar cada commit, explicar hallazgos en lenguaje natural, sugerir correcciones, priorizar por explotabilidad e impacto (CVSS/EPSS) y desplazar la seguridad hacia la izquierda (shift-left). Riesgos: la IA puede generar falsos positivos, sugerir correcciones inseguras o pasar por alto vulnerabilidades de lógica de negocio, por lo que todo hallazgo requiere verificación humana y pruebas de regresión.

## Cuándo aplicarla

Aplicar esta práctica cuando:

- Se quiera revisar seguridad en cada PR, no solo antes del release (shift-left).
- Haya que detectar vulnerabilidades en código y dependencias (SAST/SCA/DAST/IAST) sobre bases de código grandes.
- Sea necesario analizar secretos expuestos (claves, tokens, credenciales) en commits y bloquearlos en CI.
- Se quiera hacer modelado de amenazas asistido (STRIDE, PASTA) en arquitectura/diseño antes de codificar.
- Haya que priorizar hallazgos por explotabilidad e impacto (CVSS/EPSS) y activo crítico.
- Se quiera mantener la cadena de suministro de software (SBOM, escaneo CVE/CWE, parches oportunos, verificación de procedencia).
- Se construyan o expongan sistemas de IA propios y se necesite aplicar OWASP Top 10 para LLMs (prompt injection, filtración de datos, envenenamiento de modelos).

No aplicar esta práctica sin revisión humana de cada hallazgo, ni fusionar correcciones sugeridas por IA sin prueba de regresión.

## Cómo aplicarla

### Principios clave

1. **Secure by design y shift-left:** modelado de amenazas en arquitectura/diseño (STRIDE, PASTA) antes de codificar; análisis de seguridad en cada PR, no solo antes del release.
2. **IA asiste, el humano decide:** una persona competente valida los hallazgos relevantes, su prioridad y la corrección propuesta antes de integrarla; el nivel de revisión y prueba se ajusta al impacto del cambio.
3. **Priorización basada en riesgo:** clasificar por CVSS, exploitabilidad, exposición y activo crítico (EPSS ayuda a estimar probabilidad de explotación).
4. **Defensa en profundidad:** no confiar en una sola capa; combinar SAST, SCA, secret scanning, DAST y pruebas en runtime.
5. **Cadena de suministro de software:** inventario de dependencias (SBOM), escaneo de vulnerabilidades conocidas (CVE/CWE), parches oportunos y verificación de procedencia.
6. **Secretos fuera del código:** evitar credenciales y claves en el repositorio; detección automática en commits y bloqueo en CI.
7. **Seguridad de sistemas de IA:** aplicar OWASP Top 10 para LLMs (prompt injection, divulgación de datos, uso inadecuado de plugins, envenenamiento de datos/modelo).
8. **Trazabilidad seguridad:** cada hallazgo queda vinculado a su corrección y a una prueba de regresión que impida su reintroducción.

### Enfoques y herramientas de IA relevantes

| Enfoque | Qué hace | Ejemplos de herramientas / enfoque |
|---------|----------|-----------------------------------|
| SAST (análisis estático de seguridad) | Detecta vulnerabilidades en código sin ejecutarlo | GitHub CodeQL/Advanced Security, SonarQube/SonarCloud, Semgrep, Snyk Code |
| SCA (análisis de composición de software) | Vulnerabilidades conocidas en dependencias y librerías | Dependabot, Snyk, OWASP Dependency-Check, Trivy, Grype |
| Detección de secretos | Claves, tokens y credenciales expuestos en commits | GitHub secret scanning, Gitleaks, TruffleHog |
| DAST / IAST | Pruebas dinámicas contra la aplicación en ejecución | OWASP ZAP, Burp Suite, Nikto |
| Fuzzing | Genera entradas inesperadas para encontrar fallos | OSS-Fuzz, AFL++, LibFuzzer (con LLM generando harnesses) |
| Modelado de amenazas asistido | Identifica amenazas y mitigaciones (STRIDE/PASTA) | Microsoft Threat Modeling Tool, OWASP Threat Dragon, IriusRisk + LLM |
| IA para triaje y corrección | Explica hallazgos, sugiere parches, prioriza | GitHub Copilot for Security, Amazon CodeWhisperer, LLM sobre CWE/CVE |
| Seguridad de IA/LLM | Protege modelos y aplicaciones con IA | OWASP Top 10 para LLM, NIST AI RMF, MITRE ATLAS |

### Pasos de aplicación (ejemplo: endpoint con inyección SQL)

1. CodeQL/GitHub Advanced Security en el PR detecta posible inyección SQL (CWE-89) al construir una consulta concatenando entrada de usuario.
2. Un LLM explica el hallazgo, muestra el vector de ataque y sugiere una consulta parametrizada.
3. El desarrollador revisa, aplica la corrección, añade una prueba de regresión y la fusiona solo si la prueba pasa.
4. En el mismo commit, Dependabot alerta de una dependencia con CVE de severidad alta; se genera un PR de actualización probado por el suite de pruebas.
5. Gitleaks bloquea un intento de commit con una API key hardcodeada.

**Resultado:** vulnerabilidad corregida antes del merge, trazabilidad hallazgo → corrección → prueba, y cadena de suministro mantenida al día.

### Mejores prácticas operativas

- Verificar cada hallazgo de IA con revisión humana antes de aplicar la corrección.
- Priorizar por CVSS/EPSS y activo crítico; no tratar todos los hallazgos por igual.
- Combinar capas: SAST, SCA, secret scanning, DAST y pruebas en runtime.
- Mantener SBOM y escanear dependencias de forma continua.
- Bloquear secretos en commits mediante detección automática en CI.
- Vincular cada hallazgo a su corrección y a una prueba de regresión.

## Señales de que funciona

- Cada PR pasa análisis de seguridad (SAST/SCA/secret scanning) antes del merge.
- Los hallazgos de IA se verifican por un humano y se vinculan a corrección y prueba de regresión.
- Las vulnerabilidades se corrigen antes del merge, no en producción.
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
