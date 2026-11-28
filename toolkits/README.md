# Toolkits (`toolkits/`)

## Spec Kit (`toolkits/spec-kit/`)

Copia lista para instalación offline/local de [**GitHub Spec Kit**](https://github.com/github/spec-kit) para trabajar con **Spec-Driven Development (SDD)** junto a tu agente de programación.

### Requisitos

- Python 3.11+
- [`uv`](https://docs.astral.sh/uv/) (recomendado)

### Instalación desde este repositorio

Desde la raíz de `diego-ferrer-skill`:

```bash
uv tool install ./toolkits/spec-kit
```

O usando `pip`:

```bash
pip install ./toolkits/spec-kit
```

### Inicio rápido

```bash
# Inicializar Spec Kit en un proyecto nuevo o existente
specify init mi-proyecto --integration claude     # o copilot, cursor, gemini, etc.
cd mi-proyecto
```

### Qué incluye esta carpeta

- `src/specify_cli/` — Código fuente del CLI `specify`
- `templates/` — Plantillas de especificaciones, planes, tareas, checklists, constitución y comandos
- `scripts/` — Scripts auxiliares en Bash, PowerShell y Python
- `workflows/` — Flujos de trabajo (`speckit`, `bugfix`, `assess`)
- `presets/` — Presets reutilizables (`lean`, `constitution-sync`, `scaffold`, `self-test`)
- `extensions/` — Extensiones incluidas (`git`, `github`, `bug`, `assess`, `agent-context`)
- `spec-driven.md` — Documento completo de la metodología Spec-Driven Development
- `README.md` — Documentación original de Spec Kit
