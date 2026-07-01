# Remote Execution

Fill this before asking an agent to run remote experiments.

## Summary

Local machine:

- OS:
- Local project root:

Remote cluster/server:

- Access method:
- Submit host:
- Direct GPU hosts:
- Remote project root:

## SSH

Use SSH aliases whenever possible.

```bash
ssh [submit-alias]
ssh [direct-gpu-alias]
```

If authentication expires:

- [What the human must do]

## Environment

Activation:

```bash
[source ~/anaconda3/bin/activate env-name]
```

Python:

- Version:

Core packages:

- PyTorch:
- CUDA:
- vLLM/verl/other:

## GPU Resources

Direct nodes:

| Host | GPU | Use case | Notes |
|---|---|---|---|
| `[host]` | `[GPU]` | `[short jobs]` | `[notes]` |

Slurm nodes/partitions:

| Partition | GPU | Use case | Notes |
|---|---|---|---|
| `[partition]` | `[GPU]` | `[large jobs]` | `[notes]` |

Preferred nodes:

- [node]

Avoid nodes:

- [node and reason]

## Paths

Remote project root:

```text
[path]
```

Datasets:

```text
[path]
```

Models:

```text
[path]
```

Outputs:

```text
[path]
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

## Slurm

Submit example:

```bash
ssh [submit-alias] "cd [remote-project-root] && sbatch slurm/[job].slurm"
```

Check queue:

```bash
ssh [submit-alias] "squeue -u [user]"
```

Default Slurm script pattern:

```bash
#!/bin/bash
#SBATCH --job-name=[name]
#SBATCH --partition=[partition]
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=50GB
#SBATCH --gres=gpu:1
#SBATCH --time=04:00:00
#SBATCH --output=outputs/logs/%j.out
#SBATCH --error=outputs/logs/%j.err

[activate environment]
[run command]
```

## Health Checks

GPU check:

```bash
ssh [host] "nvidia-smi"
```

Disk check:

```bash
ssh [host] "df -h"
```

Recent logs:

```bash
ssh [host] "cd [remote-project-root] && tail -n 80 outputs/logs/[log]"
```

## Known Gotchas

- [Gotcha]

## Human-Only Actions

The agent must ask before:

- downloading large models or datasets;
- using private credentials;
- killing processes;
- deleting checkpoints or outputs;
- launching jobs above [resource threshold].

