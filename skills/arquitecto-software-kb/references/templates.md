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

---

## 5. Estructura Base de Servicio (Hexagonal + DDD + Casos de Uso + Repositories)

Plantilla de referencia para servicios en TypeScript/Node.js o Python (tanto microservicios como módulos de dominio):

```text
src/
└── <bounded-context>/
    ├── domain/
    │   ├── entities/           # Entidades y Agregados (reglas de negocio puras)
    │   ├── value-objects/      # Value Objects inmutables con validación
    │   ├── events/             # Eventos de dominio
    │   └── repositories/       # Puertos (interfaces) de persistencia
    ├── application/
    │   ├── use-cases/          # Casos de Uso (orquestación de lógica de aplicación)
    │   ├── dtos/               # Contratos de entrada y salida de casos de uso
    │   └── ports/              # Puertos hacia servicios externos (mensajería, pagos, etc.)
    └── infrastructure/
        ├── persistence/        # Implementación de Repositories (ej. PostgreSQL/ORM)
        ├── http/               # Controladores, routers, validación de requests
        └── messaging/          # Adaptadores de colas/eventos (si aplica)
```

> **Regla de dependencia**: `infrastructure` -> `application` -> `domain`. El dominio **nunca** importa frameworks, ORMs ni detalles de base de datos.
