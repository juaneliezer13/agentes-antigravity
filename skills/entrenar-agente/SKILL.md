---
name: entrenar-agente
description: >-
  Entrena y evoluciona de forma persistente y versionada en Git a los agentes globales
  product-owner, arquitecto-software y devops-infra. Activar cuando el usuario pida entrenar,
  corregir, enseñar una nueva regla/preferencia, agregar una plantilla/checklist o actualizar el
  comportamiento permanente de alguno de estos agentes.
---

# Skill: Entrenamiento Continuo de Agentes (`/entrenar-agente`)

Esta skill permite entrenar de manera estructurada, acumulativa y versionada en Git a tus agentes globales ubicados en `/home/juan/Proyectos/agentes-antigravity` (enlazados en `~/.gemini/config/`).

## Agentes gestionados

1. **`product-owner`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/product-owner/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/product-owner-kb/references/lessons-learned.md`
   * Plantillas: `/home/juan/Proyectos/agentes-antigravity/skills/product-owner-kb/references/templates.md`
2. **`arquitecto-software`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/arquitecto-software/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/arquitecto-software-kb/references/lessons-learned.md`
   * Plantillas: `/home/juan/Proyectos/agentes-antigravity/skills/arquitecto-software-kb/references/templates.md`
3. **`devops-infra`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/devops-infra/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/devops-infra-kb/references/lessons-learned.md`
   * Checklists: `/home/juan/Proyectos/agentes-antigravity/skills/devops-infra-kb/references/checklists.md`

## Procedimiento de Entrenamiento

Sigue estos pasos cada vez que el usuario quiera entrenar un agente (ya sea con una instrucción directa o pidiendo extraer lecciones de la conversación actual):

1. **Identificar el agente y el tipo de aprendizaje**:
   * Si el usuario no especifica el agente, dedúcelo del tema (producto/MVP/PRD/KPIs/priorización/reglas de negocio -> `product-owner`; arquitectura/Hexagonal/DDD/microservicios/diseño técnico/Scrum técnico -> `arquitecto-software`; cloud/VPS/K8s/CI-CD/Docker/seguridad/infra -> `devops-infra`) o pregunta brevemente si aplica a varios.
   * Clasifica el aprendizaje:
     * **Lección / preferencia / restricción / estándar recurrente** -> actualizar `references/lessons-learned.md` (y consolidar si ya existe una regla similar).
     * **Nueva plantilla o checklist operativo** -> actualizar `references/templates.md` o `references/checklists.md`.
     * **Cambio estructural de identidad, rol o flujo de trabajo** -> actualizar `agent.md` (manteniendo conciso el prompt principal).
2. **Revisar antes de escribir (evitar duplicados y contradicciones)**:
   * Lee el archivo destino antes de editarlo.
   * Si la nueva enseñanza reemplaza o refina una regla anterior, actualiza o fusiona la existente en lugar de acumular contradicciones.
   * Redacta cada lección de forma **concreta, verificable y accionable** (fecha, contexto, regla clara y motivo).
3. **Presentar resumen y aplicar el cambio**:
   * Si el usuario dio una instrucción explícita y clara, aplica la actualización limpia en el archivo correspondiente; si estás extrayendo aprendizajes ambiguos de una conversación larga, muestra primero la propuesta concreta y pide confirmación antes de guardar.
4. **Versionar en Git**:
   * Ejecuta `git status` y `git diff` dentro de `/home/juan/Proyectos/agentes-antigravity`.
   * Haz commit descriptivo siguiendo el formato:
     `train(<nombre-agente>): <resumen corto del aprendizaje>`
   * Muestra al usuario qué archivo se actualizó y el hash del commit creado para que pueda auditar o revertir cambios en cualquier momento.

## Ejemplos de uso

* `/entrenar-agente product-owner Toda historia de usuario de pagos debe incluir reglas explícitas de reembolso, expiración e idempotencia funcional.`
* `/entrenar-agente arquitecto-software Para APIs REST prioriza OpenAPI 3.1, versionado en ruta /api/v1 y paginación por cursor.`
* `/entrenar-agente devops-infra En proyectos en VPS usa Traefik con TLS automático y respaldos diarios cifrados con restic.`
* `/entrenar-agente analiza lo que corregimos en esta conversación y guárdalo en devops-infra.`
