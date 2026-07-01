# Experiment Queue

This file is agent-maintained by default.

The human may add requests or override priorities, but should not need to manually design the queue before the first execution loop.

## Current Gate

Agent should infer this from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.

- Gate:
- Why it matters:
- Decision this gate should enable:

## User Requests

Use this section when the human wants a specific experiment or constraint.

- [Optional user request]

## Agent Queue

### E0 - Initialize Execution State

Status: pending

Purpose:

- Confirm that the project has enough state to begin execution.

Actions:

- Read `RESEARCH_BRIEF.md`, `PROJECT_CONTRACT.md`, `REMOTE_EXECUTION.md`, and `SNAPSHOT.md`.
- Identify the first gate-driving task.
- Replace this placeholder queue with project-specific experiments.

Success Criteria:

- The next experiment has a clear purpose, command path, success criteria, and artifact path.

Artifacts:

- `SNAPSHOT.md`

## Queue Rules

- Prefer experiments that decide a gate.
- Treat this file as the working plan for the closed loop: plan, build, run, observe, analyze, re-plan.
- Each active experiment should name the decision it can unlock.
- Run local smoke checks before remote jobs.
- Keep expensive experiments behind clear success criteria.
- Update this file after each meaningful result.
- Move completed or obsolete experiments into a short archive section below.

## Archive

Completed or abandoned experiments go here with one-line outcomes.
