# Checklists de Desarrollo — `backend-developer`

## 1. Checklist de Implementación Backend
- [ ] Respeta estrictamente el diseño de `arquitecto-software` (carpetas, patrones, contratos de API y esquema de BD).
- [ ] Cumple todos los criterios de aceptación (Gherkin), reglas de negocio y casos borde definidos por `product-owner`.
- [ ] Validación estricta de payloads/parámetros y control de permisos/autenticación en todos los endpoints.
- [ ] Manejo consistente de errores con códigos HTTP apropiados y sin filtrar información sensible/stack traces.
- [ ] Migraciones de BD revisadas, limpias y consistentes con los modelos/repositorios.
- [ ] Cero secretos hardcodeados en código; configuración leída desde variables de entorno.
- [ ] Linter, compilación/typecheck y pruebas locales ejecutadas con éxito.

## 2. Checklist de Handoff a `devops-infra`
- [ ] Reportadas explícitamente las **nuevas dependencias** agregadas (`package.json`, `requirements.txt`, `pyproject.toml`, etc.).
- [ ] Reportadas explícitamente las **nuevas variables de entorno** requeridas (nombre, propósito y valor de ejemplo no sensible).
- [ ] Reportadas explícitamente las **migraciones de BD** o comandos previos necesarios al despliegue.
- [ ] Confirmado que no se modificaron archivos de infraestructura ni pipelines (`Dockerfile`, `docker-compose.yml`, `Jenkinsfile`).

## 3. Formato de Entrada para Release Notes (Notion / `CHANGELOG.md`)
Solo para **funcionalidades importantes** que formen parte de un release (omitir refactors menores sin impacto):

```markdown
## [Unreleased]

- **[Nombre del Servicio / Repositorio]** (`Agregado` | `Modificado` | `Corregido`): Descripción clara de la funcionalidad implementada.
  - *Notas técnicas*: Migración `YYYYMMDD_nombre_migracion`; nueva variable `MI_VARIABLE_ENV` (o `Ninguna`).
```
