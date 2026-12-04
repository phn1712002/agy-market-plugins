# Antigravity Personal Plugin Marketplace (`agy-market-plugins`)

A personal, centralized collection and staging workspace for **Antigravity (`agy`)** plugins, extensions, and workflow bundles. Each plugin directory is maintained as an independent Git clone for easy upstream syncing and installation.

---

## 📦 Included Plugins

| Plugin | Description |
| :--- | :--- |
| **`agy-byom`** | Bring Your Own Model (BYOM) integration plugin for Antigravity |
| **`agy-fast`** | Performance and speed optimization plugin |
| **`agy-powertools`** | Extended utilities and power-user tools for Antigravity |
| **`agystack`** | Core stack and workflow bundle for Antigravity |
| **`oil-agy-title`** | Title and UI enhancement plugin for Antigravity |

---

## 🗂️ Directory Structure

```text
agy-market-plugins/
├── .agent/
│   └── workflows/
│       ├── install-market-plugin.md   # Slash command: /install-market-plugin
│       └── update-market-plugins.md   # Slash command: /update-market-plugins
├── scripts/
│   ├── update.bat                     # Windows CMD sync script
│   ├── update.ps1                     # Windows PowerShell sync script
│   └── update.sh                      # Git Bash / WSL / Linux / macOS sync script
├── agy-byom/
├── agy-fast/
├── agy-powertools/
├── agystack/
├── oil-agy-title/
├── AGENTS.md                          # Workspace rules & instructions for Antigravity Agent
└── README.md
```

---

## 🔄 Syncing Upstream Updates

All sync scripts are located inside `scripts/` and automatically target the workspace root (`agy-market-plugins`). They safely perform `git fetch --all --prune` and `git pull --ff-only`, skipping any repository with uncommitted local changes.

- **Windows (PowerShell):**
  ```powershell
  .\scripts\update.ps1
  ```
- **Windows (CMD / Double-click):**
  ```bat
  scripts\update.bat
  ```
- **Git Bash / WSL / Linux / macOS:**
  ```bash
  bash scripts/update.sh
  ```

---

## 🤖 Antigravity Workflows

When opening this workspace in Antigravity, you can trigger built-in slash commands:

- **`/update-market-plugins`** — Automatically runs the appropriate sync script for your OS, inspects any skipped/diverged repos, checks `AGENTS.md` inventory, and outputs a status summary.
- **`/install-market-plugin <plugin-name>`** — Syncs the target plugin repository, inspects its `README.md` and assets, backs up existing configs (`.bak`), and installs it into your global or local Antigravity environment.

---

## ➕ Adding a New Plugin

1. Clone the upstream repository directly into `agy-market-plugins/`:
   ```bash
   git clone <repository-url>
   ```
2. Add the new plugin entry to `README.md` and `AGENTS.md`.
3. Run `.\scripts\update.ps1` (or `bash scripts/update.sh`) to verify syncing works cleanly.