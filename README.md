# Diego Ferrer Skills — Pack de Desarrollo cerouno.do

> **Uso interno exclusivo para empleados de [cerouno.do](https://cerouno.do).** Consulta el archivo [LICENSE](./LICENSE) para los términos de uso.

Colección centralizada y organizada de **23 Agent Skills**, **2 hojas de referencia rápida** y el **toolkit completo de Spec Kit** para el equipo de desarrollo de **cerouno.do**. El objetivo de este repositorio es que cualquier miembro del equipo pueda instalar todas las skills en un solo paso, sin tener que buscar ni descargar cada repositorio por separado.

---

## Contenido del Repositorio

| Carpeta | Contenido | Cantidad |
| :--- | :--- | :--- |
| [`skills/`](./skills/) | Agent Skills en formato estándar (`SKILL.md`), listas para Antigravity, Claude Code, Cursor y Codex | **23 skills** |
| [`resources/`](./resources/) | Hojas de referencia rápida (UI y rendimiento de animaciones) | **2 guías** |
| [`toolkits/spec-kit/`](./toolkits/spec-kit/) | GitHub Spec Kit (CLI `specify`, plantillas, workflows, presets y extensiones para Spec-Driven Development) | **1 toolkit completo** |

---

## Instalación Rápida

### 1. Clonar el repositorio

```bash
git clone https://github.com/diegoferrer10/diegoskill.git
cd diegoskill
```

### 2. Instalar todas las Agent Skills (23 skills)

Usa el script incluido `./install.sh` según el agente que utilices. Por defecto crea enlaces simbólicos (*symlinks*) para que al hacer `git pull` recibas las actualizaciones automáticamente.

```bash
# Antigravity / Gemini (~/.gemini/config/skills)
./install.sh --antigravity

# Claude Code (~/.claude/skills)
./install.sh --claude

# Cursor (~/.cursor/skills)
./install.sh --cursor

# Codex / estándar .agents (~/.agents/skills)
./install.sh --codex

# Instalar en TODOS los agentes anteriores a la vez
./install.sh --all

# Si prefieres copiar archivos en lugar de usar symlinks:
./install.sh --antigravity --copy

# Ver todas las opciones disponibles
./install.sh --help
```

### 3. Instalar Spec Kit (opcional, para Spec-Driven Development)

Requiere Python 3.11+ y [`uv`](https://docs.astral.sh/uv/):

```bash
uv tool install ./toolkits/spec-kit
```

Luego, dentro de cualquier proyecto:

```bash
specify init . --integration copilot   # o el agente que uses (claude, cursor, gemini, etc.)
```

Más detalles en [`toolkits/README.md`](./toolkits/README.md).

---

## Catálogo de Skills (23)

### Diseño UI, Craft y Sistemas de Diseño

| Skill | Descripción | Origen |
| :--- | :--- | :--- |
| [`impeccable`](./skills/impeccable/) | Dirección de diseño frontend de alto nivel: diseño, rediseño, auditoría, crítica, pulido, tipografía, color, accesibilidad, copy UX y documentación de sistemas de diseño (`DESIGN.md`). | `pbakaus/impeccable` |
| [`emil-design-eng`](./skills/emil-design-eng/) | Filosofía de ingeniería de diseño de Emil Kowalski para pulir componentes, microinteracciones, estados hover/press, popovers y tooltips. | `emilkowalski/skills` |
| [`apple-design`](./skills/apple-design/) | Principios de diseño de Apple y movimiento físico fluido adaptados a la web (springs, materiales translúcidos, tipografía y consistencia espacial). | `emilkowalski/skills` |
| [`ask-emil`](./skills/ask-emil/) | Consulta directa basada en los principios, criterios y prácticas de ingeniería de diseño de Emil Kowalski. | `emilkowalski/skills` |
| [`learn-taste`](./skills/learn-taste/) | Convierte las correcciones de diseño de una sesión en reglas reutilizables dentro de `DESIGN.md`, una skill de proyecto o un linter. | `emilkowalski/skills` |
| [`pick-ui-library`](./skills/pick-ui-library/) | Selección curada de librerías frontend (primitivas, toasts, drawers, command menus, gráficos, virtualización, drag & drop, estado y estilos). | `emilkowalski/skills` |
| [`prototype`](./skills/prototype/) | Genera múltiples variaciones genuinamente distintas de una pieza UI con un selector visual en vivo para comparar y elegir la mejor. | `emilkowalski/skills` |
| [`break-ui`](./skills/break-ui/) | Prueba de estrés para interfaces con datos extremos (nombres largos, textos sin espacios, campos vacíos, emojis, idiomas no latinos) con reporte de fallos y soluciones. | `emilkowalski/skills` |
| [`ask-sonner`](./skills/ask-sonner/) | Guía completa y resolución de problemas para la librería de toasts React **Sonner**. | `emilkowalski/skills` |

### Animación, Movimiento e Interacción

| Skill | Descripción | Origen |
| :--- | :--- | :--- |
| [`animate`](./skills/animate/) | Diseña e implementa animaciones web desde cero tomando decisiones en orden correcto (propósito, herramienta, propiedades, curva, interrupción y salida). | `emilkowalski/skills` |
| [`choreograph`](./skills/choreograph/) | Coordina múltiples elementos que se animan juntos (staggers, secuencias, transiciones de vista y entradas de hero) como un solo movimiento coherente. | `emilkowalski/skills` |
| [`gestures`](./skills/gestures/) | Construye gestos de arrastre, swipe, fling y sheets (drawers, swipe-to-dismiss, drag-to-reorder, pull-to-refresh) con seguimiento 1:1 e interrumpibles. | `emilkowalski/skills` |
| [`animation-performance`](./skills/animation-performance/) | Mantiene animaciones dentro del presupuesto de frames (propiedades compuestas, capas GPU, `will-change` y diagnóstico de jank). | `emilkowalski/skills` |
| [`animation-vocabulary`](./skills/animation-vocabulary/) | Glosario inverso que traduce descripciones informales de efectos de movimiento a su término técnico exacto. | `emilkowalski/skills` |
| [`find-animation-opportunities`](./skills/find-animation-opportunities/) | Audita una interfaz (solo lectura) para detectar dónde conviene añadir animación y dónde no debe haber movimiento. | `emilkowalski/skills` |
| [`improve-animations`](./skills/improve-animations/) | Auditoría priorizada de código de animación con planes de mejora autocontenidos. | `emilkowalski/skills` |
| [`review-animations`](./skills/review-animations/) | Revisa diffs y código de animación con un estándar estricto de calidad y craft. | `emilkowalski/skills` |
| [`remove-animations`](./skills/remove-animations/) | Identifica y elimina animaciones innecesarias que hacen lenta o recargada una interfaz. | `emilkowalski/skills` |

### Web Moderna y Extensiones de Chrome

| Skill | Descripción | Origen |
| :--- | :--- | :--- |
| [`modern-web-guidance`](./skills/modern-web-guidance/) | Guías oficiales de Google Chrome sobre desarrollo web moderno: CSS, HTML, JS, accesibilidad, rendimiento, formularios, seguridad, privacidad, PWA, WebAssembly, IA integrada y WebMCP. | `GoogleChrome/modern-web-guidance` |
| [`chrome-extensions`](./skills/chrome-extensions/) | Referencias y mejores prácticas oficiales para desarrollar y publicar extensiones de Chrome (Manifest V3 y Chrome Web Store). | `GoogleChrome/modern-web-guidance` |

### Móvil, Expo y Apple / Swift

| Skill | Descripción | Origen |
| :--- | :--- | :--- |
| [`mobile-native`](./skills/mobile-native/) | Ajustes CSS y meta-tags clave para que una web app se sienta nativa en teléfonos (hover pegajoso, `100vh`, zoom en inputs, safe areas, scroll y PWA). | `emilkowalski/skills` |
| [`animate-expo`](./skills/animate-expo/) | Animaciones en React Native y Expo usando Reanimated, Gesture Handler, Expo Router y `expo-haptics`. | `emilkowalski/skills` |
| [`write-swift`](./skills/write-swift/) | Swift moderno: tipos por valor, seguridad ante data-races en Swift 6, concurrencia, protocolos/genéricos, ARC y Swift Testing. | `emilkowalski/skills` |

---

## Recursos y Toolkits Adicionales

- **Hojas de referencia ([`resources/`](./resources/)):**
  - [`ui-cheatsheet.md`](./resources/ui-cheatsheet.md) — Checklist rápida de pulido visual e interacción UI.
  - [`performance-cheatsheet.md`](./resources/performance-cheatsheet.md) — Referencia rápida de rendimiento en animaciones web.
- **Spec Kit ([`toolkits/spec-kit/`](./toolkits/spec-kit/)):**
  - Metodología completa de **Spec-Driven Development (SDD)** de GitHub: CLI `specify`, plantillas de especificaciones, planes, tareas, checklists, workflows (`speckit`, `bugfix`, `assess`), presets y extensiones.

---

## Estructura del Repositorio

```text
diego-ferrer-skill/
├── README.md                    # Esta documentación principal
├── LICENSE                      # Licencia de uso interno exclusivo para cerouno.do
├── THIRD_PARTY_LICENSES.md      # Atribuciones y licencias originales de terceros
├── install.sh                   # Instalador automático de las 23 skills
├── .gitignore
├── skills/                      # 23 Agent Skills en formato estándar SKILL.md
│   ├── README.md
│   ├── animate/
│   ├── impeccable/
│   ├── modern-web-guidance/
│   └── ...
├── resources/                   # Cheatsheets de UI y rendimiento
│   ├── README.md
│   ├── ui-cheatsheet.md
│   └── performance-cheatsheet.md
└── toolkits/                    # Toolkits completos con CLI y plantillas
    ├── README.md
    └── spec-kit/
```

---

## Cómo Actualizar

Cuando se agreguen nuevas skills o actualizaciones al repositorio:

```bash
git pull origin main
```

- Si instalaste con **symlinks** (modo por defecto de `./install.sh`), las skills actualizadas se reflejan de inmediato. Si se agregaron skills nuevas, vuelve a ejecutar `./install.sh` con tu flag correspondiente.
- Si instalaste con `--copy`, vuelve a ejecutar `./install.sh <tu-flag> --copy`.

---

## Licencia y Uso

- **Uso exclusivo interno:** Este repositorio, su organización, documentación y scripts son de uso exclusivo para empleados y colaboradores autorizados de **cerouno.do**. Ver [`LICENSE`](./LICENSE).
- **Código de terceros:** Las skills y herramientas integradas mantienen sus respectivas licencias open source originales (Apache 2.0 y MIT). Ver [`THIRD_PARTY_LICENSES.md`](./THIRD_PARTY_LICENSES.md).

Mantenido por **Diego Ferrer** para el equipo de ingeniería de **cerouno.do**.
