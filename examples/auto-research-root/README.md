# Example Auto Research Root

This is a minimal example of how a Dual-Loop Research workspace can be organized.

```text
AutoResearch/
  DualLoopResearch/       # reusable framework
  Work_with_AI/           # Dialogue Loop artifacts
  Codex/AutoProject/      # Codex execution projects
  ClaudeCode/AutoProject/ # historical or Claude Code execution projects
```

Recommended flow:

1. Develop ideas in `Work_with_AI/`.
2. Convert the selected idea into `RESEARCH_BRIEF.md`.
3. Create a new execution project under `Codex/AutoProject/`.
4. Archive the source research document under `docs/research_versions/` inside that project.
5. Copy the Dual-Loop templates into that project.
6. Fill `REMOTE_EXECUTION.md`.
7. Let the agent run the closed Execution Loop and maintain `EXPERIMENT_QUEUE.md`: plan, build, run, observe, analyze, and re-plan.
