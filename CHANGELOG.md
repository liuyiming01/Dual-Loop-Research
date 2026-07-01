# Changelog

## v0.5-draft

- Added `bin/dlr-init`, a one-command bootstrap tool that turns a Dialogue Loop brief into an Execution Loop project.
- Added `docs/09_bootstrap.md` with the recommended project initialization workflow.
- Added `templates/profiles/REMOTE_EXECUTION.example.md` for private reusable remote-server profiles.
- Updated English and Chinese READMEs so Quick Start begins with Dialogue Loop distillation, then uses `dlr-init`.
- Clarified that real research projects should live outside the public framework repository.

## v0.4-draft

- Added a GitHub-renderable SVG overview diagram.
- Rewrote English and Chinese READMEs around the public project story, two-loop boundary, quick start, and remote GPU workflow.
- Defined the Execution Loop as a closed Agent Loop Engineering Research cycle: read state, plan, build, smoke test, sync, run, observe, analyze, update state, and re-plan.
- Propagated the loop contract into `docs/03_execution_loop.md`, `PROJECT_CONTRACT.md`, Codex, Claude Code, generic-agent, and experiment-queue templates.
- Kept monitoring out of scope and clarified status through native agent UI, project state files, and remote status scripts.

## v0.3-draft

- Rewrote English and Chinese READMEs as public GitHub-facing project pages.
- Simplified the Dialogue Loop to one active artifact: `RESEARCH_BRIEF.md`.
- Removed the extra default handoff, research-index, and status-file templates.
- Kept historical research versions under `docs/research_versions/` without requiring a separate index.
- Removed the built-in monitor; use native agent status surfaces plus `SNAPSHOT.md` and `status.sh`.
- Updated Codex, Claude Code, generic-agent, and remote-sync templates accordingly.

## v0.2-draft

- Reworked Quick Start to begin with the Dialogue Loop.
- Added `RESEARCH_INDEX.md` and research versioning guidance.
- Added `DIALOGUE_PROMPTS.md` for converting discussions or existing core documents into execution artifacts.
- Made `PROJECT_CONTRACT.md` default-usable with fewer required user edits.
- Reframed `EXPERIMENT_QUEUE.md` as agent-maintained by default.
- Experimented with lightweight status conventions and research-versioning docs.

## v0.1-draft

- Created the initial Dual-Loop Research protocol.
- Added English and Chinese READMEs.
- Added core docs for the Dialogue Loop, Execution Loop, artifact contracts, remote execution, agent adapters, and maintenance.
- Added universal templates for research projects.
- Added Codex, Claude Code, and generic-agent adapter templates.
- Added minimal remote sync and status script templates.
