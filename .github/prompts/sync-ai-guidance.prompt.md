---
name: sync-ai-guidance
description: Align repository AI guidance files after tooling or workflow changes.
agent: agent
---
# Sync repository AI guidance

Compare and align the repository AI guidance files:

- AGENTS.md
- CLAUDE.md
- .github/copilot-instructions.md
- .github/instructions/*.instructions.md
- .claude/rules/*.md

Requirements:

- Keep the always-on files policy-aligned without duplicating every file-specific rule.
- Move language-specific rules into file-based instructions when possible.
- Call out any rule that appears in only one file but should be shared.