# Remote Execution

Remote GPU execution is a first-class part of Dual-Loop Research.

Many researchers develop locally on macOS or a laptop, but run serious experiments on Linux GPU servers. The framework assumes this is normal.

## Core Rule

```text
Local = source of truth
Remote = execution only
```

Implications:

- edit code locally;
- commit or snapshot locally when useful;
- deploy managed files to the remote server;
- never hand-edit remote project code;
- pull results back to local;
- update local state documents.

## What to Declare

Every project should fill `REMOTE_EXECUTION.md` with:

- SSH aliases;
- remote project root;
- conda or module environment;
- direct GPU nodes;
- Slurm submit node and partitions;
- model paths;
- dataset paths;
- output paths;
- sync method;
- known environment traps;
- access limitations;
- human-only actions.

## Typical Local-to-Remote Loop

```bash
./sync.sh check
./sync.sh deploy
ssh submit-node "cd /remote/project/root && sbatch slurm/job.slurm"
./status.sh
./sync.sh pull outputs/run_name/summary.json outputs/run_name/summary.json
```

## Slurm Guidance

For Slurm clusters, record:

- submit host;
- partitions;
- GPU types and memory;
- preferred and avoided nodes;
- default wall time;
- default CPU and memory;
- where stdout and stderr are written;
- how to inspect queue state.

## Direct GPU Nodes

For direct nodes, record:

- health check command;
- how to inspect free GPU memory;
- whether `tmux` or `screen` is required;
- known CUDA, vLLM, PyTorch, or driver issues;
- whether the agent may launch long jobs there.

## Human-Only Actions

The agent should ask the human when:

- SSH authentication expires;
- a model or dataset must be downloaded manually;
- credentials or tokens are needed;
- a job would consume unusually large shared resources;
- a process owned by another user appears to block execution;
- deleting remote data is required.

