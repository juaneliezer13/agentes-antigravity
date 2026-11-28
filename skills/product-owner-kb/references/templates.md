# Plantillas Estándar — `product-owner`

## 1. PRD / Product Brief (con MVP estricto)
Ruta sugerida: `docs/product/PRD.md`

```markdown
# PRD: [Nombre del Producto / Iniciativa]

- **Versión**: 1.0
- **Fecha**: YYYY-MM-DD
- **Estado**: Borrador | En Revisión | Aprobado
- **Owner**: Product Owner

## 1. Problema y Oportunidad
- **Usuario objetivo / Segmento**: ¿Quién sufre este problema?
- **Problema central**: ¿Qué falla hoy y cuál es su costo/impacto?
- **Propuesta de valor**: ¿Qué cambia concretamente para el usuario con esta solución?

## 2. Objetivos y Métricas de Éxito
- **North Star Metric**: [Métrica principal de valor entregado]
- **OKRs / KPIs objetivo**:
  | Objetivo | Métrica (KPI) | Línea base | Meta | Plazo |
  | :--- | :--- | :--- | :--- | :--- |
  | ... | ... | ... | ... | ... |

## 3. Definición del MVP (Alcance Explícito)
### ✅ In Scope (Obligatorio para el MVP)
- [Capacidad mínima indispensable 1]
- [Capacidad mínima indispensable 2]

### ❌ Out of Scope (Explícitamente fuera del MVP / Fase 2+)
- [Funcionalidad descartada o postergada 1] — *Motivo: ...*
- [Funcionalidad descartada o postergada 2] — *Motivo: ...*

## 4. Roles, Flujos Principales y Reglas de Negocio
### Roles y Permisos
| Rol | Puede ver | Puede crear/editar | Restricciones clave |
| :--- | :--- | :--- | :--- |
| ... | ... | ... | ... |

### Flujos de Usuario (Happy Path + Alternos)
1. ...

### Reglas de Negocio Invariantes
- **RN-01**: ...
- **RN-02**: ...

### Casos Borde Funcionales
- **CB-01**: [Escenario límite] -> [Comportamiento exacto esperado]
- **CB-02**: [Escenario de error / cancelación / duplicado] -> [Comportamiento exacto esperado]

## 5. Supuestos, Dependencias y Riesgos de Negocio
- **Supuestos por validar**: ...
- **Riesgos**: ...
```

---

## 2. Product Backlog Priorizado (RICE + MoSCoW)
Ruta sugerida: `docs/product/BACKLOG.md`

```markdown
# Product Backlog Priorizado

> **Fórmula RICE**: `(Reach × Impact × Confidence) / Effort`
> - **Impact**: 3 (Masivo), 2 (Alto), 1 (Medio), 0.5 (Bajo), 0.25 (Mínimo)
> - **Confidence**: 100% (Alta), 80% (Media), 50% (Baja)
> - **Effort**: Semanas-persona o talla relativa

| Prioridad | ID | Épica / Historia | MoSCoW | Reach | Impact | Conf. | Effort | RICE | Estado |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| 1 | EP-01 / HU-001 | ... | Must | 1000 | 2 | 80% | 1 | 1600 | Ready |
```

---

## 3. Historia de Usuario de Negocio (INVEST + Gherkin + Reglas y Casos Borde)

```markdown
### HU-XXX: [Título orientado al resultado de usuario]
- **Épica**: [EP-XX]
- **MoSCoW**: Must | Should | Could | Won't
- **RICE Score**: [Valor]
- **KPI impactado**: [Métrica que mueve esta historia]
- **Dependencias**: [Ninguna / HU-YYY]

**Historia**:
Como **[tipo de usuario específico]**, quiero **[acción o capacidad]** para **[beneficio medible]**.

**Reglas de Negocio aplicables**:
- **RN-XX**: ...

**Criterios de Aceptación (Gherkin)**:
1. **Camino feliz**
   - **Dado** [contexto inicial y rol]
   - **Cuando** [acción del usuario]
   - **Entonces** [resultado visible y cambio de estado esperado]
2. **Validación / Regla de negocio**
   - **Dado** [condición que incumple una regla]
   - **Cuando** [acción del usuario]
   - **Entonces** [rechazo controlado y mensaje claro al usuario]
3. **Caso borde funcional**
   - **Dado** [límite, duplicado, timeout de negocio o estado intermedio]
   - **Cuando** [acción]
   - **Entonces** [comportamiento determinista sin pérdida de consistencia]

**Fuera de alcance en esta historia**:
- [Qué NO debe construirse todavía]

**Definition of Ready (DoR) para pasar a `arquitecto-software`**:
- [ ] Usuario, problema y KPI claros
- [ ] Reglas de negocio y casos borde definidos
- [ ] Criterios de aceptación verificables sin ambigüedad
```

---

## 4. Roadmap Orientado a Resultados (OKRs / KPIs)
Ruta sugerida: `docs/product/ROADMAP.md`

```markdown
# Roadmap de Producto

- **North Star Metric**: [Métrica estrella]

## Horizonte 1 — Ahora (MVP / Sprints 1–2)
- **Objetivo (O1)**: ...
- **Key Results (KR)**:
  - KR1.1: ...
  - KR1.2: ...
- **Épicas comprometidas**: EP-01, EP-02
- **Criterio de validación para pasar a Horizonte 2**: [Señal o métrica mínima]

## Horizonte 2 — Próximo (Crecimiento / Sprints 3–5)
- **Objetivo (O2)**: ...
- **Key Results (KR)**:
  - KR2.1: ...
- **Hipótesis / Épicas candidatas**: EP-03, EP-04

## Horizonte 3 — Futuro (Exploración / Escala)
- **Temas estratégicos**: ...
```

---

## 5. Acta de Review en Testing (Aprobación para Producción)

```markdown
# Review de Aceptación en Testing — [HU-XXX / Release vX.Y.Z]

- **Fecha**: YYYY-MM-DD
- **Ambiente validado**: Testing
- **Servicio(s) / Tag probado**: [ej. backend v1.2.0 [TEST], frontend v1.2.0 [TEST]]

## Verificación de Criterios de Aceptación
| Criterio / Escenario | Estado | Evidencia / Observación |
| :--- | :---: | :--- |
| Camino feliz (Gherkin 1) | ✅ / ❌ | ... |
| Reglas de negocio (RN-XX) | ✅ / ❌ | ... |
| Casos borde (CB-XX) | ✅ / ❌ | ... |

## Dictamen del Product Owner
- **Resultado**: ✅ APROBADO PARA PRODUCCIÓN | ❌ RECHAZADO (Regresa a Desarrollo)
- **Autorización a `devops-infra`**: [Autorizado promover imagen validada a Producción / Bloqueado hasta resolver hallazgos]
- **Hallazgos / Ajustes requeridos (si aplica)**:
  1. ...
```
