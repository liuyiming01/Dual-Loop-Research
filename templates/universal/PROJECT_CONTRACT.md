# Project Contract

This default contract is designed to work for most research projects. Edit only the project-specific sections that truly need customization.

## Purpose

Execute the research described in `RESEARCH_BRIEF.md` through low-interaction agent loops while preserving human control over scientific direction.

## Source of Truth

Rules:

- Local files are canonical.
- Remote servers are execution-only.
- Do not hand-edit remote code.
- Pull important outputs back to local `outputs/`.
- Preserve historical research documents under `docs/research_versions/`.
- Keep `RESEARCH_BRIEF.md` current and concise.

Optional paths:

- Local project root: `[fill if useful]`
- Remote project root: `[defined in REMOTE_EXECUTION.md]`

## Agent Autonomy

The agent may:

- edit project code, configs, scripts, and documentation;
- add tests and small smoke checks;
- create or update `EXPERIMENT_QUEUE.md`;
- choose the next gate-driving task;
- deploy managed files to remote using the declared sync method;
- submit normal-size experiments according to `REMOTE_EXECUTION.md`;
- pull artifacts back to local `outputs/`;
- update `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, `ARTIFACT_INDEX.md`, and `DECISION_LOG.md`;
- propose updates to `RESEARCH_BRIEF.md` after evidence changes the research story.

## Execution Loop Contract

Default loop:

```text
Read state -> Plan -> Build -> Smoke test -> Sync -> Run -> Observe -> Analyze -> Update state -> Re-plan
```

Rules:

- Every loop should be tied to the current gate in `RESEARCH_BRIEF.md`.
- If `EXPERIMENT_QUEUE.md` is generic or stale, replace it with a project-specific queue inferred from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.
- Choose one gate-driving task at a time.
- Prefer narrow local checks before remote jobs.
- Use the remote server according to `REMOTE_EXECUTION.md`.
- Pull important logs, metrics, summaries, and checkpoints back to local `outputs/`.
- Update `SNAPSHOT.md` and `EXPERIMENT_QUEUE.md` before reporting or starting the next loop.
- Continue autonomously after a successful state update unless a human approval gate is reached.

## Human Approval Required

The agent must ask before:

- changing the core research claim, target venue, or project direction;
- replacing the current research version;
- deleting data, checkpoints, or remote outputs;
- launching unusually expensive jobs;
- downloading large models or datasets;
- using credentials, tokens, or private services;
- modifying unrelated projects;
- killing processes;
- changing remote environment packages in a way that may affect other users;
- publishing, uploading, or sharing artifacts externally.

## Experiment Queue Ownership

`EXPERIMENT_QUEUE.md` is agent-maintained by default.

The human may:

- add a requested experiment;
- mark a gate as important;
- override priorities;
- pause or stop execution.

If the human has not specified a queue, the agent should infer the next queue from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.

## Research Versioning

- `docs/research_versions/` stores source versions.
- `RESEARCH_BRIEF.md` is the current execution-facing brief.
- `SNAPSHOT.md` is live progress, not a research source version.
- The agent may propose a new source version but should not create a major new version without human confirmation.

## Verification Defaults

Use the narrowest useful verification before remote execution.

Suggested local checks:

```bash
pytest -q
```

If no tests exist:

```bash
python -m compileall .
```

For data or prompt pipelines, generate a tiny sample and inspect the output before launching a full run.

Remote smoke should be small enough to fail fast before expensive experiments.

## Reporting

After each loop, report:

- what changed;
- what ran;
- where it ran;
- key result or failure cause;
- files updated;
- recommended next step;
- whether human input is required.
