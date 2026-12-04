# LLM Wiki Rules & Operational Guidelines

These rules apply whenever the `llm-wiki` plugin is active.

## Three-Layer Vault Architecture

An LLM Wiki vault is strictly partitioned into three layers:
1. **Layer 1: `raw/` (Immutable Sources)**
   - The user places source documents (PDFs, markdown notes, articles, images) in `raw/`.
   - **Agents must NEVER edit, overwrite, or delete files in `raw/`.** `raw/` is read-only.
2. **Layer 2: `wiki/` (Agent-Owned Knowledge Base)**
   - The agent creates, maintains, and cross-references pages in `wiki/`.
   - Structure:
     - `wiki/index.md`: Catalog of all wiki pages grouped by category.
     - `wiki/log.md`: Append-only chronological operational log.
     - `wiki/entities/`: People, organizations, places, products.
     - `wiki/concepts/`: Ideas, theories, frameworks.
     - `wiki/sources/`: One summary page per ingested source in `raw/`.
     - `wiki/comparisons/`: Cross-source analysis and contrasts.
     - `wiki/synthesis/`: High-level overviews and syntheses.
3. **Layer 3: Schema (`AGENTS.md` / `CLAUDE.md`)**
   - Defines the conventions and frontmatter rules for the specific vault.

## Required Frontmatter

Every markdown page in `wiki/` must begin with YAML frontmatter:

```yaml
---
title: <Title>
category: entity | concept | source | comparison | synthesis
summary: <one-line summary>
tags: [tag1, tag2]
sources: <integer count of sources referencing this page>
updated: YYYY-MM-DD
---
```

For source summaries in `wiki/sources/`, also include:
```yaml
source_path: raw/<path>
source_date: YYYY-MM
authors: [author1, author2]
ingested: YYYY-MM-DD
```

## Key Workflows & Invariants

1. **User Confirmation on Ingest**: Before writing new source summaries and modifying related entity/concept pages, present the TL;DR, key claims, affected pages, and any detected contradictions to the user. Proceed with writes only after the user confirms or adjusts.
2. **Catalog & Log Maintenance**:
   - Whenever a page is added or removed, update `wiki/index.md`.
   - After completing an operation (ingest, lint, query file-back), append an entry to `wiki/log.md` with format: `## [YYYY-MM-DD] <op> | <title>`.
3. **Wikilink Syntax**: Use Obsidian standard `[[filename]]` or `[[category/filename|Display Text]]` wikilinks for all cross-references.
4. **Non-Destructive Linting**: When running `/wiki-lint`, report issues (orphans, broken links, stale pages, contradictions) with suggested remediations. Do not silently rewrite user knowledge.
