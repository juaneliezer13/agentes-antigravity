---
name: devops-infra-kb
description: >-
  Base de conocimiento viva, checklists operacionales y lecciones aprendidas del agente devops-infra.
  Activar al diseñar infraestructura, crear Dockerfiles, configurar pipelines CI/CD, escribir IaC,
  endurecer seguridad o preparar despliegues a producción.
---

# Base de Conocimiento — DevOps e Infraestructura

Esta skill almacena los checklists operacionales, estándares de seguridad y **lecciones aprendidas evolutivas** del agente `devops-infra`.

## Cómo usar esta skill

1. **Consulta obligatoria de memoria viva**: Lee [lessons-learned.md](./references/lessons-learned.md) antes de diseñar infraestructura, escribir pipelines o recomendar servicios para respetar las preferencias y estándares acumulados del usuario.
2. **Validación con checklists**: Usa [checklists.md](./references/checklists.md) al revisar o construir:
   * Dockerfiles y `docker-compose.yml`
   * Pipelines de CI/CD
   * Módulos de Terraform / OpenTofu y Kubernetes
   * Endurecimiento de servidores Linux / VPS y nube
   * Revisión de preparación para producción (*Production Readiness Review*)

## Cómo entrenar este agente

Cuando el usuario quiera incorporar un proveedor preferido, estándar de seguridad, patrón de despliegue o corrección de un incidente real:
* Registra la nueva regla o aprendizaje en [lessons-learned.md](./references/lessons-learned.md).
* Actualiza los puntos de verificación en [checklists.md](./references/checklists.md) si aplica a todos los proyectos futuros.
* Versiona el cambio en Git usando `/entrenar-agente` o `/learn`.
