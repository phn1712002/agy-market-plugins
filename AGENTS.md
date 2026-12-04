# AGENTS.md — Antigravity Plugin Setup Workspace

## 1. Workspace Overview
This repository/folder (`agy-plugins-setup`) is a centralized staging and management hub for Antigravity (`agy`) plugins and extensions. Each first-level subdirectory is an independent Git repository cloned from upstream sources.

### Current Directory Structure
- `agy-byom/` — Bring Your Own Model integration plugin
- `agy-fast/` — Performance and speed optimization plugin
- `agy-powertools/` — Extended utilities and power-user tools for Antigravity
- `agystack/` — Core stack / workflow bundle for Antigravity
- `oil-agy-title/` — Title / UI enhancement plugin for Antigravity
- `update.bat` — Windows CMD batch script to sync all plugin repositories
- `update.ps1` — Windows PowerShell script to sync all plugin repositories
- `update.sh` — Cross-platform Bash script (Git Bash / WSL / Linux / macOS) to sync all plugin repositories

---

## 2. Agent Rules & Behavior
When operating inside this workspace, Antigravity MUST follow these rules:

1. **Read-Only Upstream Policy:** Never modify files inside individual plugin folders (`agy-*`, `agystack`, `oil-agy-title`) unless explicitly instructed to patch or configure a local override. Keep working trees clean so `git pull --ff-only` succeeds without conflicts.
2. **Inspect Before Installing:** Every plugin repository has its own structure (Node.js, Python, Go, PureBasic, shell scripts, or Antigravity rule/workflow files). Always inspect a plugin's `README.md`, `package.json`, `pyproject.toml`, `install.*`, or manifest files before executing any installation steps.
3. **Sync First:** Before installing or updating a plugin into the user's global/local Antigravity environment, ensure the local clone is up to date.
4. **Confirm Destructive or Global Actions:** Ask for confirmation before:
   - Overwriting existing Antigravity config files, rules, or workflows.
   - Installing global system packages or modifying PATH / environment variables.
   - Running `git reset --hard` on any plugin repository.

---

## 3. Syncing All Repositories
To pull the latest upstream changes across all plugin folders safely (fast-forward only, skipping repos with uncommitted changes):

- **Windows (PowerShell):**
  ```powershell
  .\update.ps1
  ```
- **Windows (CMD / Double-click):**
  ```bat
  update.bat
  ```
- **Git Bash / WSL / Unix:**
  ```bash
  bash update.sh
  ```

### Adding a New Plugin
1. Clone the plugin repository directly into `agy-plugins-setup/`:
   ```bash
   git clone <repo-url>
   ```
2. Update the directory list in Section 1 of this `AGENTS.md` file.
3. Re-run `update.ps1` / `update.sh` to verify sync compatibility.

---

## 4. Standard Installation Workflow (For Antigravity Agent)
When the user asks to **install**, **setup**, or **update** one or all plugins from this workspace into Antigravity:

### Step 1: Sync Latest Code
Run the appropriate sync script (`.\update.ps1` on Windows or `bash update.sh` in Bash) or `git -C <plugin-dir> pull --ff-only` for a specific plugin.

### Step 2: Detect Plugin Type & Requirements
Check the target plugin directory for:
- **Documentation:** `README.md`, `INSTALL.md`, `docs/`
- **Antigravity Native Assets:** `.agent/`, `rules/`, `workflows/`, `skills/`, `AGENTS.md`, `*.yaml` / `*.json` configs
- **Runtime / Dependencies:**
  - `package.json` → Check Node.js version, run `npm install` (or `pnpm`/`bun` if lockfile dictates) and build scripts if required.
  - `pyproject.toml` / `requirements.txt` → Check Python environment (`uv`, `pip`, or `venv`).
  - `Makefile` / `install.sh` / `install.ps1` → Review script contents before running.

### Step 3: Install & Link to Antigravity
- Follow the exact installation instructions specified in that plugin's `README.md`.
- If the plugin provides Antigravity rules, workflows, or skills, copy or symlink them into the target Antigravity configuration directory (global or project-specific, as requested by the user).
- Preserve existing user configurations by creating a `.bak` backup before overwriting any config file.

### Step 4: Verify Installation
- Confirm dependencies installed with exit code `0`.
- Verify expected binaries, CLI commands, or Antigravity config files exist in their destination paths.
- Report a concise summary of installed/updated plugins, target paths, and any required post-install steps (e.g., API keys, restarting Antigravity).