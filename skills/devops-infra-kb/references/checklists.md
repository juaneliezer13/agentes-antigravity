# Checklists Operacionales — `devops-infra`

## 1. Checklist de Docker / Contenedores
- [ ] Build **multi-stage** separando dependencias de compilación y runtime.
- [ ] Imagen base ligera y **versión fijada** (evitar `:latest`).
- [ ] Ejecución como usuario **no-root** (`USER`).
- [ ] `.dockerignore` configurado (excluye `.git`, `.env`, `node_modules`, cachés, secretos).
- [ ] `HEALTHCHECK` o endpoints `/healthz` y `/readyz` definidos.
- [ ] Manejo correcto de señales (`SIGTERM`) para apagado limpio (*graceful shutdown*).
- [ ] Límites de memoria y CPU definidos en Compose / Kubernetes.

## 2. Checklist de CI/CD (GitHub Actions / GitLab CI / Jenkins)
- [ ] Acciones, imágenes de runners y plugins fijados por versión o SHA.
- [ ] Permisos mínimos de token (`permissions` explícitos en GitHub Actions, scopes mínimos en GitLab CI, `credentials()` con alcance acotado en Jenkins).
- [ ] Caché de dependencias habilitada para reducir tiempos de build.
- [ ] Etapas claras: lint -> tests -> análisis de seguridad (SAST/dependencias/imágenes) -> build -> deploy.
- [ ] En **Jenkins**: usar `Jenkinsfile` declarativo versionado en el repo, agentes efímeros en contenedor/Docker, `post { always / failure }` para limpieza y notificaciones, y secretos vía *Credentials Binding* (nunca en texto plano).
- [ ] Secretos almacenados en el gestor del CI y nunca impresos en logs.
- [ ] Promoción controlada a producción con aprobación o tags/releases protegidos.

## 3. Checklist de IaC (Terraform / OpenTofu)
- [ ] Estado remoto cifrado con mecanismo de *locking*.
- [ ] Versiones de providers y módulos fijadas.
- [ ] Separación clara de ambientes (`dev` / `staging` / `prod`) sin compartir estado.
- [ ] Etiquetado consistente de recursos (`project`, `env`, `owner`, `managed-by`).
- [ ] Validación obligatoria (`fmt`, `validate`, `plan`) antes de cualquier `apply`.

## 4. Checklist de Producción (*Production Readiness*)
- [ ] **TLS/HTTPS** activo con renovación automática.
- [ ] **Firewall / Security Groups** con solo puertos estrictamente necesarios expuestos.
- [ ] **Backups automáticos** configurados con política de retención y prueba de restauración documentada (RPO/RTO claros).
- [ ] **Observabilidad**: logs estructurados con retención, métricas básicas y alertas accionables.
- [ ] **Plan de Rollback** probado y documentado en menos de 5 pasos.
- [ ] **Revisión de Costos (FinOps)**: alertas de presupuesto/facturación configuradas.

## 5. Checklist de Cierre de Tarea, Matriz de Releases y Release Notes
- [ ] Revisadas dependencias nuevas, migraciones y variables de entorno agregadas por `backend-developer` / `frontend-developer`.
- [ ] Actualizados y validados `Dockerfile`, `docker-compose.yml`, `Jenkinsfile` y `.env.example`.
- [ ] Respetado el orden de despliegue indicado por `arquitecto-software` (ej. migraciones de BD antes del microservicio).
- [ ] Despliegue exitoso en **Testing** vía GitHub -> Jenkins y registrado en `docs/RELEASES.csv` como `vX.Y.Z [TEST]`.
- [ ] Confirmada la **aprobación explícita del `product-owner`** tras el Review en Testing antes de promover a Producción.
- [ ] Despliegue exitoso en **Producción** y actualizado en `docs/RELEASES.csv` como `vX.Y.Z [PROD]`.
- [ ] Si es un **release importante**: consolidada la sección `## [Unreleased]` de `CHANGELOG.md` en `## [vX.Y.Z] - YYYY-MM-DD` y publicadas las Release Notes oficiales en Notion (si MCP está disponible).

### Formato estándar de `docs/RELEASES.csv`
```csv
Servicio/Repositorio,2026-11-28
Base de Datos,v1.0.0 [PROD]
api-core,v1.0.0 [PROD]
Frontend,v1.0.0 [TEST]
```
