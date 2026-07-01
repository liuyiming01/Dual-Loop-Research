# Artifact Contract

Dual-Loop Research uses files as the shared memory between humans and agents.

This document defines the recommended minimum contract.

## Core Files

| File | Purpose |
|---|---|
| `AGENTS.md` | Agent-facing project instructions. Canonical for Codex. |
| `CLAUDE.md` | Claude Code adapter, often importing `AGENTS.md`. |
| `RESEARCH_BRIEF.md` | Stable research objective and story. |
| `PROJECT_CONTRACT.md` | Permissions, verification rules, and boundaries. |
| `SNAPSHOT.md` | Current live state, latest results, and next recommended step. |
| `EXPERIMENT_QUEUE.md` | Runnable experiments, gates, and success criteria. |
| `DECISION_LOG.md` | Important decisions and why they were made. |
| `REMOTE_EXECUTION.md` | Server, GPU, sync, and remote execution details. |
| `ARTIFACT_INDEX.md` | Where important outputs, logs, and reports live. |

## Stable vs Live Documents

Stable documents change slowly:

- `RESEARCH_BRIEF.md`
- `PROJECT_CONTRACT.md`
- `REMOTE_EXECUTION.md`

Live documents change often:

- `SNAPSHOT.md`
- `EXPERIMENT_QUEUE.md`
- `DECISION_LOG.md`
- `ARTIFACT_INDEX.md`

## Update Rules

After every nontrivial execution loop:

- update `SNAPSHOT.md`;
- update `EXPERIMENT_QUEUE.md` if priorities changed;
- update `DECISION_LOG.md` if a gate was passed, failed, or redefined;
- update `ARTIFACT_INDEX.md` if new important outputs were produced.

## Keep It Small

The contract should be short enough that an agent can read it at every cold start.

If a document grows too long:

- move stable background into `docs/`;
- keep the project root file as an index;
- put long logs in `outputs/`, not in `SNAPSHOT.md`.
