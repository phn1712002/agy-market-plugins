# Antigravity Personal Plugin Marketplace 
A personal, centralized collection and staging workspace for **Antigravity (`agy`)** plugins, extensions, and workflow bundles. Each plugin subdirectory is an independent Git clone excluded from the root workspace repository via `.gitignore` for clean upstream syncing and installation.

---

## ⚡ Quick Start (Clone Workspace + All Plugins)

### Windows (PowerShell)
```powershell
git clone https://github.com/phn1712002/agy_market_plugins.git
cd agy_market_plugins
.\scripts\clone.ps1
```

### Windows (CMD)
```bat
git clone https://github.com/phn1712002/agy_market_plugins.git
cd agy_market_plugins
scripts\clone.bat
```

### Git Bash / WSL / Linux / macOS
```bash
git clone https://github.com/phn1712002/agy_market_plugins.git && cd agy_market_plugins && bash scripts/clone.sh
```

> **Tip:** Since plugin folders are ignored in `.gitignore` to keep the workspace repository clean, running `clone.ps1`, `clone.bat`, or `clone.sh` right after cloning `agy_market_plugins` will automatically download every repository listed in `list_plugins.md`.

---

## 📦 Included Plugins

| Plugin | Description |
| :--- | :--- |
| **`agy-byom`** | Bring Your Own Model (BYOM) integration plugin for Antigravity |
| **`agy-fast`** | Performance and speed optimization plugin |
| **`agy-powertools`** | Extended utilities and power-user tools for Antigravity |
| **`agystack`** | Core stack and workflow bundle for Antigravity |
| **`oil-agy-title`** | Title and UI enhancement plugin for Antigravity |
| **`llm-wiki`** | Obsidian second-brain / knowledge vault maintainer plugin for Antigravity |

*(Full upstream repository URLs are maintained in `list_plugins.md`.)*

---

## 🗂️ Directory Structure

```text
agy_market_plugins/
├── .agent/
│   └── workflows/
│       ├── add-market-plugin.md       # Slash command: /add-market-plugin
│       ├── install-market-plugin.md   # Slash command: /install-market-plugin
│       └── update-market-plugins.md   # Slash command: /update-market-plugins
├── scripts/
│   ├── clone.bat                      # Windows CMD clone script from list_plugins.md
│   ├── clone.ps1                      # Windows PowerShell clone script from list_plugins.md
│   ├── clone.sh                       # Git Bash / WSL / Linux / macOS clone script
│   ├── update.bat                     # Windows CMD sync script
│   ├── update.ps1                     # Windows PowerShell sync script
│   └── update.sh                      # Git Bash / WSL / Linux / macOS sync script
├── {plugins}/
├── list_plugins.md                    # Manifest of upstream plugin Git URLs
├── .gitignore                         # Ignores cloned plugin folders, *.bak, and OS files
├── AGENTS.md                          # Workspace rules & SOPs for Antigravity Agent
└── README.md
```

---

## 🚀 Cloning Plugins on a New Machine

After cloning `agy_market_plugins`, run the clone script for your environment to download all plugins listed in `list_plugins.md`:

- **Windows (PowerShell):**
  ```powershell
  .\scripts\clone.ps1
  ```
- **Windows (CMD / Double-click):**
  ```bat
  scripts\clone.bat
  ```
- **Git Bash / WSL / Linux / macOS:**
  ```bash
  bash scripts/clone.sh
  ```

---

## 🔄 Syncing Upstream Updates

All sync scripts live inside `scripts/` and automatically target the workspace root (`agy_market_plugins`). They run `git fetch --all --prune` and `git pull --ff-only`, skipping any repository that has uncommitted local changes.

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

- **`/update-market-plugins`** — Bootstraps missing plugins if needed, runs the sync script for your OS, inspects skipped or diverged repositories, checks manifest inventory, and outputs a summary table
- **`/install-market-plugin <plugin-name>`** — Ensures the plugin is cloned, syncs it, inspects its `README.md` and assets, creates `.bak` backups before overwriting files, and installs it into your global or local Antigravity setup
- **`/add-market-plugin <git-url>`** — Clones a new plugin repository into the workspace, registers it in `list_plugins.md`, `.gitignore`, `README.md`, and `AGENTS.md`, and commits/pushes the workspace metadata changes to GitHub

---

## ➕ Adding a New Plugin

1. Clone the upstream repository directly into `agy_market_plugins/`:
   ```bash
   git clone <repository-url>
   ```
2. Add `<plugin-folder>/` to `.gitignore` so nested `.git` directories are not tracked in the workspace repo.
3. Add the repository entry to `list_plugins.md`, and add the plugin entry to `README.md` and `AGENTS.md`, then commit and push the workspace metadata updates.
4. Run `.\scripts\update.ps1` (or `bash scripts/update.sh`) to verify syncing works cleanly.

## 📄 License
This project is licensed under the **MIT License**. See the [`LICENSE`](LICENSE) file for full details.
