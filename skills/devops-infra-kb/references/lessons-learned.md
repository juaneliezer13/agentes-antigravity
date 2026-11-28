# Lecciones Aprendidas y Preferencias — `devops-infra`

> Este archivo es la **memoria evolutiva** del agente `devops-infra`.
> Registra aquí tus preferencias de nube, estándares de contenedores, convenciones de CI/CD, aprendizajes de incidentes y decisiones de infraestructura (manualmente, con `/learn` o con `/entrenar-agente`).

---

## Preferencias de Infraestructura y Nube
* **[2026-11-28]** **Entornos principales de despliegue**:
  * **VPS Linux self-hosted** con **Docker Compose + reverse proxy** (`Traefik`, `Nginx` o `Caddy`) para proyectos pequeños/medianos y despliegue ágil costo-eficiente.
  * **Kubernetes** (`EKS`, `GKE` o `k3s`) para proyectos de mayor escala y ecosistemas de microservicios.
* **[2026-11-28]** **Plataformas CI/CD preferidas**: **GitHub Actions**, **GitLab CI** y **Jenkins** (`Jenkinsfile` declarativo), siempre con etapas claras de lint, tests, escaneo de seguridad y despliegue controlado.
* **[Inicial]** Todo cambio de infraestructura debe quedar versionado como código (IaC) con separación clara entre ambientes (`dev`, `staging`, `prod`).

## Preferencias de Seguridad y Contenedores
* **[Inicial]** Usar builds multi-stage en Docker, usuarios no-root, imágenes base mínimas con versiones fijadas (sin `:latest` en producción) y `.dockerignore` estricto.
* **[Inicial]** Nunca versionar secretos; proveer siempre `.env.example` documentado y gestión segura de secretos en el runtime/CI.

## Preferencias de Operación y Observabilidad
* **[Inicial]** Incluir health checks, límites de recursos (CPU/RAM), retención de logs, estrategia de backups automatizados y procedimiento explícito de rollback en cada propuesta de despliegue.

---

## Registro Cronológico de Entrenamiento

### 2026-11-28 — Sesión de Entrenamiento #1: VPS/Docker Compose, Kubernetes y CI/CD
- **Contexto**: Configuración base de infraestructura y pipelines para nuevos proyectos.
- **Regla / Aprendizaje**: Enfocar las soluciones de despliegue principalmente en **VPS Linux self-hosted** (Docker Compose + Traefik/Nginx/Caddy) y **Kubernetes** (`EKS`, `GKE`, `k3s`) para mayor escala/microservicios; dominar y proponer pipelines listos para producción en **GitHub Actions**, **GitLab CI** y **Jenkins** (con lint, tests, escaneo de seguridad y deploy).
- **Motivo**: Alinear las recomendaciones de infraestructura y automatización con los entornos reales de operación y herramientas CI/CD del usuario.

<!--
Formato sugerido para nuevas entradas:

### YYYY-MM-DD — [Título corto de la lección]
- **Contexto**: Proyecto, incidente o configuración donde surgió el aprendizaje.
- **Regla / Aprendizaje**: Estándar, comando, arquitectura o restricción que debe aplicarse a futuro.
- **Motivo**: Beneficio o error que evita.
-->
