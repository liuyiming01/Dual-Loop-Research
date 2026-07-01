# Example Root AGENTS.md

This root contains multiple research workspaces.

## Rules

- `DualLoopResearch/` contains reusable framework templates.
- `Work_with_AI/` contains Dialogue Loop artifacts.
- `Codex/AutoProject/` contains active Codex execution projects.
- `ClaudeCode/AutoProject/` contains historical or Claude Code projects.
- Do not modify historical projects unless explicitly requested.
- For a new Codex research project, create a new directory under `Codex/AutoProject/` and copy templates from `DualLoopResearch/templates/`.
- New projects should preserve source research documents under `docs/research_versions/`.
- `EXPERIMENT_QUEUE.md` is agent-maintained unless the user overrides it.
- Execution projects should follow the closed loop: read state, plan, build, smoke test, sync, run, observe, analyze, update state, re-plan.
