---
description: Clone a new upstream plugin repository into the workspace, register it in list_plugins.md/docs/gitignore, and push workspace updates to GitHub
---

# Workflow: Add Market Plugin (`/add-market-plugin`)

Run this workflow when the user provides a Git repository URL and asks to add it to `agy-market-plugins` and push the workspace changes to GitHub.

## Steps

1. **Parse Repository URL & Target Folder Name:**
   - Extract the Git URL from the user's prompt.
   - Determine the target folder name (default to the repository name without `.git`, unless the user specifies a custom folder name).
   - Check if `<folder-name>/` already exists in the workspace root (`agy-market-plugins`). If it exists, stop and ask the user before overwriting or re-cloning.

2. **Clone Upstream Plugin Repository:**
   - Run `git clone <repo-url> <folder-name>` inside the workspace root.
   - Read `<folder-name>/README.md` (if present) to get a brief, accurate description of what the plugin does.

3. **Update Workspace Manifests & `.gitignore`:**
   - Add `<folder-name>/` to `.gitignore` under the ignored plugin repositories section so nested `.git` folders are not tracked as gitlinks.
   - Add a new row with `<folder-name>`, `<repo-url>`, and its short description to `list_plugins.md`.
   - Add `<folder-name>` to the plugin list in `README.md` and `AGENTS.md`.

4. **Commit & Push Workspace Changes to GitHub:**
   - Stage only workspace metadata files:
```bash
git add .gitignore list_plugins.md README.md AGENTS.md
```
   - Commit with a clear message, e.g.: `docs: add <folder-name> plugin to marketplace`.
   - Ask for confirmation before running `git push` if there are unexpected untracked/modified files in the workspace; otherwise run `git push`.

5. **Report Summary:**
   - Confirm the cloned path, commit hash of the newly cloned plugin, updated `list_plugins.md` entry, workspace commit hash, and GitHub push status.