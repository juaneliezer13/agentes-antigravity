# Checklists de Desarrollo — `frontend-developer`

## 1. Checklist de Implementación Frontend
- [ ] Respeta fielmente la especificación de `experto-ui-ux` (layout, componentes, guía de estilos y responsividad).
- [ ] Cubre todos los estados visuales: `default`, `loading`, `empty`, `error`, `disabled` y `success`.
- [ ] Consume las APIs respetando exactamente los contratos de `arquitecto-software` (tipos, rutas, payloads y errores HTTP).
- [ ] Formularios con validaciones claras, prevención de doble envío y mensajes accesibles de error.
- [ ] Accesibilidad básica verificada (labels, contraste, navegación por teclado y foco).
- [ ] Typecheck, linter, tests y build de producción ejecutados sin errores.

## 2. Checklist de Handoff a `devops-infra`
- [ ] Reportadas explícitamente las **nuevas dependencias** agregadas en `package.json`.
- [ ] Reportadas explícitamente las **nuevas variables de entorno** públicas (ej. `NEXT_PUBLIC_*`, `VITE_*`).
- [ ] Confirmado que no se modificó código de backend ni archivos de infraestructura/Jenkins.

## 3. Formato de Entrada para Release Notes (Notion / `CHANGELOG.md`)
Solo para **funcionalidades importantes** que formen parte de un release (omitir refactors menores sin impacto):

```markdown
## [Unreleased]

- **[Frontend]** (`Agregado` | `Modificado` | `Corregido`): Descripción clara de la funcionalidad implementada (ej. nuevo formulario o módulo).
  - *Notas técnicas*: [Nueva variable `NEXT_PUBLIC_*`/`VITE_*`, nueva dependencia o `Ninguna`].
```
