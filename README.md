# Antigravity Personal Plugin Marketplace (`agy-market-plugins`)

A personal, centralized collection and staging workspace for **Antigravity (`agy`)** plugins, extensions, and workflow bundles. Each plugin subdirectory is an independent Git clone excluded from the root workspace repository via `.gitignore` for clean upstream syncing and installation.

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
│       ├── add-market-plugin.md     # Slash command: /add-market-plugin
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
├── .gitignore                         # Ignores cloned plugin folders, *.bak, and OS files
├── AGENTS.md                          # Workspace rules & SOPs for Antigravity Agent
└── README.md
```

---

## 🔄 Syncing Upstream Updates

All sync scripts live inside `scripts/` and automatically target the workspace root (`agy-market-plugins`). They run `git fetch --all --prune` and `git pull --ff-only`, skipping any repository that has uncommitted local changes.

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

When opening this workspace in Antigravity, you can run these slash commands:

- **`/update-market-plugins`** — Runs the sync script for your OS, inspects skipped or diverged repositories, checks `AGENTS.md` inventory, and outputs a summary table.
- **`/install-market-plugin <plugin-name>`** — Syncs the target plugin repository, inspects its `README.md` and assets, creates `.bak` backups before overwriting files, and installs it into your global or local Antigravity setup.
- **`/add-market-plugin <git-url>`** — Clones a new plugin repository into the workspace, registers it in `.gitignore`, `README.md`, and `AGENTS.md`, and commits/pushes the workspace metadata changes to GitHub.

---

## ➕ Adding a New Plugin

1. Clone the upstream repository directly into `agy-market-plugins/`:
   ```bash
   git clone <repository-url>
   ```
2. Add `<plugin-folder>/` to `.gitignore` so nested `.git` directories are not tracked in the workspace repo.
3. Add the plugin entry to `README.md` and `AGENTS.md`, then commit and push the workspace metadata updates.
4. Run `.\scripts\update.ps1` (or `bash scripts/update.sh`) to verify syncing works cleanly.