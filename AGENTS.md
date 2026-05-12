# Shared AI Project Guidance

## Working agreements

- Treat this repository as a Node.js repository first.
- Keep Copilot, Claude, and Codex aligned on the same repository standards.
- Treat repository instruction files as the source of truth for project conventions.
- Preserve existing style unless there is a clear repository-level reason to change it.
- Avoid unnecessary dependencies and destructive commands unless they are explicitly required.

## Quality bar

- Prefer the repository package manager and lockfile instead of ad hoc installs.
- Run the repository lint and test scripts after meaningful JavaScript or configuration changes.
- Keep package scripts, docs, and generated outputs consistent when behavior changes.

## Freshness and source selection

- When tools, libraries, SDKs, templates, setup steps, integrations, or version compatibility may be outdated, verify against current official documentation first.
- Prefer primary sources over summaries: official docs, vendor docs, release notes, or source repositories.
- For tool discovery, use official docs first and then active GitHub repositories with recent maintenance and low-conflict integration paths.
- For recency-sensitive or ecosystem-sensitive questions, compare multiple current sources instead of trusting stale memory or a single summary.

## Web and research workflow

- Use lightweight fetch or documentation reads for public static sources.
- If a task depends on login state, dynamic rendering, or browser-only behavior, prefer a browser-backed workflow over brittle static scraping.
- Prefer Google Chrome for browser-backed workflows on this machine.
- For application or installer downloads, prefer the official vendor site or the official GitHub Releases page before third-party mirrors.
- When validating external claims, capabilities, or setup guidance, cite the underlying source in your working notes or change summary.

## Windows conventions

- Prefer PowerShell-compatible commands on this machine.
- Prefer g for text search and d for file discovery when available.
- If GitHub HTTPS clone or raw access is blocked, prefer the existing ghclone and ghraw fallbacks.

## Synchronization rule

- Keep AGENTS.md, CLAUDE.md, and .github/copilot-instructions.md synchronized at a policy level.
- Put task-specific or file-specific rules in .github/instructions/*.instructions.md and .claude/rules/*.md instead of bloating the always-on files.