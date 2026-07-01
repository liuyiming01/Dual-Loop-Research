# Agent Adapters

Dual-Loop Research keeps the research contract tool-neutral and uses small adapter files for specific agents.

## Codex

Use:

- `AGENTS.md`

Put durable project conventions here:

- project purpose;
- cold-start order;
- allowed and forbidden actions;
- local and remote rules;
- verification commands;
- reporting norms.

## Claude Code

Use:

- `CLAUDE.md`

Recommended pattern:

```md
@AGENTS.md

## Claude Code Notes

[Only Claude-specific details here.]
```

This avoids maintaining two separate contracts.

## Generic Agents

Use:

- `AGENT_GUIDE.md`

This should be a plain-language cold-start guide for tools that do not have a standard project instruction filename.

## Adapter Rule

Keep general research rules in the universal contract.

Only put tool-specific behavior in adapters.

Examples:

- Codex uses `AGENTS.md`.
- Claude Code may use `CLAUDE.md` and imports.
- A browser-based agent may need a prompt that explicitly lists the files to read.

