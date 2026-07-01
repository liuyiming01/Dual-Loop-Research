# Concept

Dual-Loop Research is a protocol for moving research work between two modes:

- conversation-heavy thinking;
- low-interaction agent execution.

The central belief is that agent-assisted research fails less often when the handoff is explicit.

## The Two Loops

```text
Dialogue Loop:
  explore -> refine -> decide -> hand off

Execution Loop:
  read state -> choose gate -> edit locally -> run remotely -> update state
```

The loops are connected by artifacts, not memory.

The human should not rely on a chat model remembering everything. The agent should not infer the research plan from scattered context. The framework makes the state visible in a small set of files.

## The Third Loop: Maintenance

Dual-Loop Research also has a quiet maintenance loop:

```text
project lesson -> local project note -> reusable template update
```

This is how the framework improves without becoming bloated.

## Design Principles

1. **Small surface area**  
   A new project should not need twenty files before work begins.

2. **Explicit handoff**  
   The output of thinking should be a document the execution agent can use.

3. **Autonomy with boundaries**  
   The agent should act without asking for every step, but it must know when a decision is not its own.

4. **Experiments answer gates**  
   Every significant experiment should decide something.

5. **Remote execution is normal**  
   The protocol assumes that serious ML research often runs on remote GPU servers.

## Non-Goals

- It is not a full research management platform.
- It is not a benchmark suite.
- It is not a replacement for lab notebooks.
- It is not tied to one agent vendor.
- It does not claim that agents can replace scientific judgment.

