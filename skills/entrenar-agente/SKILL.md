---
name: entrenar-agente
description: >-
  Entrena y evoluciona de forma persistente y versionada en Git a los 6 agentes globales
  (product-owner, experto-ui-ux, arquitecto-software, backend-developer, frontend-developer
  y devops-infra). Activar cuando el usuario pida entrenar, corregir, enseñar una nueva
  regla/preferencia, agregar una plantilla/checklist o actualizar el comportamiento permanente
  de alguno de estos agentes.
---

# Skill: Entrenamiento Continuo de Agentes (`/entrenar-agente`)

Esta skill permite entrenar de manera estructurada, acumulativa y versionada en Git a tus 6 agentes globales ubicados en `/home/juan/Proyectos/agentes-antigravity` (enlazados en `~/.gemini/config/`).

## Agentes gestionados

1. **`product-owner`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/product-owner/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/product-owner-kb/references/lessons-learned.md`
   * Plantillas: `/home/juan/Proyectos/agentes-antigravity/skills/product-owner-kb/references/templates.md`
2. **`experto-ui-ux`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/experto-ui-ux/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/experto-ui-ux-kb/references/lessons-learned.md`
   * Plantillas: `/home/juan/Proyectos/agentes-antigravity/skills/experto-ui-ux-kb/references/templates.md`
3. **`arquitecto-software`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/arquitecto-software/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/arquitecto-software-kb/references/lessons-learned.md`
   * Plantillas: `/home/juan/Proyectos/agentes-antigravity/skills/arquitecto-software-kb/references/templates.md`
4. **`backend-developer`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/backend-developer/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/backend-developer-kb/references/lessons-learned.md`
   * Checklists: `/home/juan/Proyectos/agentes-antigravity/skills/backend-developer-kb/references/checklists.md`
5. **`frontend-developer`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/frontend-developer/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/frontend-developer-kb/references/lessons-learned.md`
   * Checklists: `/home/juan/Proyectos/agentes-antigravity/skills/frontend-developer-kb/references/checklists.md`
6. **`devops-infra`**
   * Definición principal: `/home/juan/Proyectos/agentes-antigravity/agents/devops-infra/agent.md`
   * Memoria viva (lecciones): `/home/juan/Proyectos/agentes-antigravity/skills/devops-infra-kb/references/lessons-learned.md`
   * Checklists: `/home/juan/Proyectos/agentes-antigravity/skills/devops-infra-kb/references/checklists.md`

## Procedimiento de Entrenamiento

Sigue estos pasos cada vez que el usuario quiera entrenar un agente (ya sea con una instrucción directa o pidiendo extraer lecciones de la conversación actual):

1. **Identificar el agente y el tipo de aprendizaje**:
   * Si el usuario no especifica el agente, dedúcelo del tema:
     * Producto, MVP, PRD, KPIs, priorización, reglas de negocio, Review en Testing -> `product-owner`
     * Figma, flujos de usuario, pantallas, componentes visuales, estados UI, estilos -> `experto-ui-ux`
     * Arquitectura, Hexagonal/DDD, microservicios, esquemas BD, contratos API, seguridad, breaking changes -> `arquitecto-software`
     * Endpoints REST, lógica de negocio servidor, modelos, validaciones, migraciones -> `backend-developer`
     * Vistas, formularios, componentes UI, estado cliente, consumo de APIs -> `frontend-developer`
     * Docker, Jenkins, GitHub, VPS, Kubernetes, despliegue Testing/Prod, `docs/RELEASES.csv`, publicación de Release Notes -> `devops-infra`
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
* `/entrenar-agente experto-ui-ux En formularios largos divide siempre en pasos con indicador de progreso y guardado de borrador.`
* `/entrenar-agente arquitecto-software Para APIs REST prioriza OpenAPI 3.1, versionado en ruta /api/v1 y paginación por cursor.`
* `/entrenar-agente backend-developer Usa transacciones explícitas en PostgreSQL para toda operación que actualice saldos o estados críticos.`
* `/entrenar-agente frontend-developer Utiliza React Hook Form + Zod en formularios de proyectos Next.js/React.`
* `/entrenar-agente devops-infra En Jenkins usa siempre agentes Docker efímeros con caché de dependencias.`
