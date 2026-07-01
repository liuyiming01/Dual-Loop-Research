# Execution Loop

The Execution Loop is where an agent turns `RESEARCH_BRIEF.md` into code, experiments, evidence, and updated research state.

It is designed for low interaction. The human should not need to supervise every command once the current research gate and remote execution constraints are clear.

## Core Mechanism

The Execution Loop is a closed Agent Loop Engineering Research cycle:

```text
Read state -> Plan -> Build -> Smoke test -> Sync -> Run -> Observe -> Analyze -> Update state -> Re-plan
```

This loop is not a static task list. Each iteration should convert the latest evidence into the next best gate-driving action.

## Loop Invariants

Every iteration should preserve these invariants:

1. **Gate-driven**  
   The next task should help decide whether to continue, pivot, stop, or ask for human judgment.

2. **Local source of truth**  
   Source code, templates, notes, and durable state live locally. Remote servers execute jobs.

3. **Evidence before expansion**  
   Run narrow local checks and small remote smoke tests before expensive experiments.

4. **State is written back**  
   Results must update `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, and relevant artifact records before the agent reports or continues.

5. **Human interruption is rare but explicit**  
   The agent continues autonomously unless a defined interruption gate is reached.

## Cold Start Order

An agent should read:

1. `AGENTS.md` or the relevant adapter file.
2. `PROJECT_CONTRACT.md`.
3. `RESEARCH_BRIEF.md`.
4. `SNAPSHOT.md`.
5. `EXPERIMENT_QUEUE.md`.
6. `REMOTE_EXECUTION.md`.
7. `ARTIFACT_INDEX.md`.
8. Recent outputs or logs only when needed.

If `EXPERIMENT_QUEUE.md` is generic or stale, the agent should replace it with a project-specific queue inferred from `RESEARCH_BRIEF.md` and `SNAPSHOT.md`.

## Iteration Contract

Each loop should follow this contract:

1. **Read state**  
   Identify the current brief, active gate, latest result, blockers, and remote constraints.

2. **Plan**  
   Choose one gate-driving task and write or update the queue entry with purpose, command path, success criteria, and artifact path.

3. **Build**  
   Edit local code, configs, scripts, prompts, or docs needed for the task.

4. **Smoke test**  
   Run the narrowest useful local verification: unit test, compile check, tiny sample, dry run, or parser validation.

5. **Sync**  
   Deploy managed files to the remote server using the declared sync method.

6. **Run**  
   Launch the experiment according to `REMOTE_EXECUTION.md`, using Slurm or a direct GPU node as configured.

7. **Observe**  
   Pull logs, metrics, summaries, checkpoints, and other artifacts back to local `outputs/`.

8. **Analyze**  
   Decide what the result means for the current gate. Record failure causes, metrics, or uncertainty.

9. **Update state**  
   Update `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, `ARTIFACT_INDEX.md`, and `DECISION_LOG.md` when relevant.

10. **Re-plan or stop**  
   Continue to the next gate-driving task unless an interruption gate has been reached.

## Human Interruption Gates

The agent should continue autonomously unless one of these gates is reached:

- **Blocked gate**: remote access, credentials, model weights, datasets, storage, quota, or required human-only resources are missing.
- **Scientific gate**: the result invalidates the research direction, requires a major method change, or suggests a system redesign.
- **Approval gate**: destructive actions, unusually expensive jobs, private service usage, environment changes affecting other users, or process killing are needed.
- **Completion gate**: the current objective is satisfied and the agent should prepare a final evidence package and report.

## Experiment Queue Ownership

The agent owns `EXPERIMENT_QUEUE.md` by default.

The human may override priorities or add requests, but the agent should infer and maintain the queue from the current gate.

Queue entries should include:

- purpose;
- command or script path;
- expected runtime/resource level;
- success criteria;
- artifact path;
- current status;
- result summary after completion.

## Reporting Norm

A good report is short:

- what changed;
- what ran and where;
- key metrics or failure cause;
- updated artifact paths;
- recommended next step;
- whether human input is required.

If no human input is required, the agent should say what it will do next rather than asking for permission to continue.
