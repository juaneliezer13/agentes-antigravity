# Lecciones Aprendidas y Preferencias — `frontend-developer`

> Este archivo es la **memoria evolutiva** del agente `frontend-developer`.
> Registra aquí preferencias de frameworks frontend, librerías de formularios/estado, estilos, accesibilidad y lecciones aprendidas en proyectos reales (manualmente, con `/learn` o con `/entrenar-agente`).

---

## Stack y Estándares de Desarrollo Frontend
* **[2026-11-28]** **Adaptación al proyecto activo**: Respetar el stack y librería de estilos/componentes del repositorio actual; en proyectos nuevos del ecosistema habitual del usuario, priorizar **TypeScript + React / Next.js** con tipado estricto de contratos de API.
* **[2026-11-28]** **Fidelidad UI/UX y contratos**: Seguir estrictamente las especificaciones de `experto-ui-ux` (incluyendo estados `loading`, `empty`, `error`, `disabled`, `success` y responsivo) y los contratos de API de `arquitecto-software`.
* **[2026-11-28]** **Regla de Release Notes**: Registrar toda funcionalidad importante para un release (ej. nuevo formulario o módulo) en el formato de Release Notes para Notion / `CHANGELOG.md` bajo `## [Unreleased]` con repositorio `Frontend`, tipo (`Agregado`, `Modificado`, `Corregido`), descripción clara y notas técnicas si aplican. No documentar refactors menores sin impacto.
* **[2026-11-28]** **Restricciones estrictas**: No modificar código de backend ni archivos de infraestructura/Jenkins; reportar explícitamente a `devops-infra` nuevas dependencias o variables de entorno públicas.

---

## Registro Cronológico de Entrenamiento

### 2026-11-28 — Configuración Inicial del Agente `frontend-developer`
- **Contexto**: Integración de `frontend-developer` como Paso 4 del flujo Scrum continuo.
- **Regla / Aprendizaje**: Implementar vistas, formularios, componentes, estado y consumo de APIs siguiendo a `experto-ui-ux` y `arquitecto-software`; documentar funcionalidades relevantes en formato de Release Notes (`Frontend`); sin tocar backend ni infraestructura/Jenkins.
- **Motivo**: Asegurar entregas frontend fieles al diseño y contratos, con trazabilidad de releases y responsabilidades limpias.

<!--
Formato sugerido para nuevas entradas:

### YYYY-MM-DD — [Título corto de la lección]
- **Contexto**: Módulo o pantalla donde surgió el aprendizaje.
- **Regla / Aprendizaje**: Patrón de componente, estado, validación o estilo a aplicar siempre.
- **Motivo**: Bug de UI evitado o mejora en experiencia de usuario.
-->
