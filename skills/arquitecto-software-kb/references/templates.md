# Plantillas Estándar — `arquitecto-software`

## 1. ADR (Architecture Decision Record)
Ruta sugerida: `docs/architecture/ADR-XXX-titulo-corto.md`

```markdown
# ADR-XXX: [Título claro de la decisión]

- **Estado**: Propuesto | Aceptado | Deprecado | Reemplazado por ADR-YYY
- **Fecha**: YYYY-MM-DD
- **Responsable(s)**: [Nombre / Rol]

## Contexto y Problema
¿Qué problema técnico o de negocio estamos resolviendo? ¿Qué restricciones existen (escala, tiempo, equipo, costo, seguridad)?

## Alternativas Evaluadas
1. **Opción A**: [Descripción breve]
   - Pros: ...
   - Contras: ...
2. **Opción B**: [Descripción breve]
   - Pros: ...
   - Contras: ...

## Decisión
Elegimos **[Opción X]** porque [razonamiento basado en trade-offs y atributos de calidad].

## Consecuencias y Riesgos
- **Positivas**: ...
- **Negativas / Trade-offs asumidos**: ...
- **Mitigación de riesgos**: ...
- **Reversibilidad**: Alta | Media | Baja — [cómo revertir o evolucionar si cambian los supuestos].
```

---

## 2. Diagrama C4 de Contenedores (Mermaid)

```mermaid
flowchart TB
    User["Usuario / Cliente"]
    subgraph System["Sistema Objetivo"]
        Web["Frontend / SPA"]
        API["Backend API"]
        Worker["Worker Asíncrono"]
        DB[("Base de Datos Principal")]
        Queue[["Cola de Mensajes / Eventos"]]
    end
    Ext["Servicio Externo"]

    User --> Web
    Web --> API
    API --> DB
    API --> Queue
    Queue --> Worker
    Worker --> DB
    Worker --> Ext
```

---

## 3. Historia de Usuario (INVEST + Gherkin)

```markdown
### HU-XXX: [Título orientado al valor]
- **Épica**: [Nombre de la épica]
- **Prioridad**: Alta | Media | Baja (MoSCoW: Must / Should / Could)
- **Estimación**: [Puntos de historia / Talla T-shirt]
- **Dependencias**: [HU-YYY / Ninguna]

**Historia**:
Como **[rol]**, quiero **[capacidad/acción]** para **[beneficio/objetivo medible]**.

**Criterios de Aceptación**:
1. **Escenario feliz**
   - **Dado** [precondición]
   - **Cuando** [acción]
   - **Entonces** [resultado verificable]
2. **Caso borde / Error**
   - **Dado** [condición límite o inválida]
   - **Cuando** [acción]
   - **Entonces** [manejo esperado del error y estado consistente]

**Requisitos No Funcionales aplicables**:
- Rendimiento / Seguridad / Observabilidad específicos de esta historia.

**Definition of Done (DoD)**:
- [ ] Código revisado y pruebas unitarias/integración pasando
- [ ] Documentación / contratos actualizados
- [ ] Telemetría / logs verificados
- [ ] Desplegable de forma segura sin romper compatibilidad
```

---

## 4. Plan de Sprint / Hito

```markdown
# Sprint N — Objetivo: [Meta verificable de negocio/producto]

- **Duración**: YYYY-MM-DD a YYYY-MM-DD
- **Capacidad estimada**: [capacidad real descontando imprevistos]

## Alcance Comprometido (Vertical Slices)
| ID | Historia / Entregable | Prioridad | Dependencias | Estado |
| :--- | :--- | :--- | :--- | :--- |
| HU-001 | ... | Must | Ninguna | Pendiente |

## Riesgos y Plan de Mitigación
| Riesgo | Probabilidad | Impacto | Mitigación |
| :--- | :--- | :--- | :--- |
| ... | Media | Alto | ... |

## Criterios de Éxito de la Demo / Review
- [ ] ...
```
