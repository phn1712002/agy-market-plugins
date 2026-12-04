# LLM Wiki Plugin for Antigravity

An Antigravity plugin that turns your AI assistant into a disciplined knowledge base maintainer, inspired by Andrej Karpathy's LLM Wiki pattern. It incrementally builds, cross-references, and curates an interlinked Obsidian vault as you feed it sources.

## Core Principle: Compounding Knowledge

Instead of standard RAG (retrieve fragments at query time, synthesize from scratch, forget), LLM Wiki is **compounding**:
- Sources are ingested once and integrated into a persistent markdown knowledge base.
- Entities, concepts, synthesis pages, and contradictions evolve over time.
- The knowledge graph is already built and validated when you query.

> **Obsidian is the IDE. Antigravity is the programmer. The wiki is the codebase.**

---

## Vault Architecture (Three Layers)

```
vault/
├── raw/                    # Layer 1 — IMMUTABLE source of truth (articles, PDFs, data)
│   └── assets/             # Downloaded images and assets
├── wiki/                   # Layer 2 — Agent-owned knowledge base
│   ├── index.md            # Content catalog (updated on every ingest)
│   ├── log.md              # Append-only chronological timeline
│   ├── entities/           # People, organizations, places, products
│   ├── concepts/           # Ideas, theories, frameworks
│   ├── sources/            # One summary page per ingested source
│   ├── comparisons/        # Cross-source analysis and comparisons
│   └── synthesis/          # High-level overviews and theses
├── CLAUDE.md               # Schema + conventions for Claude Code
└── AGENTS.md               # Schema + conventions for Antigravity, Cursor, Codex
```

---

## Skills & Slash Commands

| Command / Skill | Description                                                                                        |
| :-------------- | :------------------------------------------------------------------------------------------------- |
| `/wiki-init`    | Bootstrap a fresh LLM Wiki vault with 3-layer structure, schema, and templates                     |
| `/wiki-ingest`  | Ingest a source from `raw/` into `wiki/`, updating 5–15 relevant pages with user confirmation      |
| `/wiki-query`   | Query the wiki (index-first lookup, synthesis, wikilink citations, and option to file back)        |
| `/wiki-lint`    | Perform mechanical and semantic health checks (orphans, broken links, stale pages, contradictions) |
| `/wiki-log`     | View chronological operational history from `wiki/log.md`                                          |
| `llm-wiki`      | Core guide and workflow instructions for managing the Obsidian second brain                        |

---

## Specialized Sub-Agents

- **`wiki-ingestor`**: Reads incoming sources, proposes TL;DR and affected pages, checks for contradictions, and updates the knowledge graph upon user approval.
- **`wiki-librarian`**: Consults `index.md`, traverses wikilinks, synthesizes cited answers, and files valuable research back into the wiki.
- **`wiki-linter`**: Runs multi-pass audits (mechanical link/orphan analysis + semantic contradiction and drift detection).

---

## Getting Started

1. **Initialize a vault**:
   ```
   /wiki-init ./my-vault --topic "AI Research"
   ```
2. **Add a source**:
   Copy a PDF or markdown document into `./my-vault/raw/`.
3. **Ingest the source**:
   ```
   /wiki-ingest ./my-vault/raw/paper.pdf
   ```
4. **Ask questions**:
   ```
   /wiki-query "What does the wiki say about sparse autoencoders?"
   ```
5. **Audit health**:
   ```
   /wiki-lint
   ```
