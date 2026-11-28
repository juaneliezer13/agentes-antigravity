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

## Flujo Scrum Continuo, Matriz de Releases y Release Notes
* **[2026-11-28]** **Cierre técnico por tarea**: Revisar siempre si los desarrolladores añadieron dependencias o variables nuevas y mantener al día `Dockerfile`, `docker-compose.yml`, `Jenkinsfile` y `.env.example`.
* **[2026-11-28]** **Flujo GitHub -> Jenkins -> Testing -> Review PO -> Producción**: Desplegar siempre primero a Testing y promover a Producción únicamente tras la aprobación explícita del `product-owner`.
* **[2026-11-28]** **Dueño exclusivo de `docs/RELEASES.csv`**: Crear la matriz con encabezado `Servicio/Repositorio,YYYY-MM-DD` si no existe, y tras cada despliegue exitoso registrar `vX.Y.Z [TEST]` o `vX.Y.Z [PROD]` en la fila del servicio (`Base de Datos`, microservicios, `Frontend`) y columna de fecha.
* **[2026-11-28]** **Release Notes oficiales**: Consolidar `## [Unreleased]` de `CHANGELOG.md` y publicar en Notion (vía MCP si está disponible) únicamente cuando se corte un release importante.

---

## Registro Cronológico de Entrenamiento

### 2026-11-28 — Flujo Scrum Continuo, Matriz de Releases (`docs/RELEASES.csv`) y Release Notes
- **Contexto**: Estandarización del equipo de 6 agentes con despliegue GitHub -> Jenkins -> Testing -> Review PO -> Producción.
- **Regla / Aprendizaje**: Mantener sincronizados `Dockerfile`, `docker-compose.yml`, `Jenkinsfile` y `.env.example`; administrar `docs/RELEASES.csv` con formato `Servicio/Repositorio,YYYY-MM-DD` y tags `vX.Y.Z [TEST]`/`[PROD]`; y coordinar la publicación oficial de Release Notes en Notion / `CHANGELOG.md` solo en releases importantes.
- **Motivo**: Centralizar el control de despliegues, asegurar trazabilidad exacta por servicio/fecha y evitar liberar a producción sin validación funcional del PO.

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
