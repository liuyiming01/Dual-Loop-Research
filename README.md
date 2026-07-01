# Dual-Loop Research

<p align="center">
  <img src="assets/dual-loop-overview.svg" alt="Dual-Loop Research overview" width="920">
</p>

<p align="center">
  <strong>Turn research conversations into low-interaction agent experiment loops.</strong>
</p>

<p align="center">
  <a href="README_CN.md">中文 README</a>
  ·
  <a href="docs/01_concept.md">Concept</a>
  ·
  <a href="templates/universal/RESEARCH_BRIEF.md">Research Brief</a>
  ·
  <a href="templates/universal/REMOTE_EXECUTION.md">Remote Execution</a>
</p>

<p align="center">
  <img alt="Protocol" src="https://img.shields.io/badge/type-protocol-0f172a">
  <img alt="Agent agnostic" src="https://img.shields.io/badge/agents-Codex%20%7C%20Claude%20Code%20%7C%20Generic-2563eb">
  <img alt="Remote GPU" src="https://img.shields.io/badge/remote-GPU%20first-16a34a">
  <img alt="Markdown" src="https://img.shields.io/badge/templates-Markdown-f97316">
</p>

Dual-Loop Research is a lightweight, agent-agnostic framework for a common modern research workflow:

1. Use a chat model to think deeply, read, debate, and distill a research idea.
2. Hand the distilled idea to an agentic coding tool.
3. Let the agent plan, build, run remote experiments, observe evidence, and re-plan with minimal interruption.

It is not a platform, dashboard, daemon, or new agent runtime. It is a small set of documents, conventions, and templates for making human-AI research loops easier to start, resume, audit, and reuse.

## Why This Exists

AI-assisted research often fails at the handoff.

The important reasoning lives in long chat threads. The implementation lives in agent sessions. GPU experiments run on remote servers. Decisions are scattered across logs, screenshots, notebooks, terminal output, and memory.

Dual-Loop Research makes the handoff explicit:

- The **Dialogue Loop** keeps the human in charge of scientific taste, framing, and judgment.
- The **Execution Loop** gives the agent a clear operating contract for autonomous research engineering.
- The project files preserve the current state so either a human or another agent can resume without archaeology.

## The Core Idea

Dual-Loop Research has two loops with one clean boundary between them.

| Loop | Interaction style | Main job | Durable output |
|---|---:|---|---|
| **Dialogue Loop** | high interaction | explore, debate, read, refine, decide the current research gate | `RESEARCH_BRIEF.md` |
| **Execution Loop** | low interaction | plan, implement, run, observe, analyze, re-plan | `SNAPSHOT.md`, `EXPERIMENT_QUEUE.md`, outputs |

The Dialogue Loop does not need to produce a full engineering plan. It only needs to produce a clear research brief. The Execution Loop is responsible for turning that brief into an executable queue.

## Dialogue Loop

Use this loop when the idea is still being shaped.

You can use ChatGPT, Claude, Gemini, or any strong dialogue model to:

- brainstorm and sharpen the research question;
- upload notes, papers, logs, or prior experiment reports;
- ask the model to investigate related work;
- compare possible hypotheses;
- define the next decision gate;
- distill the current version into one active document.

The only required output is:

```text
RESEARCH_BRIEF.md
```

Historical versions can live under:

```text
docs/research_versions/
```

The current `RESEARCH_BRIEF.md` should mention the source version briefly in a `Version Notes` section. There is no separate research index to maintain.

## Execution Loop

Use this loop when the brief is clear enough for an agent to act.

The Execution Loop is the main engineering pattern in this repository: a closed **Agent Loop Engineering Research** cycle.

```text
Read brief -> Plan -> Build -> Smoke test -> Sync -> Run -> Observe -> Analyze -> Update state -> Re-plan
```

The agent should keep cycling until one of three gates is reached:

- **Blocked gate**: credentials, datasets, model weights, server access, or other human-only resources are missing.
- **Scientific gate**: evidence suggests the idea, method, or system design needs a substantial human decision.
- **Completion gate**: the current research objective is satisfied and the agent should produce a final report.

During normal operation, the agent owns:

- creating and updating `EXPERIMENT_QUEUE.md`;
- editing code and project docs;
- running small local checks;
- syncing managed files to the remote server;
- launching GPU experiments;
- pulling back results;
- analyzing outputs;
- updating `SNAPSHOT.md`, `DECISION_LOG.md`, and `ARTIFACT_INDEX.md`;
- proposing updates to `RESEARCH_BRIEF.md` when evidence changes the research story.

The human can still ask for progress, inspect code, or review results at any time, but the loop is designed so the agent does not need constant steering.

## Quick Start

### 1. Create a research project

From this repository root:

```bash
mkdir -p MyResearchProject/docs/research_versions MyResearchProject/outputs MyResearchProject/scripts
cp templates/universal/*.md MyResearchProject/
cp templates/codex/AGENTS.md MyResearchProject/AGENTS.md
cp templates/remote/sync.sh MyResearchProject/sync.sh
cp templates/remote/status.sh MyResearchProject/status.sh
chmod +x MyResearchProject/sync.sh MyResearchProject/status.sh
```

For Claude Code, also copy:

```bash
cp templates/claude-code/CLAUDE.md MyResearchProject/CLAUDE.md
```

### 2. Start with the Dialogue Loop

Use your preferred chat model to turn the research discussion into `RESEARCH_BRIEF.md`.

Prompt template:

```text
Please distill this research discussion into a concise RESEARCH_BRIEF.md.
Include: one-sentence story, current hypothesis, key differentiation,
current gate, minimum next evidence, stop/pivot conditions, and version notes.
Do not write the full execution plan. The execution agent will derive it.
```

If you already have a long idea document, archive it under `docs/research_versions/` and distill only the current actionable state into `RESEARCH_BRIEF.md`.

### 3. Configure remote execution

Fill `REMOTE_EXECUTION.md` once for the project:

- SSH alias and remote project root;
- conda/module/container environment;
- GPU node, queue, or Slurm partition;
- model and dataset paths;
- sync include/exclude policy;
- known server traps;
- human-only actions.

Default rule:

```text
Local = source of truth
Remote = execution only
```

### 4. Start the Execution Loop

For Codex:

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

For Claude Code, use the same instruction after adding `CLAUDE.md`. The Claude adapter imports the shared `AGENTS.md` contract.

## File Contract

| File | Owner | Purpose |
|---|---|---|
| `RESEARCH_BRIEF.md` | human + dialogue model | current research idea, hypothesis, gate, evidence target |
| `PROJECT_CONTRACT.md` | mostly default | operating rules for the execution agent |
| `REMOTE_EXECUTION.md` | human config, agent reads | server, environment, sync, and resource constraints |
| `EXPERIMENT_QUEUE.md` | execution agent | live queue derived from the brief |
| `SNAPSHOT.md` | execution agent | latest state, active gate, current blocker, next action |
| `DECISION_LOG.md` | execution agent, human confirms major pivots | durable scientific and engineering decisions |
| `ARTIFACT_INDEX.md` | execution agent | important outputs, reports, checkpoints, logs |

## Remote GPU Support

Dual-Loop Research assumes the workflow many ML researchers actually use:

```text
local laptop -> SSH/rsync -> Linux GPU server -> pull artifacts back
```

Included templates:

- `templates/universal/REMOTE_EXECUTION.md` for server configuration;
- `templates/remote/sync.sh` for pushing managed source files and pulling artifacts;
- `templates/remote/status.sh` for checking queues and recent logs.

The scripts are intentionally small. They are meant to be adapted to your SSH aliases, Slurm setup, storage layout, and lab conventions.

## Status Without a Monitor

This repository does not ship an agent monitor.

Use the native agent UI for approvals and activity state. Use project files for research state:

- `SNAPSHOT.md`: what is true right now;
- `EXPERIMENT_QUEUE.md`: what the agent plans to run;
- `status.sh`: what the remote server is doing;
- `ARTIFACT_INDEX.md`: where the evidence lives.

This keeps the framework lightweight and avoids depending on private agent internals.

## What It Is Not

Dual-Loop Research is intentionally small.

It does not:

- replace Codex, Claude Code, OpenHands, Cursor, or other agents;
- require a dashboard or database;
- prescribe a single experiment framework;
- force you to use Slurm;
- ask the human to pre-write the agent's full task queue;
- turn every conversation into a heavy project management ritual.

It gives your agent enough structure to keep moving while preserving the human's scientific control.

## Repository Layout

```text
DualLoopResearch/
  README.md
  README_CN.md
  assets/
    dual-loop-overview.svg
  docs/
  templates/
    universal/
    codex/
    claude-code/
    generic-agent/
    remote/
  examples/
```

## Roadmap

- real-project dogfooding on active research cycles;
- sharper agent loop prompts for Codex and Claude Code;
- richer examples for remote GPU experiments;
- optional adapters for other open-source agent tools;
- lightweight checklists for project review and final reporting.

## Status

Current version: `v0.4-draft`

This project is designed to evolve through use. The goal is not to become a large system, but to remain a concise research protocol that can travel across tools.
