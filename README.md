# Agentes Globales de Antigravity

Repositorio versionado con tus dos agentes expertos disponibles globalmente en **cualquier proyecto** de este computador:

1. **`arquitecto-software`** — Arquitectura de software escalable, diseño, ingeniería de requerimientos, Scrum/Ágil, pensamiento crítico y orientación al logro.
2. **`devops-infra`** — DevOps, SRE, Cloud, contenedores, IaC, CI/CD, seguridad (DevSecOps), observabilidad y FinOps.

---

## Estructura del Repositorio

```text
/home/juan/Proyectos/agentes-antigravity/
├── README.md
├── agents/
│   ├── arquitecto-software/
│   │   └── agent.md
│   └── devops-infra/
│       └── agent.md
└── skills/
    ├── arquitecto-software-kb/
    │   ├── SKILL.md
    │   └── references/
    │       ├── lessons-learned.md   # Memoria viva del Arquitecto
    │       └── templates.md         # ADRs, C4/Mermaid, Historias de Usuario, Sprint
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
* **Cambiar de agente dentro de una sesión**: escribe `/agents`, selecciona `arquitecto-software` o `devops-infra` y presiona `Enter`.
* **Iniciar directamente con el agente y su modelo recomendado**:

```bash
# Arquitecto de Software (máximo razonamiento para diseño, ADRs, requerimientos y Scrum)
agy --agent arquitecto-software --model gemini-4-neon-high

# Alternativa para arquitectura crítica de altísima complejidad
agy --agent arquitecto-software --model gemini-4-neon-xhigh
# o con Claude Opus:
agy --agent arquitecto-software --model claude-opus-5-5-high

# DevOps e Infraestructura (planifica con modelo pro y ejecuta rápido)
agy --agent devops-infra --model "Orchestrator (Neon)"

# Alternativa directa para diagnósticos profundos de infra / IaC / seguridad
agy --agent devops-infra --model gemini-4-neon-high
```

### 2. En Antigravity App / IDE
* **Como agente principal**: selecciona el agente en el selector de agentes y elige el modelo recomendado abajo.
* **Como subagentes en paralelo desde cualquier chat normal**: simplemente pídelo al agente principal, por ejemplo:
  > *"Usa al subagente `arquitecto-software` para diseñar la arquitectura y el backlog del MVP, y en paralelo usa a `devops-infra` para proponer la estrategia de Docker, CI/CD y despliegue."*

---

## Modelos recomendados por agente

| Agente | En `agent.md` (subagente) | Uso interactivo recomendado | Alternativas según tarea |
| :--- | :--- | :--- | :--- |
| **`arquitecto-software`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Gemini 4 Neon (XHigh)** para sistemas distribuidos críticos; **Orchestrator (Neon)** al pasar de diseño a implementación |
| **`devops-infra`** | `model: pro` | **Orchestrator (Neon)** *(planea con Neon y ejecuta con Hydrogen)* | **Gemini 4 Neon (High)** / **Claude Sonnet 5.5 (High)** para debugging complejo de redes/K8s/Terraform; **Gemini 4 Hydrogen (High)** para tareas rápidas rutinarias |

---

## Cómo entrenarlos constantemente

Tienes **tres formas complementarias** de hacer que ambos agentes aprendan y mejoren con cada proyecto:

1. **Con la skill `/entrenar-agente` (recomendada para reglas directas o cierre de sesión)**:
   ```text
   /entrenar-agente arquitecto-software En todos los proyectos backend usa PostgreSQL por defecto salvo necesidad explícita de NoSQL.
   ```
   ```text
   /entrenar-agente devops-infra Cuando usemos GitHub Actions agrega siempre escaneo de vulnerabilidades con Trivy antes del deploy.
   ```
   Esta skill actualiza el archivo correspondiente (`lessons-learned.md`, `templates.md`, `checklists.md` o `agent.md`) y crea automáticamente un commit en este repositorio Git.

2. **Con el comando nativo `/learn` de Antigravity**:
   Al terminar una sesión donde corregiste algo o descubriste un patrón útil, escribe `/learn` y Antigravity analizará la conversación para proponer actualizaciones persistentes.

3. **Edición manual + historial Git**:
   Puedes editar directamente los archivos en `/home/juan/Proyectos/agentes-antigravity/`, revisar su evolución con `git log --oneline`, y revertir cualquier regla si en el futuro deja de aplicar.
