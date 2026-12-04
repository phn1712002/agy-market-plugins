---
description: Inspect, sync, and install one or more Antigravity plugins from the local marketplace folder
---

# Workflow: Install Market Plugin (`/install-market-plugin`)

Run this workflow when the user specifies a plugin name (or asks to install all plugins) from `agy-market-plugins` into their Antigravity environment.

## Steps

1. **Identify Target Plugin(s):**
   - Check the user's prompt for target plugin folder name(s) (e.g., `agy-byom`, `agy-fast`, `agy-powertools`, `agystack`, `oil-agy-title`).
   - If no plugin name was specified, list available plugins from `list_plugins.md` (and local folders in `agy-market-plugins` excluding `.agent` and `scripts`) and ask the user which one(s) to install.

2. **Ensure Local Clone Exists & Sync Repository:**
   - If `<plugin-dir>` is missing locally (e.g., on a fresh workspace clone), run `.\scripts\clone.ps1` (Windows) or `bash scripts/clone.sh` (Unix/Git Bash) to bootstrap missing repositories from `list_plugins.md`.
   - Check if the working tree is clean (`git -C <plugin-dir> status --porcelain`). If clean, run `git -C <plugin-dir> fetch --all --prune` and `git -C <plugin-dir> pull --ff-only` so the latest version is installed. If dirty, warn the user before pulling.

3. **Inspect Plugin Manifest & Documentation:**
   - Read `<plugin-dir>/README.md` (and `INSTALL.md` if present) thoroughly.
   - Scan `<plugin-dir>` for:
     - **Antigravity assets:** `.agent/`, `rules/`, `workflows/`, `skills/`, `AGENTS.md`, `*.yaml`, `*.json`
     - **Scripts & packages:** `package.json`, `pyproject.toml`, `requirements.txt`, `install.ps1`, `install.sh`, `Makefile`
   - Do **not** blindly execute install scripts without reading their contents first.

4. **Confirm Scope & Backup Existing Configs:**
   - Determine whether the plugin installs **globally** (user's Antigravity global config/rules directory) or **locally** (into a specific target project path). Ask the user if ambiguous.
   - Before overwriting any existing Antigravity config, rule, or workflow file, create a `.bak` backup copy and ask for confirmation if destructive changes are required.

5. **Execute Installation:**
   - Follow the exact installation steps documented in the plugin's `README.md`.
   - Install required runtime dependencies (`npm install`, `pip install`, etc.) if applicable.
   - Copy or link Antigravity rules, workflows, skills, or configs to their destination paths.

6. **Verify & Report:**
   - Verify that copied files, binaries, or dependencies are in place and exited cleanly (`0`).
   - Summarize what was installed, where files were placed, and any post-install actions needed (e.g., setting environment variables/API keys or restarting Antigravity).