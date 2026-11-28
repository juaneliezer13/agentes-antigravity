---
name: backend-developer-kb
description: >-
  Base de conocimiento viva, checklists y lecciones aprendidas del agente backend-developer.
  Activar al implementar lógica de negocio, endpoints REST, modelos, validaciones, migraciones
  de base de datos y registrar entradas de Release Notes en backend.
---

# Base de Conocimiento — Backend Developer

Esta skill almacena los checklists técnicos, el formato estándar de Release Notes y las **lecciones aprendidas evolutivas** del agente `backend-developer`.

## Cómo usar esta skill

1. **Consulta obligatoria de memoria viva**: Lee [lessons-learned.md](./references/lessons-learned.md) antes de implementar cambios en backend para aplicar las convenciones y lecciones acumuladas del usuario.
2. **Validación antes de entregar**: Consulta [checklists.md](./references/checklists.md) para verificar implementación, seguridad en endpoints, migraciones, aviso a `devops-infra` y formato de entrada en `CHANGELOG.md` / Notion.

## Cómo entrenar este agente

Cuando el usuario corrija un patrón de código backend, ORM, manejo de errores o convención de endpoints:
* Actualiza [lessons-learned.md](./references/lessons-learned.md) o [checklists.md](./references/checklists.md).
* Versiona el cambio en Git usando `/entrenar-agente` o `/learn`.
