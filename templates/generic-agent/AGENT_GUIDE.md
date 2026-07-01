# Agent Guide

This project follows Dual-Loop Research.

## Read First

1. `PROJECT_CONTRACT.md`
2. `RESEARCH_BRIEF.md`
3. `SNAPSHOT.md`
4. `EXPERIMENT_QUEUE.md`
5. `REMOTE_EXECUTION.md`

## Main Rule

Local files are the source of truth. Remote machines are for execution only.

## Work Loop

Default cycle:

```text
Read state -> Plan -> Build -> Smoke test -> Sync -> Run -> Observe -> Analyze -> Update state -> Re-plan
```

1. Infer the active gate from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.
2. Choose the next gate-driving task.
3. If `EXPERIMENT_QUEUE.md` is generic, replace it with a project-specific queue.
4. Edit locally.
5. Verify locally with the narrowest useful check.
6. Sync to remote if needed.
7. Run the experiment according to `REMOTE_EXECUTION.md`.
8. Pull artifacts to local `outputs/`.
9. Analyze the result against the current gate.
10. Update `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, and `ARTIFACT_INDEX.md`.
11. Re-plan and continue unless an interruption gate is reached.

## Interruption Gates

- destructive actions;
- large downloads;
- credential use;
- expensive jobs;
- scientific direction changes;
- killing processes;
- major research-version changes;
- final objective reached.
