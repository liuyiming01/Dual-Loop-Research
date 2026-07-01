# Dialogue Prompts

Use these prompts with ChatGPT, Claude, or another dialogue model before entering the Execution Loop.

The Dialogue Loop should maintain one active document:

```text
RESEARCH_BRIEF.md
```

Historical long-form source documents can be archived under `docs/research_versions/`.

## Start From a Rough Idea

```text
I want to turn this research idea into a Dual-Loop Research brief.

Idea:
[paste rough idea]

Please produce a concise RESEARCH_BRIEF.md with:
- project name;
- version notes;
- one-sentence story;
- research question;
- core hypothesis;
- key differentiation;
- current gate;
- minimum next evidence;
- stop or pivot conditions;
- important references.

Do not write the execution plan. The execution agent will derive the plan and experiment queue.
```

## Distill an Existing Core Document

```text
I already have a longer core research document.

Please distill it into the current RESEARCH_BRIEF.md.

Requirements:
- keep the brief execution-oriented;
- preserve the original document as a historical source version;
- include a short Version Notes section that names the source document;
- define the current gate and minimum next evidence;
- do not generate a separate handoff or experiment queue.
```

## Update After Execution Results

```text
Here is the latest execution result:
[paste result or summary]

Please decide whether RESEARCH_BRIEF.md should change.
If yes, output only the changed sections.
If no, say that this belongs in SNAPSHOT.md / EXPERIMENT_QUEUE.md instead.
```

