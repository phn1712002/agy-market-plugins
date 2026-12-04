# AGENTS.md — Antigravity Market Plugins (`agy-market-plugins`)

## 1. Workspace Overview
`agy-market-plugins` is a personal, centralized staging and management hub for **Antigravity (`agy`)** plugins. Each plugin subdirectory is an independent Git clone excluded from the root repository via `.gitignore`.

### Directory Layout
- `.agent/workflows/` — Slash commands (`/update-market-plugins`, `/install-market-plugin`, `/add-market-plugin`)
- `scripts/` — Cross-platform upstream sync scripts (`update.ps1`, `update.bat`, `update.sh`) and bootstrap clone scripts (`clone.ps1`, `clone.bat`, `clone.sh`)
- `agy-byom/` — Bring Your Own Model integration plugin
- `agy-fast/` — Performance and speed optimization plugin
- `agy-powertools/` — Extended utilities and power-user tools
- `agystack/` — Core stack and workflow bundle
- `oil-agy-title/` — Title and UI enhancement plugin
- `llm-wiki/` — Obsidian second-brain / knowledge vault plugin (embedded; no separate upstream repo)
- `list_plugins.md` — Source repository manifest used to bootstrap/clone plugins on a new machine
- `.gitignore` — Excludes cloned plugin directories, `*.bak`, and OS artifacts
- `README.md` & `AGENTS.md` — Workspace documentation and agent rules

---

## 2. Core Agent Guardrails
When operating inside this workspace, Antigravity **MUST** obey these rules:

1. **Upstream Read-Only Policy:** Never modify files inside plugin subdirectories (`agy-*`, `agystack`, `oil-agy-title`) unless explicitly asked to apply a local patch. Keep working trees clean so `git pull --ff-only` succeeds. Exception: `llm-wiki/` has no upstream repo and no `.git` — its files are committed directly into this workspace repository, so it is safe (and expected) to edit and commit changes there.
2. **Inspect Before Executing:** Always read a plugin's `README.md`, `INSTALL.md`, `package.json`, `pyproject.toml`, or `install.*` scripts before running any setup or installation commands.
3. **Sync Before Installing:** Ensure the target plugin clone exists locally (bootstrap via `scripts/clone.*` if missing) and is up to date (`git -C <plugin-dir> pull --ff-only`) before installing or updating it into Antigravity.
4. **Backup & Confirm:**
   - Create a `.bak` backup before overwriting any existing Antigravity config, rule, workflow, or skill file.
   - Ask for user confirmation before destructive actions (`git reset --hard`, overwriting configs, installing global system packages, or modifying `PATH`/env vars).
5. **Clean Root Git History:** Never commit nested plugin directories as gitlinks/submodules. Only track workspace metadata (`AGENTS.md`, `README.md`, `list_plugins.md`, `.gitignore`, `.agent/`, `scripts/`).

---

## 3. Standard Operations

### A. Bootstrap / Clone Missing Plugins from `list_plugins.md`
When setting up on a new machine or restoring missing plugin folders:
- **Windows (PowerShell):** `.\scripts\clone.ps1`
- **Windows (CMD):** `scripts\clone.bat`
- **Git Bash / WSL / Unix:** `bash scripts/clone.sh`

### B. Sync All Upstream Repositories (`/update-market-plugins`)
All sync scripts reside in `scripts/` and automatically target the parent workspace root (`agy-market-plugins`):
- **Windows (PowerShell):** `.\scripts\update.ps1`
- **Windows (CMD):** `scripts\update.bat`
- **Git Bash / WSL / Unix:** `bash scripts/update.sh`

*(Note: `.agent` and `scripts` will naturally report `[SKIP]` as they are workspace folders, not Git repos.)*

### C. Add a New Plugin (`/add-market-plugin <git-url>`)
1. Clone into workspace root: `git clone <repo-url> <plugin-dir>`.
2. Append `<plugin-dir>/` to `.gitignore`.
3. Add the repository entry to `list_plugins.md`, and register `<plugin-dir>` with a short description in `README.md` and Section 1 of `AGENTS.md`.
4. Stage and commit only workspace metadata:
   ```bash
   git add .gitignore list_plugins.md README.md AGENTS.md
   git commit -m "docs: add <plugin-dir> to marketplace workspace"
   ```
5. Push to `origin` (confirm with user if working tree has unrelated changes).

### D. Install a Plugin (`/install-market-plugin <plugin-dir>`)
1. **Sync:** Ensure `<plugin-dir>` is cloned and clean (`git -C <plugin-dir> status --porcelain`), then run `git -C <plugin-dir> fetch --all --prune && git -C <plugin-dir> pull --ff-only`.
2. **Inspect:** Read `<plugin-dir>/README.md` and scan for:
   - **Antigravity assets:** `.agent/`, `rules/`, `workflows/`, `skills/`, `AGENTS.md`, `*.yaml`, `*.json`
   - **Dependencies/Scripts:** `package.json`, `pyproject.toml`, `requirements.txt`, `Makefile`, `install.ps1`, `install.sh`
3. **Scope & Backup:** Confirm target scope (**global** Antigravity config vs. **local** project path) if ambiguous, and back up any conflicting target files as `*.bak`.
4. **Install & Verify:** Execute the documented installation steps, verify exit code `0` and destination files, and report installed paths plus any required post-install actions (API keys, env vars, restart).