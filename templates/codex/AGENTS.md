# AGENTS.md

Read this first on a cold start.

## Project

[Project name and one-sentence purpose.]

## Cold Start

Read in this order:

1. `PROJECT_CONTRACT.md`
2. `RESEARCH_BRIEF.md`
3. `SNAPSHOT.md`
4. `EXPERIMENT_QUEUE.md`
5. `REMOTE_EXECUTION.md`
6. `ARTIFACT_INDEX.md`

## Operating Mode

Default mode: low-interaction execution.

Continue autonomously unless:

- a human scientific decision is required;
- remote access or credentials are blocked;
- a destructive action is needed;
- the project contract requires approval;
- the current gate is complete.

## Source of Truth

- Local repository is canonical.
- Remote server is execution-only.
- Do not hand-edit remote code.
- Pull important outputs back to local `outputs/`.

## Execution Loop

Default cycle:

```text
Read state -> Plan -> Build -> Smoke test -> Sync -> Run -> Observe -> Analyze -> Update state -> Re-plan
```

1. Infer the active research gate from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.
2. Choose one gate-driving task from `EXPERIMENT_QUEUE.md`.
3. If the queue is generic or stale, replace it with a project-specific queue first.
4. Edit locally.
5. Verify locally with the narrowest useful smoke check.
6. Deploy using `sync.sh` or the declared sync method.
7. Run remotely according to `REMOTE_EXECUTION.md` when GPU execution is needed.
8. Pull artifacts back to local `outputs/`.
9. Analyze the result against the current gate.
10. Update `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, `ARTIFACT_INDEX.md`, and `DECISION_LOG.md` when relevant.
11. Re-plan the next task and continue autonomously unless an interruption gate is reached.

Interruption gates:

- blocked credentials, remote access, datasets, models, quota, or storage;
- destructive actions or unusually expensive jobs;
- evidence requiring a major scientific pivot or system redesign;
- final objective reached and a report is ready.

## Verification

Local default:

```bash
[pytest -q]
```

Remote default:

```bash
[remote smoke command]
```

## Reporting Norm

Report:

- what changed;
- what ran and where;
- key metrics or failure cause;
- updated files;
- recommended next step;
- human decision needed, if any.

## Research Versioning

- Preserve historical source documents under `docs/research_versions/`.
- Keep `RESEARCH_BRIEF.md` as the current execution-facing brief.
- Use `SNAPSHOT.md` for live progress.
- Propose major research-version changes to the human before creating them.
