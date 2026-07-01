# Dialogue Loop

The Dialogue Loop is where ideas are formed.

Use it when the research direction is still uncertain, when literature needs to be interpreted, or when the human wants to think with an AI partner before asking an execution agent to act.

## Inputs

- rough idea;
- paper notes;
- prior project results;
- reviewer feedback;
- failed experiments;
- constraints such as compute, deadline, venue, or available datasets.

## Activities

- frame the research question;
- compare nearby work;
- test whether the claim is meaningful;
- define hypotheses and gates;
- design the smallest useful experiment;
- identify what should not be done yet;
- produce a compact research brief.

## Outputs

The required output is one active document:

- `RESEARCH_BRIEF.md`

Optional outputs:

- literature notes;
- idea alternatives;
- experiment design notes;
- paper outline;
- open questions.

## Brief Quality Bar

A good research brief should answer:

- What are we trying to prove?
- Why is the problem worth doing?
- What is the smallest next gate?
- What would count as minimum next evidence?
- What would make us stop or pivot?
- Which historical source document does this brief come from?

## Suggested Closing Prompt

Use a prompt like this at the end of a productive dialogue:

```text
Please convert our discussion into a concise RESEARCH_BRIEF.md.
Include: one-sentence story, research question, current hypothesis,
key differentiation, current gate, minimum next evidence, stop/pivot conditions,
and version notes. Do not write the execution plan.
```

## Existing Document Prompt

If you already have a core document, use:

```text
Please distill this core research document into RESEARCH_BRIEF.md.
Keep the source document as the historical version under docs/research_versions/.
Include a short Version Notes section naming the source version.
Do not write a separate handoff or experiment queue.
```
