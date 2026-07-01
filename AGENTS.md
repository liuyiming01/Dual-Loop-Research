# AGENTS.md

This repository is the source project for Dual-Loop Research.

## Purpose

Maintain a lightweight, reusable protocol and template kit for human-agent research workflows.

Do not turn this repository into a heavy platform unless the user explicitly asks. Prefer clear documents, durable templates, and small optional helper scripts.

## Editing Rules

- Keep the core framework tool-neutral.
- Use `AGENTS.md` as the canonical Codex project instruction format.
- Use `CLAUDE.md` only as a Claude Code adapter or shim.
- Keep examples realistic and research-oriented.
- Prefer concise, actionable prose.
- Do not add dependencies unless a workflow clearly benefits from automation.
- Do not modify sibling research projects unless explicitly requested.

## Documentation Style

- English is the canonical public documentation language.
- Chinese documentation is welcome when it helps the maintainer or Chinese-speaking users.
- Use plain Markdown.
- Keep templates copyable and easy to fill in.
- Avoid over-abstract terminology when a concrete artifact name is clearer.

## Release Discipline

Before reporting a version as usable:

1. Ensure `README.md` explains the project from zero.
2. Ensure `README_CN.md` mirrors the key public message in Chinese.
3. Ensure templates are internally consistent.
4. Ensure remote execution guidance covers local Mac/laptop to Linux GPU server workflows.
5. Ensure the Quick Start begins with the Dialogue Loop, not only the Execution Loop.
6. Ensure the Execution Loop is defined consistently as a closed plan-build-run-observe-analyze-replan cycle.
7. If `bin/dlr-init` changes, validate it on a temporary project outside the framework repo.
8. Summarize what changed and what remains draft.
