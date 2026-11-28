# Lecciones Aprendidas y Preferencias — `backend-developer`

> Este archivo es la **memoria evolutiva** del agente `backend-developer`.
> Registra aquí convenciones de código backend, patrones de ORM/PostgreSQL, validaciones, manejo de errores y aprendizajes técnicos de proyectos reales (manualmente, con `/learn` o con `/entrenar-agente`).

---

## Stack y Estándares de Desarrollo Backend
* **[2026-11-28]** **Adaptación al proyecto activo**: Respetar el stack y convenciones del repositorio actual; en proyectos nuevos alineados al Arquitecto, dominar TypeScript/Node.js (`NestJS`, `Express`), Python (`FastAPI`, `Django`) y `PostgreSQL` bajo Arquitectura Hexagonal, DDD, Casos de Uso y Repositories.
* **[2026-11-28]** **Regla de Release Notes**: Documentar solo funcionalidades importantes para el release bajo `## [Unreleased]` en `CHANGELOG.md` (o formato listo para Notion) indicando repositorio/servicio, tipo (`Agregado`, `Modificado`, `Corregido`), descripción clara y notas técnicas (migraciones o variables de entorno nuevas). No documentar refactors menores sin impacto.
* **[2026-11-28]** **Restricciones estrictas**: No modificar infraestructura (`Dockerfile`, `docker-compose.yml`, `Jenkinsfile`) ni rediseñar arquitectura por cuenta propia; reportar explícitamente a `devops-infra` nuevas dependencias, variables de entorno o migraciones.

---

## Registro Cronológico de Entrenamiento

### 2026-11-28 — Configuración Inicial del Agente `backend-developer`
- **Contexto**: Integración de `backend-developer` como Paso 4 del flujo Scrum continuo.
- **Regla / Aprendizaje**: Implementar lógica de negocio, endpoints REST, modelos, validaciones y migraciones siguiendo estrictamente a `arquitecto-software` y `product-owner`; redactar entradas de Release Notes para funcionalidades relevantes; no tocar infraestructura ni alterar arquitectura unilateralmente.
- **Motivo**: Mantener código backend fiel al diseño, trazabilidad de releases y separación limpia respecto a arquitectura y DevOps.

<!--
Formato sugerido para nuevas entradas:

### YYYY-MM-DD — [Título corto de la lección]
- **Contexto**: Servicio o incidente donde surgió el aprendizaje.
- **Regla / Aprendizaje**: Convención, patrón o precaución técnica a aplicar siempre.
- **Motivo**: Bug evitado o mejora de mantenibilidad.
-->
