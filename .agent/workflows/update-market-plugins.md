---
description: Sync and update all cloned Antigravity plugin repositories in the marketplace staging folder
---

# Workflow: Update Market Plugins (`/update-market-plugins`)

Run this workflow to bootstrap missing clones from `list_plugins.md` and safely pull the latest upstream changes across all plugin repositories in `agy-market-plugins`.

## Steps

1. **Bootstrap Missing Plugins (If Any):**
   - Compare local folders against `list_plugins.md`.
   - If any registered plugin directory is missing locally, run the clone script first:
     - **Windows (PowerShell / CMD):** `.\scripts\clone.ps1` (or `scripts\clone.bat`)
     - **Git Bash / WSL / Linux / macOS:** `bash scripts/clone.sh`

2. **Detect OS & Run Sync Script:**
   - On **Windows (PowerShell / CMD)**: Execute `.\scripts\update.ps1` (or `scripts\update.bat` if PowerShell execution is restricted).
   - On **Git Bash / WSL / Linux / macOS**: Execute `bash scripts/update.sh`.

3. **Analyze Sync Output:**
   - Parse the terminal output for `[OK]`, `[WARN]`, `[SKIP]`, and `[FAIL]` statuses.
   - Note that non-repo folders such as `.agent` and `scripts` will report `[SKIP]`, which is expected.
   - If any plugin repository was skipped due to uncommitted local changes (`[WARN]`), run `git -C <plugin-dir> status` and `git -C <plugin-dir> diff` to inspect what changed locally, then report it to the user before taking any action.
   - If any repository failed fast-forward pull (`[FAIL]`), check `git -C <plugin-dir> status` and branch divergence (`git -C <plugin-dir> log --oneline --graph -n 5`) and ask the user how they want to resolve it.

4. **Check Manifest Inventory (`list_plugins.md`, `AGENTS.md`, `README.md`):**
   - Compare the current plugin subdirectories in `agy-market-plugins` with `list_plugins.md` and Section 1 of `AGENTS.md`.
   - If new plugin folders were added manually and are missing from `list_plugins.md`, `AGENTS.md`, or `.gitignore`, offer to update them.

5. **Summary Report:**
   - Present a concise summary table listing each plugin folder, its current branch/latest commit hash (`git -C <plugin-dir> rev-parse --short HEAD`), and its sync status (`Updated`, `Up-to-date`, `Cloned`, `Skipped`, or `Needs Attention`).