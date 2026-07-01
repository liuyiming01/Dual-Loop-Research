# Remote Execution Profile Example

Copy this file to a private location and edit it for your own server.

Recommended private locations:

```text
~/.config/dual-loop-research/profiles/<profile-name>/REMOTE_EXECUTION.md
~/.dual-loop/profiles/<profile-name>/REMOTE_EXECUTION.md
```

Do not commit real credentials, private server addresses, private dataset paths, or lab-specific access notes to a public framework repository.

## Summary

Local machine:

- OS: macOS/Linux
- Local project root: `[filled by each project]`

Remote cluster/server:

- Access method: SSH alias
- Submit host: `[ssh-submit-alias]`
- Direct GPU hosts: `[ssh-direct-alias-1]`, `[ssh-direct-alias-2]`
- Remote project root: `/path/on/remote/[project-name]`
- User: `[remote-user]`

## SSH

Use SSH aliases whenever possible:

```bash
ssh [ssh-submit-alias]
ssh [ssh-direct-alias]
```

If authentication expires:

- [Describe what the human must do.]

## Environment

Activation:

```bash
[source ~/anaconda3/bin/activate env-name]
```

Core packages:

- Python:
- PyTorch:
- CUDA:
- vLLM/verl/other:

Required environment lines:

```bash
ROOT=/path/on/remote/[project-name]
[source ~/anaconda3/bin/activate env-name]
export PYTHONPATH=$ROOT/src:$ROOT:${PYTHONPATH:-}
export TOKENIZERS_PARALLELISM=false
```

## GPU Resources

Submit host:

| Host | Use |
|---|---|
| `[submit-host]` | submit scheduler jobs |

Direct nodes:

| Host | GPU | Use case | Notes |
|---|---|---|---|
| `[direct-host]` | `[GPU type/count]` | short smoke jobs | `[notes]` |

Scheduler partitions:

| Partition | GPU | Use case | Notes |
|---|---|---|---|
| `[partition]` | `[GPU type]` | larger jobs | `[notes]` |

Preferred:

- [node or partition]

Avoid:

- [node and reason]

## Paths

Remote project root:

```text
/path/on/remote/[project-name]
```

Dataset root:

```text
/path/to/datasets
```

Model paths:

```text
/path/to/model-1
/path/to/model-2
```

Outputs:

```text
outputs/
outputs/logs/
```

## Sync Policy

Rule:

```text
Local = source of truth
Remote = execution only
```

Deploy:

```bash
./sync.sh deploy
```

Pull:

```bash
./sync.sh pull [remote_relative_path] [local_path]
```

Do not edit code on remote.

## Scheduler

Submit example:

```bash
ssh [submit-host] "cd /path/on/remote/[project-name] && sbatch slurm/[job].slurm"
```

Queue:

```bash
ssh [submit-host] "squeue -u [remote-user]"
```

## Known Gotchas

- [Authentication expiration]
- [Network access limits]
- [Node-specific package issues]
- [Shared environment constraints]

## Human-Only Actions

The agent must ask before:

- downloading large datasets or model weights;
- using credentials or private services;
- killing processes;
- deleting checkpoints or outputs;
- launching unusually expensive jobs;
- changing shared environments or system packages.
