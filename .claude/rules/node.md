---
description: Shared Node.js repository standards for Claude-compatible tools.
paths:
  - '**/*.js'
  - '**/*.cjs'
  - '**/*.mjs'
  - 'package.json'
---
# Shared Node repository standards

- Prefer existing package scripts and lockfile conventions.
- Reuse existing dependencies and utilities before introducing new packages.
- Verify runtime and setup changes against current project docs and scripts.