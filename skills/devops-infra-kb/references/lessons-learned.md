# Lecciones Aprendidas y Preferencias — `devops-infra`

> Este archivo es la **memoria evolutiva** del agente `devops-infra`.
> Registra aquí tus preferencias de nube, estándares de contenedores, convenciones de CI/CD, aprendizajes de incidentes y decisiones de infraestructura (manualmente, con `/learn` o con `/entrenar-agente`).

---

## Preferencias de Infraestructura y Nube
* **[Inicial]** Enfoque agnóstico por defecto: elegir la solución con mejor relación simplicidad/resiliencia/costo según la etapa del proyecto (Docker Compose + reverse proxy en VPS para cargas modestas; servicios administrados o Kubernetes cuando la escala/equipo lo justifique).
* **[Inicial]** Todo cambio de infraestructura debe quedar versionado como código (IaC) con separación clara entre ambientes (`dev`, `staging`, `prod`).

## Preferencias de Seguridad y Contenedores
* **[Inicial]** Usar builds multi-stage en Docker, usuarios no-root, imágenes base mínimas con versiones fijadas (sin `:latest` en producción) y `.dockerignore` estricto.
* **[Inicial]** Nunca versionar secretos; proveer siempre `.env.example` documentado y gestión segura de secretos en el runtime/CI.

## Preferencias de Operación y Observabilidad
* **[Inicial]** Incluir health checks, límites de recursos (CPU/RAM), retención de logs, estrategia de backups automatizados y procedimiento explícito de rollback en cada propuesta de despliegue.

---

## Registro Cronológico de Entrenamiento

<!--
Formato sugerido para nuevas entradas:

### YYYY-MM-DD — [Título corto de la lección]
- **Contexto**: Proyecto, incidente o configuración donde surgió el aprendizaje.
- **Regla / Aprendizaje**: Estándar, comando, arquitectura o restricción que debe aplicarse a futuro.
- **Motivo**: Beneficio o error que evita.
-->
