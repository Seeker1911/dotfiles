---
name: refresh
description: Reload agent instructions when the user explicitly asks to refresh them.
disable-model-invocation: true
---

Read the global instructions from ~/.codex/AGENTS.md in Codex or ~/.claude/CLAUDE.md in Claude Code.
From the repository root through the current directory, reread the applicable project instructions.
In Codex, use the first available file per directory in this order: AGENTS.override.md, AGENTS.md, CLAUDE.md.
In Claude Code, read CLAUDE.md. Apply the repository root CLAUDE.local.md last if present.
Briefly confirm which files you read.
