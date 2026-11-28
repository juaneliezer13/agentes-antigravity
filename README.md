# Agentes Globales de Antigravity

Repositorio central portable y versionado con tu equipo completo de **6 agentes expertos** basados en un **flujo de trabajo continuo Scrum**, listo para reutilizar globalmente en **cualquier proyecto y cualquier computador** (Linux, macOS o Windows):

1. **`product-owner`** — Requerimientos del cliente, reglas de negocio, PRDs/historias con criterios de aceptación, priorización del backlog (`RICE/MoSCoW`) y **Review en Testing** antes de autorizar Producción. *(No escribe código ni toca infraestructura).*
2. **`experto-ui-ux`** *(Opcional)* — Traduce requerimientos y prototipos (Figma/imágenes) en flujos de usuario, pantallas, componentes, estados visuales y guía de estilos para `frontend-developer`. *(No escribe backend, BD ni despliegue).*
3. **`arquitecto-software`** *(Opcional)* — Diseña esquemas de BD, contratos de API, estructura de carpetas, patrones y seguridad adaptándose al stack activo; solo interviene en versionado ante *breaking changes* o dependencias estrictas de despliegue. *(No lleva matriz de releases ni programa lógica diaria).*
4. **`backend-developer`** — Implementa lógica de negocio, endpoints REST, modelos, validaciones y migraciones siguiendo al Arquitecto y al PO; documenta cambios importantes en formato de Release Notes. *(No toca infraestructura ni rediseña arquitectura).*
5. **`frontend-developer`** — Implementa vistas, formularios, componentes, estado y consumo de APIs siguiendo al Experto en UI/UX y al Arquitecto; documenta cambios importantes en formato de Release Notes (`Frontend`). *(No toca backend ni infraestructura/Jenkins).*
6. **`devops-infra`** — Cierre técnico de cada tarea: mantiene `Dockerfile`, `docker-compose.yml`, `Jenkinsfile` y `.env.example`, gestiona GitHub -> Jenkins hacia Testing y (tras Review del PO) Producción, administra `docs/RELEASES.csv` y publica Release Notes oficiales en Notion/`CHANGELOG.md` en releases importantes.

---

## Instalación y Migración a Otro Computador

Este repositorio no contiene rutas fijas de usuario ni secretos. Para replicar exactamente todo tu flujo de trabajo en un computador nuevo:

### Linux / macOS
```bash
git clone git@github.com:juaneliezer13/agentes-antigravity.git
cd agentes-antigravity
./install.sh
```

### Windows (PowerShell)
```powershell
git clone git@github.com:juaneliezer13/agentes-antigravity.git
cd agentes-antigravity
.\install.ps1
```

### Actualizar en cualquier equipo después de entrenar tus agentes
```bash
cd agentes-antigravity
git pull
./install.sh   # solo necesario si agregaste un agente o skill completamente nuevo
```

### Desinstalar enlaces
```bash
./install.sh --uninstall        # Linux / macOS
.\install.ps1 -Uninstall        # Windows
```

---

## Flujo de Trabajo Continuo por Tarea o Requerimiento

```text
1. [product-owner]          Definición, reglas de negocio, historias/PRD y priorización
          │
          ▼
2. [experto-ui-ux]          (Opcional: omitir en tareas solo de backend o bugs menores)
          │
          ▼
3. [arquitecto-software]    (Opcional: omitir si no hay cambios estructurales o de BD)
          │
          ▼
4. [backend-developer]  +  [frontend-developer]   Implementación + entradas Release Notes
          │
          ▼
5. [devops-infra]           Dockerfile/Compose/Jenkins/.env.example -> GitHub/Jenkins -> Testing
          │                 + actualiza docs/RELEASES.csv (vX.Y.Z [TEST])
          ▼
↻  [product-owner]          Review en Testing contra criterios de aceptación
          │
          ▼ (Aprobado)
6. [devops-infra]           Promoción a Producción + docs/RELEASES.csv (vX.Y.Z [PROD])
                            + publicación oficial Release Notes (Notion/CHANGELOG) en releases importantes
```

---

## Estructura del Repositorio

```text
agentes-antigravity/
├── README.md
├── install.sh                       # Instalador portable Linux / macOS
├── install.ps1                      # Instalador portable Windows (PowerShell)
├── agents/
│   ├── product-owner/agent.md
│   ├── experto-ui-ux/agent.md
│   ├── arquitecto-software/agent.md
│   ├── backend-developer/agent.md
│   ├── frontend-developer/agent.md
│   └── devops-infra/agent.md
└── skills/
    ├── product-owner-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, templates.md}
    ├── experto-ui-ux-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, templates.md}
    ├── arquitecto-software-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, templates.md}
    ├── backend-developer-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, checklists.md}
    ├── frontend-developer-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, checklists.md}
    ├── devops-infra-kb/
    │   ├── SKILL.md
    │   └── references/{lessons-learned.md, checklists.md}
    └── entrenar-agente/
        └── SKILL.md
```

---

## Modelos recomendados y uso en CLI (`agy`)

| Agente | En `agent.md` | Uso interactivo recomendado | Alternativas según tarea |
| :--- | :--- | :--- | :--- |
| **`product-owner`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Gemini 4 Neon (Medium)** para refinamientos rápidos y Review en Testing |
| **`experto-ui-ux`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Claude Sonnet 5.5 (High)** para análisis de referencias visuales/Figma y sistemas de componentes |
| **`arquitecto-software`** | `model: pro` | **Gemini 4 Neon (High)** o **Claude Opus 5.5 (High)** | **Gemini 4 Neon (XHigh)** para arquitecturas distribuidas complejas |
| **`backend-developer`** | `model: pro` | **Orchestrator (Neon)** *(planea con Neon, implementa con Hydrogen)* | **Gemini 4 Neon (High)** / **Claude Sonnet 5.5 (High)** para lógica compleja o migraciones delicadas |
| **`frontend-developer`** | `model: pro` | **Orchestrator (Neon)** *(planea con Neon, implementa con Hydrogen)* | **Claude Sonnet 5.5 (High)** / **Gemini 4 Neon (High)** para flujos complejos de UI y estado |
| **`devops-infra`** | `model: pro` | **Orchestrator (Neon)** | **Gemini 4 Neon (High)** para debugging complejo de Jenkins/Docker/K8s |

```bash
agy --agent product-owner --model gemini-4-neon-high
agy --agent experto-ui-ux --model gemini-4-neon-high
agy --agent arquitecto-software --model gemini-4-neon-high
agy --agent backend-developer --model "Orchestrator (Neon)"
agy --agent frontend-developer --model "Orchestrator (Neon)"
agy --agent devops-infra --model "Orchestrator (Neon)"
```

---

## Entrenamiento continuo y sincronización

* **Skill dedicada**: `/entrenar-agente <nombre-agente> <nueva regla o preferencia>` (actualiza la memoria viva y crea commit automático en Git).
* **Comando nativo**: `/learn` al final de cualquier sesión donde hayas corregido algo reusable.
* **Sincronizar entre computadores**: `git push` tras entrenar tus agentes y `git pull` en tus otros equipos.
