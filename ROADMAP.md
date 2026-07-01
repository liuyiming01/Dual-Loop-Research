# Roadmap

## v0.1 - Draft Protocol

- Bilingual README.
- Core concept documents.
- Universal project templates.
- Codex and Claude Code adapters.
- Remote GPU execution templates.

## v0.2 - Dialogue-First Usability

- Make Quick Start begin with the Dialogue Loop.
- Add research document versioning.
- Make `PROJECT_CONTRACT.md` usable by default.
- Make `EXPERIMENT_QUEUE.md` agent-owned by default.
- Add a simple status convention.

## v0.3 - Public README and Simpler Core

- Rewrite README files for public GitHub readers.
- Reduce Dialogue Loop output to one active `RESEARCH_BRIEF.md`.
- Remove required `HANDOFF.md` and `RESEARCH_INDEX.md`.
- Remove agent-maintained status files.
- Use native agent status surfaces and `status.sh` instead of a bundled monitor.

## v0.4 - Execution Loop Contract

- Add a visual overview for the public README.
- Define the closed execution loop contract.
- Propagate the loop contract into docs and agent templates.
- Keep monitoring out of scope unless a future implementation is clearly tool-neutral.

## v0.5 - Bootstrap Tool

- Add `bin/dlr-init` for one-command project initialization.
- Add remote profile templates for private server configuration.
- Update README Quick Start around the bootstrap path.
- Validate that generated projects remain outside the framework repo.

## v0.6 - First Real Project Trial

- Use the framework on one real research project.
- Record friction points.
- Update templates based on actual agent behavior.
- Add a compact example project after the first full loop.

## v0.7 - Optional Skills

Only after the documents are stable:

- `dual-loop-retro`: extract reusable framework lessons from a finished loop.
- `dual-loop-status`: summarize current project state without launching experiments.

## v1.0 - Public Release

- Add a license.
- Add contribution guidelines.
- Add a tested example project.
- Document compatibility with Codex, Claude Code, and at least one generic agent tool.
