---
name: arquitecto-software-kb
description: >-
  Base de conocimiento viva, plantillas y lecciones aprendidas del agente arquitecto-software.
  Activar al diseñar arquitecturas, redactar ADRs, especificar requerimientos, crear diagramas C4
  o planificar proyectos con Scrum y metodologías ágiles.
---

# Base de Conocimiento — Arquitecto de Software & Líder Ágil

Esta skill almacena las plantillas estándar, criterios de evaluación y **lecciones aprendidas evolutivas** del agente `arquitecto-software`.

## Cómo usar esta skill

1. **Consulta obligatoria de memoria viva**: Lee [lessons-learned.md](./references/lessons-learned.md) antes de proponer una arquitectura o planificar un proyecto para aplicar las preferencias acumuladas del usuario.
2. **Plantillas estandarizadas**: Usa [templates.md](./references/templates.md) cuando generes:
   * ADRs (Architecture Decision Records)
   * Documentos de Arquitectura / Diagramas C4 en Mermaid
   * Especificaciones de Requerimientos (RF y RNF)
   * Épicas, Historias de Usuario (INVEST + Gherkin) y Planes de Sprint
3. **Sincronización opcional con Notion**: Si el usuario solicita subir un ADR, spec o backlog a Notion, conserva primero la estructura limpia en Markdown y luego sincronízala usando el plugin de Notion.

## Cómo entrenar este agente

Cuando el usuario quiera enseñar una nueva preferencia, patrón, restricción o corrección a `arquitecto-software`:
* Agrega o actualiza la entrada correspondiente en [lessons-learned.md](./references/lessons-learned.md) con fecha, contexto y regla accionable.
* Si es una nueva plantilla o mejora de formato, actualízala en [templates.md](./references/templates.md).
* Registra el cambio en Git usando la skill `/entrenar-agente` o el flujo de `/learn`.
