# Bootstrap

`dlr-init` turns a Dialogue Loop research brief into a ready-to-run Execution Loop project.

It exists to avoid manual copying:

```text
research brief + templates + agent adapter + optional remote profile
  -> execution project directory
```

## Basic Use

From the Dual-Loop Research repository root:

```bash
bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/Codex/AutoProject \
  --brief ~/AutoResearch/Work_with_AI/current_brief.md \
  --agent codex
```

The command creates:

```text
MyResearchProject/
  AGENTS.md
  RESEARCH_BRIEF.md
  PROJECT_CONTRACT.md
  REMOTE_EXECUTION.md
  SNAPSHOT.md
  EXPERIMENT_QUEUE.md
  DECISION_LOG.md
  ARTIFACT_INDEX.md
  docs/research_versions/
  outputs/
  scripts/
  src/
  configs/
  slurm/
  tests/
  reports/
  framework_notes/
```

It also archives the source brief under `docs/research_versions/`.

## Agent Adapters

Codex:

```bash
bin/dlr-init --name MyProject --target ~/AutoResearch/Codex/AutoProject --brief ~/brief.md --agent codex
```

Claude Code:

```bash
bin/dlr-init --name MyProject --target ~/AutoResearch/ClaudeCode/AutoProject --brief ~/brief.md --agent claude
```

Generic agent:

```bash
bin/dlr-init --name MyProject --target ~/AutoResearch/AgentProjects --brief ~/brief.md --agent generic
```

## Remote Profiles

Real remote-server details should usually stay outside this public framework repository.

Create a private profile:

```text
~/.config/dual-loop-research/profiles/main_cluster/REMOTE_EXECUTION.md
```

You can start from:

```text
templates/profiles/REMOTE_EXECUTION.example.md
```

Then initialize a project with:

```bash
bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/Codex/AutoProject \
  --brief ~/AutoResearch/Work_with_AI/current_brief.md \
  --agent codex \
  --remote-profile main_cluster
```

You can also pass a direct file path:

```bash
bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/Codex/AutoProject \
  --brief ~/brief.md \
  --remote-profile ~/.config/dual-loop-research/profiles/main_cluster/REMOTE_EXECUTION.md
```

## What Belongs Where

Framework repository:

```text
DualLoopResearch/
  docs/
  templates/
  bin/dlr-init
```

Private execution project:

```text
~/AutoResearch/Codex/AutoProject/MyResearchProject/
  RESEARCH_BRIEF.md
  REMOTE_EXECUTION.md
  outputs/
```

Do not put real research projects inside the `DualLoopResearch/` framework repository.

## After Bootstrap

Open the generated project directory in your agent tool and start the Execution Loop:

```text
Read AGENTS.md, RESEARCH_BRIEF.md, PROJECT_CONTRACT.md, REMOTE_EXECUTION.md,
SNAPSHOT.md, and EXPERIMENT_QUEUE.md.

Infer the current research gate from RESEARCH_BRIEF.md.
Create or update EXPERIMENT_QUEUE.md yourself.
Run the next gate-driving task with low interaction.
Use the remote server according to REMOTE_EXECUTION.md when GPU experiments are needed.
Update SNAPSHOT.md before reporting back.
Only interrupt me for blocked resources, major scientific decisions, or final reporting.
```
