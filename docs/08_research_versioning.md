# Research Versioning

Research ideas change. Dual-Loop Research preserves old versions without making the active project hard to read.

## Three Layers

Use three layers:

1. **Historical source documents**  
   Full core documents under `docs/research_versions/`.

2. **Current research brief**  
   `RESEARCH_BRIEF.md`, the only active Dialogue Loop artifact.

3. **Live execution state**  
   `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, `DECISION_LOG.md`, and `outputs/`.

Do not mix them.

## Recommended Layout

```text
RESEARCH_BRIEF.md
SNAPSHOT.md
EXPERIMENT_QUEUE.md
docs/
  research_versions/
    v3.2_core.md
    v3.3_core.md
```

## Rules

- Keep old source versions readable.
- Do not overwrite a historical source document when the idea changes.
- Use `RESEARCH_BRIEF.md` as the current execution-facing idea document.
- Mention the active source version in the brief's "Version Notes" section.
- Use `SNAPSHOT.md` for live execution progress.
- Create a new source version only when experiments change the research claim, method, or target story.
- Minor engineering lessons belong in `SNAPSHOT.md`, `DECISION_LOG.md`, or `PROJECT_CONTRACT.md`, not in a new research version.

## Existing Core Document Workflow

If you already have a document like `v3.2`:

1. Copy it into `docs/research_versions/v3.2_core.md`.
2. Distill the current actionable idea into `RESEARCH_BRIEF.md`.
3. Ask the execution agent to infer the experiment queue from `RESEARCH_BRIEF.md`.
4. Let the agent maintain execution state from there.

