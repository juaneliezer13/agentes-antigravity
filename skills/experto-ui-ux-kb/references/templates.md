# Plantillas Estándar — `experto-ui-ux`

## 1. Especificación de Pantalla y Flujo UI/UX
Ruta sugerida: `docs/design/UI-<modulo>-<pantalla>.md`

```markdown
# Especificación UI/UX: [Nombre de Pantalla / Módulo]

- **Historia(s) relacionada(s)**: [HU-XXX]
- **Referencia visual**: [Link a Figma / Imagen / Sistema existente]
- **Fecha**: YYYY-MM-DD

## 1. Flujo de Usuario (User Flow)
```mermaid
flowchart LR
    Inicio["Entrada"] --> Accion["Acción principal"]
    Accion -->|Válido| Exito["Estado éxito / Siguiente vista"]
    Accion -->|Error validación| Inline["Feedback inline en campo"]
    Accion -->|Error servidor| Banner["Alerta recuperable con reintento"]
```

## 2. Estructura de Pantalla (Layout y Jerarquía)
- **Header / Navegación**: ...
- **Zona principal**: ...
- **Acciones primarias y secundarias**: ...
- **Comportamiento responsivo**:
  - **Desktop (`>= 1024px`)**: ...
  - **Tablet (`768px - 1023px`)**: ...
  - **Mobile (`< 768px`)**: ...

## 3. Inventario de Componentes
| Componente | Reutilizable / Nuevo | Variantes / Props visuales | Interacción esperada |
| :--- | :--- | :--- | :--- |
| ... | Reutilizable | `primary`, `secondary`, `loading` | ... |

## 4. Reglas de Formulario y Microcopy (si aplica)
| Campo | Tipo | Obligatorio | Placeholder / Ayuda | Validación visual y mensaje de error |
| :--- | :--- | :---: | :--- | :--- |
| ... | texto | Sí | ... | ... |

## 5. Matriz de Estados Visuales
| Estado | Comportamiento visual exacto | Acción disponible para el usuario |
| :--- | :--- | :--- |
| **Default** | ... | ... |
| **Loading** | Skeleton / spinner en botón (evitar doble clic) | Bloquear reenvío |
| **Empty** | Ilustración/ícono + mensaje claro + CTA principal | Crear primer registro |
| **Error** | Mensaje específico y accionable | Corregir / Reintentar |
| **Success** | Toast / confirmación visual clara | Continuar flujo |

## 6. Accesibilidad y Criterios de Revisión para `frontend-developer`
- [ ] Contraste mínimo WCAG AA y foco visible en navegación por teclado
- [ ] Labels asociados a todos los inputs y mensajes de error accesibles
- [ ] Todos los estados (`loading`, `empty`, `error`, `success`) implementados
```

---

## 2. Guía de Estilos / Design Tokens
Ruta sugerida: `docs/design/STYLE-GUIDE.md`

```markdown
# Guía de Estilos — [Proyecto]

- **Paleta de color**: Primary, Secondary, Surface, Background, Text Primary/Muted, Success, Warning, Error.
- **Tipografía**: Familia principal, escala (`H1`–`H4`, `Body`, `Caption`), pesos y alturas de línea.
- **Espaciado y Radios**: Escala base (ej. múltiplos de `4px`/`8px`), `border-radius` estándar y sombras.
- **Iconografía**: Librería estándar del proyecto y tamaños permitidos.
```
