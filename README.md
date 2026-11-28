# Agentes Globales de Antigravity

Repositorio versionado con tu equipo de **tres agentes expertos** disponibles globalmente en **cualquier proyecto** de este computador:

1. **`product-owner`** — Estrategia de producto, PRDs/Product Briefs, defensa estricta del MVP (`In Scope / Out of Scope`), priorización (`RICE / MoSCoW`), historias INVEST + Gherkin con alto detalle en reglas de negocio y casos borde, y roadmaps por OKRs/KPIs.
2. **`arquitecto-software`** — Arquitectura de software escalable (Hexagonal, DDD, Casos de Uso, Repositories, Microservicios), stack TS/Node.js + Python + PostgreSQL, ADRs, diagramas C4/Mermaid, Scrum técnico y pensamiento crítico.
3. **`devops-infra`** — DevOps, SRE e Infraestructura (VPS Linux/Docker Compose + Traefik/Nginx/Caddy, Kubernetes EKS/GKE/k3s, CI/CD en GitHub Actions / GitLab CI / Jenkins, IaC, DevSecOps y observabilidad).

---

## Flujo de Colaboración del Equipo

```text
[product-owner]  --->  [arquitecto-software]  --->  [devops-infra]
Qué / Por qué          Cómo técnico                 Entrega y operación
PRD, MVP, Backlog,     Hexagonal/DDD, ADRs,         Docker/VPS, K8s,
Reglas de negocio,     C4, Microservicios,          CI/CD, Seguridad,
OKRs/KPIs              Plan técnico de sprint       Observabilidad y Rollback
```

---

## Estructura del Repositorio

```text
/home/juan/Proyectos/agentes-antigravity/
├── README.md
├── agents/
│   ├── product-owner/
│   │   └── agent.md
│   ├── arquitecto-software/
│   │   └── agent.md
│   └── devops-infra/
│       └── agent.md
└── skills/
    ├── product-owner-kb/
    │   ├── SKILL.md
    │   └── references/
    │       ├── lessons-learned.md   # Memoria viva del Product Owner
    │       └── templates.md         # PRD, RICE/MoSCoW, Historias, Roadmap OKRs
    ├── arquitecto-software-kb/
    │   ├── SKILL.md
    │   └── references/
    │       ├── lessons-learned.md   # Memoria viva del Arquitecto
    │       └── templates.md         # ADRs, C4, Historias, Sprint, Hexagonal/DDD
    ├── devops-infra-kb/
    │   ├── SKILL.md
    │   └── references/
    │       ├── lessons-learned.md   # Memoria viva de DevOps
    │       └── checklists.md        # Docker, CI/CD, IaC, Production Readiness
    └── entrenar-agente/
        └── SKILL.md                 # Skill /entrenar-agente para entrenamiento continuo
```

Todos los agentes y skills están enlazados simbólicamente en `~/.gemini/config/agents/` y `~/.gemini/config/skills/`, por lo que Antigravity los descubre automáticamente en **Antigravity App**, **Antigravity CLI (`agy`)** y **extensiones de IDE**.

---

## Cómo usarlos en cualquier proyecto nuevo

### 1. En Antigravity CLI (`agy`)
* **Cambiar de agente dentro de una sesión**: escribe `/agents`, selecciona el agente y presiona `Enter`.
* **Iniciar directamente con el agente y su modelo recomendado**:

```bash
# Product Owner (estrategia, PRD, MVP, backlog RICE/MoSCoW, reglas de negocio y OKRs)
agy --agent product-owner --model gemini-4-neon-high

# Arquitecto de Software (diseño Hexagonal/DDD/Microservicios, ADRs, C4, Scrum técnico)
agy --agent arquitecto-software --model gemini-4-neon-high

# DevOps e Infraestructura (VPS/Docker Compose, Kubernetes, GitHub Actions/GitLab CI/Jenkins)
agy --agent devops-infra --model "Orchestrator (Neon)"
```

### 2. En Antigravity App / IDE (o coordinados como subagentes)
En cualquier conversación puedes coordinarlos en secuencia o en paralelo:
> *"Primero usa a `product-owner` para redactar el PRD con In Scope/Out of Scope y las historias prioritarias del MVP en `docs/product/`; luego pasa ese resultado a `arquitecto-software` para diseñar la arquitectura Hexagonal/DDD y los ADRs; y a `devops-infra` para preparar Docker Compose, CI/CD y plan de despliegue."*

---

## Modelos recomendados por agente

| Agente | En `agent.md` (subagente) | Uso interactivo recomendado | Alternativas según tarea |
| :--- | :--- | :--- | :--- |
| **`product-owner`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Gemini 4 Neon (Medium)** para refinamientos rápidos de historias y criterios Gherkin |
| **`arquitecto-software`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Gemini 4 Neon (XHigh)** para sistemas distribuidos críticos; **Orchestrator (Neon)** al pasar de diseño a código |
| **`devops-infra`** | `model: pro` | **Orchestrator (Neon)** *(planea con Neon y ejecuta con Hydrogen)* | **Gemini 4 Neon (High)** / **Claude Sonnet 5.5 (High)** para debugging complejo de redes/K8s/Terraform; **Gemini 4 Hydrogen (High)** para tareas rutinarias |

---

## Cómo entrenarlos constantemente

1. **Con la skill `/entrenar-agente`**:
   ```text
   /entrenar-agente product-owner En todo PRD exige sección de riesgos legales/privacidad cuando haya datos personales.
   ```
   ```text
   /entrenar-agente arquitecto-software En NestJS aplica siempre validación estricta con class-validator y DTOs inmutables.
   ```
   ```text
   /entrenar-agente devops-infra En Jenkins usa siempre agentes Docker efímeros con caché de dependencias.
   ```
2. **Con el comando nativo `/learn` de Antigravity**: analiza correcciones de una sesión y propone actualizaciones persistentes.
3. **Historial y respaldo con Git**: revisa con `git log --oneline` y revierte cualquier cambio si deja de aplicar.
