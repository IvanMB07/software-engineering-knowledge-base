# Informe de auditoría — Bloques 5-11 SEKB

**Fecha de actualización:** 2026-12-12  
**Rama:** `audit/bloques-05-11-integridad`  
**Commit auditado:** `7c30b90a9267744cf2c7785191e8cf21f4060b06`  
**Workflow:** `48983439190` — [GitHub Actions](https://github.com/IvanMB07/software-engineering-knowledge-base/actions/runs/48983439190)  
**Estado de esta revisión:** validación estructural superada; revisión semántica y editorial pendiente.

---

## 1. Resultado comprobado

La última ejecución de GitHub Actions terminó en **SUCCESS** sobre el commit indicado.

Evidencia de los logs:

- `PASS: SEKB repository consistency checks`
- `Notas: 246` procesadas por `07-auditoria/audit.ps1`.
- `Diagramas Mermaid revisados: 39`.
- `Todas las notas pasan validacion basica`.

La validación de consistencia incluye el recorrido global de wikilinks del vault, resolución de nombres, títulos y aliases, comprobación de codificación UTF-8/BOM y comprobación de ámbitos frente al vocabulario controlado. El resultado fue cero incidencias en esas comprobaciones.

## 2. Correcciones realizadas durante la revisión

- Se corrigieron los 30 hallazgos de codificación reportados por el nuevo control, incluidos mojibake y BOM UTF-8.
- Se corrigieron los 19 ámbitos que no coincidían con el vocabulario controlado.
- Se incorporó `tecnologias` al vocabulario controlado, al ser un ámbito utilizado por notas de tecnología y mapas.
- Se corrigieron aliases y wikilinks que impedían resolver referencias a fuentes.
- Se consolidaron dos pares de registros duplicados de fuentes:
  - Terraform: se mantuvo `Terraform Documentation.md` y se trasladaron aliases desde la ficha duplicada.
  - AWS Well-Architected Reliability Pillar: se mantuvo la ficha con resumen y límites documentados, trasladando aliases desde la ficha duplicada.
- Se restauraron textos afectados por mojibake en notas de configuración e infraestructura como código.
- Se mejoró `Validate-Repository.ps1` para comprobar el grafo completo, codificación y ámbitos controlados.

## 3. Alcance y límites de la validación

| Comprobación | Resultado | Alcance real |
|---|---|---|
| GitHub Actions | PASS | Workflow completo sobre el commit auditado |
| Auditoría PowerShell | PASS | 246 notas procesadas; validación básica |
| Mermaid | PASS | 39 bloques revisados mediante comprobaciones estáticas |
| Wikilinks | PASS | No se detectaron enlaces rotos ni ambiguos en el recorrido global |
| Codificación | PASS | Sin BOM UTF-8 ni patrones de mojibake detectados |
| Ámbitos | PASS | Valores contrastados con el vocabulario controlado |
| Tipos y estados | PASS | Comprobación estructural de la auditoría PowerShell |
| YAML completo | No verificado mediante parser YAML independiente | La comprobación actual no equivale a validar toda la gramática YAML |
| Exactitud técnica de cada nota | Pendiente | Requiere revisión editorial y contraste de fuentes |
| Validez y vigencia de todas las fuentes | Pendiente | No se considera validada una fuente solo por tener una ficha y una URL |

Los registros de fuente incorporados o modificados permanecen en estado `draft` cuando no se ha completado una revisión documental suficiente. Las fichas de identificación no se presentan como evidencia técnica exhaustiva.

## 4. Estado de las fases

- **Fase 1 — Integridad estructural y documental básica:** comprobaciones automatizadas superadas. La revisión de fuentes y metadatos bibliográficos debe completarse antes de cerrar formalmente la fase.
- **Fase 2 — Integridad semántica del grafo global:** pendiente. El test confirma resolución sintáctica, no que cada relación represente una conexión conceptual correcta.
- **Fase 3 — Revisión técnica y editorial nota a nota:** pendiente.
- **Fase 4 — Auditoría final:** pendiente.

## 5. Estado de Git

- La rama de auditoría continúa separada de `main`.
- No se ha realizado merge ni se ha modificado `main`.
- La comparación actual indica que la rama está divergida y que `main` contiene un commit que todavía no está en esta rama. Antes de abrir un PR habrá que revisar esa divergencia y decidir cómo integrar el cambio de `main`.
- No se abre un PR en este punto porque la fase 1 aún tiene comprobaciones documentales pendientes.

## 6. Próximas acciones

1. Terminar la revisión de las fichas de fuentes: duplicados, autores, títulos, URLs, fechas, versiones y calidad de la descripción.
2. Contrastar las fuentes usadas por los bloques 5-11 y retirar o corregir referencias que no respalden las afirmaciones asociadas.
3. Revisar la integridad semántica de los enlaces y mapas.
4. Completar la revisión técnica y editorial de las notas.
5. Actualizar el informe con resultados verificables y repetir el workflow completo.
6. Cerrar formalmente la fase 1 y preparar un PR cuando el estado de la rama frente a `main` esté reconciliado.

---

**Conclusión:** las comprobaciones estructurales automatizadas están superadas en el commit auditado. Esto no equivale todavía a una aprobación editorial o técnica de todo el contenido de los bloques 5-11.
