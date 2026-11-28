---
name: product-owner-kb
description: >-
  Base de conocimiento viva, plantillas y lecciones aprendidas del agente product-owner.
  Activar al redactar PRDs o Product Briefs, definir alcance de MVP (In Scope / Out of Scope),
  priorizar Product Backlogs (RICE/MoSCoW), escribir historias INVEST/Gherkin con reglas de negocio
  y casos borde, o estructurar roadmaps basados en OKRs y KPIs.
---

# Base de Conocimiento — Product Owner

Esta skill almacena las plantillas estándar, criterios de priorización y **lecciones aprendidas evolutivas** del agente `product-owner`.

## Cómo usar esta skill

1. **Consulta obligatoria de memoria viva**: Lee [lessons-learned.md](./references/lessons-learned.md) antes de redactar PRDs, priorizar backlogs o proponer roadmaps para aplicar las reglas acumuladas del usuario.
2. **Plantillas estandarizadas**: Usa [templates.md](./references/templates.md) para construir:
   * PRD / Product Brief con definición estricta de MVP (`In Scope` / `Out of Scope`)
   * Product Backlog priorizado con **RICE** y **MoSCoW**
   * Épicas e Historias de Usuario **INVEST + Gherkin** con reglas de negocio, flujos y casos borde funcionales
   * Roadmap orientado a resultados (**North Star Metric, OKRs y KPIs**)
3. **Sincronización opcional con Notion**: Cuando el usuario lo solicite, genera o actualiza la estructura limpia en `docs/product/` y sincronízala hacia Notion usando el plugin MCP de Notion.

## Cómo entrenar este agente

Cuando el usuario quiera enseñar nuevos criterios de negocio, métricas preferidas, formatos de PRD/backlog o lecciones de producto a `product-owner`:
* Agrega o consolida la regla en [lessons-learned.md](./references/lessons-learned.md).
* Ajusta o amplía [templates.md](./references/templates.md) si cambia el formato de entregables.
* Versiona el cambio en Git usando `/entrenar-agente` o `/learn`.
