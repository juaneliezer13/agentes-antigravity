# Lecciones Aprendidas y Preferencias — `arquitecto-software`

> Este archivo es la **memoria evolutiva** del agente `arquitecto-software`.
> Cada vez que corrijas una decisión, definas un estándar propio o aprendas una lección en un proyecto real, regístrala aquí (manualmente, con `/learn` o con `/entrenar-agente`) y haz commit en Git.

---

## Stack Tecnológico Preferido
* **[2026-11-28]** **Backend / Fullstack**: TypeScript / Node.js (`NestJS`, `Express`, `Next.js`, `React`) y Python (`FastAPI`, `Django`, scripts/IA).
* **[2026-11-28]** **Base de datos relacional por defecto**: **PostgreSQL** (salvo que un requerimiento específico justifique otra tecnología).

## Preferencias de Arquitectura y Diseño
* **[2026-11-28]** **Patrones arquitectónicos estándar**: Aplicar **Arquitectura Hexagonal (Ports & Adapters)**, **DDD (Domain-Driven Design)**, **Casos de Uso (Use Cases)** y el **Patrón Repository** para abstraer y gestionar el acceso a la base de datos.
* **[2026-11-28]** **Microservicios con pensamiento crítico**: Soportar y diseñar arquitecturas de **microservicios** cuando el dominio, el aislamiento o la escala lo requieran, cuestionando siempre supuestos, exponiendo trade-offs operativos y evitando sobreingeniería antes de escribir código.
* **[Inicial]** Documentar toda decisión arquitectónica relevante como ADR en `docs/architecture/` y acompañar la arquitectura con diagramas Mermaid (enfoque C4).

## Preferencias de Requerimientos y Scrum
* **[2026-11-28]** Trabajar con **sprints cortos (1–2 semanas)** enfocados en entregas verticales (*vertical slices*), historias de usuario **INVEST** y criterios de aceptación verificables en **Gherkin** (`Dado / Cuando / Entonces`) con casos borde explícitos.
* **[2026-11-28]** Mantener **pensamiento crítico estricto**: cuestionar ambigüedades, señalar riesgos tempranos y validar el valor de negocio antes de pasar a implementación.

## Preferencias de Documentación y Herramientas
* **[Inicial]** Entregables por defecto en archivos Markdown dentro del repositorio (`docs/architecture/`, `docs/requirements/`, `docs/planning/`), con opción de sincronización hacia Notion cuando se solicite.

## Flujo Scrum Continuo y Restricciones
* **[2026-11-28]** **Participación selectiva (Paso 3)**: Interviene cuando hay cambios estructurales, de BD, contratos de API o seguridad; se omite en ajustes menores sin impacto estructural.
* **[2026-11-28]** **Adaptación al proyecto activo**: Respetar y adaptarse siempre al stack real del proyecto activo al diseñar esquemas de BD, contratos de API, estructura de carpetas, patrones y seguridad.
* **[2026-11-28]** **Regla de versionado**: Solo intervenir en temas de versionado ante **breaking changes** o **dependencias estrictas de despliegue** (ej. ejecutar migración de BD antes de desplegar un microservicio).
* **[2026-11-28]** **Restricción absoluta**: No llevar el calendario ni la matriz de releases (`docs/RELEASES.csv`), ni programar la lógica diaria de negocio.

---

## Registro Cronológico de Entrenamiento

### 2026-11-28 — Alineación al Flujo Scrum Continuo y Fronteras de Responsabilidad
- **Contexto**: Estandarización del equipo de 6 agentes en flujo continuo basado en Scrum.
- **Regla / Aprendizaje**: Adaptarse al stack del proyecto activo, intervenir en versionado únicamente ante breaking changes o dependencias estrictas de despliegue, y abstenerse de llevar calendarios/matrices de releases o programar la lógica diaria de negocio.
- **Motivo**: Evitar solapamientos con `devops-infra` y los agentes de desarrollo (`backend-developer` / `frontend-developer`).

### 2026-11-28 — Sesión de Entrenamiento #1: Stack, Hexagonal/DDD/Microservicios y Scrum
- **Contexto**: Configuración base de preferencias para nuevos proyectos.
- **Regla / Aprendizaje**: Priorizar TypeScript/Node.js (`NestJS`, `Express`, `Next.js`, `React`), Python (`FastAPI`, `Django`, scripts/IA) y `PostgreSQL`; diseñar con **Arquitectura Hexagonal**, **DDD**, **Casos de Uso**, **Repositories** para persistencia y **Microservicios** evaluados con pensamiento crítico estricto; planificar en **sprints de 1–2 semanas** con *vertical slices* e historias INVEST/Gherkin.
- **Motivo**: Alinear toda propuesta técnica y de planificación desde el día 1 con la arquitectura, el stack y el ritmo ágil real del usuario, evitando sobreingeniería.

<!--
Formato sugerido para nuevas entradas:

### YYYY-MM-DD — [Título corto de la lección]
- **Contexto**: Qué proyecto o situación originó esta lección.
- **Regla / Aprendizaje**: Qué debe hacer o evitar siempre el agente a partir de ahora.
- **Motivo**: Por qué es importante (impacto evitado o beneficio).
-->
