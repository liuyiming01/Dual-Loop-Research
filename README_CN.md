# Dual-Loop Research / 双环科研法

<p align="center">
  <img src="assets/dual-loop-overview.svg" alt="Dual-Loop Research overview" width="920">
</p>

<p align="center">
  <strong>把高强度科研对话，交接成低交互 Agent 实验循环。</strong>
</p>

<p align="center">
  <a href="README.md">English README</a>
  ·
  <a href="docs/01_concept.md">理念文档</a>
  ·
  <a href="docs/09_bootstrap.md">一键初始化</a>
  ·
  <a href="templates/universal/RESEARCH_BRIEF.md">研究简报模板</a>
  ·
  <a href="templates/universal/REMOTE_EXECUTION.md">远程执行模板</a>
</p>

<p align="center">
  <img alt="Protocol" src="https://img.shields.io/badge/type-protocol-0f172a">
  <img alt="Agent agnostic" src="https://img.shields.io/badge/agents-Codex%20%7C%20Claude%20Code%20%7C%20Generic-2563eb">
  <img alt="Remote GPU" src="https://img.shields.io/badge/remote-GPU%20first-16a34a">
  <img alt="Markdown" src="https://img.shields.io/badge/templates-Markdown-f97316">
</p>

Dual-Loop Research 是一个轻量、通用、Agent 无关的科研协作框架。它面向一种越来越常见的工作流：

1. 先和对话模型高强度讨论、调研、阅读、打磨科研想法。
2. 再把收束后的研究简报交给 Agent 编程工具。
3. 让 Agent 低交互地规划、构建、跑远程实验、分析证据，并继续重新规划。

它不是平台、仪表盘、守护进程，也不是新的 Agent runtime。它只是一组文档、约定和模板，用来让人机协同科研更容易启动、恢复、审计和复用。

## 为什么需要它

AI 辅助科研最容易断在“交接”。

重要推理在长对话里，代码实现散在 Agent session 里，大规模实验跑在远程服务器上，结果和失败原因又分布在日志、截图、notebook、终端输出和人的记忆里。

Dual-Loop Research 把这次交接显式化：

- **对话环**保留人的科学品味、问题定义和判断权。
- **执行环**给 Agent 一个清晰的科研工程闭环，让它可以自主推进。
- 项目文件保留当前状态，让人或另一个 Agent 都能快速接手。

## 核心想法

Dual-Loop Research 只有两个环，中间边界非常清楚。

| 环 | 交互强度 | 主要任务 | 稳定产物 |
|---|---:|---|---|
| **Dialogue Loop / 对话环** | 高交互 | 讨论、调研、阅读、打磨、确定当前研究 gate | `RESEARCH_BRIEF.md` |
| **Execution Loop / 执行环** | 低交互 | 规划、实现、运行、观察、分析、重新规划 | `SNAPSHOT.md`、`EXPERIMENT_QUEUE.md`、实验产物 |

对话环不需要产出完整工程计划，只需要产出清晰的研究简报。执行环负责把这份 brief 转换成可执行的实验队列。

## 对话环

当研究想法还在形成时，使用对话环。

你可以使用 ChatGPT、Claude、Gemini 或其他强对话模型来：

- 提出和打磨研究问题；
- 上传笔记、论文、日志或旧实验报告；
- 让模型协助调研相关工作；
- 比较不同假设；
- 定义下一步决策 gate；
- 把当前版本收束成一个核心文档。

唯一必需的产物是：

```text
RESEARCH_BRIEF.md
```

历史版本可以存放在：

```text
docs/research_versions/
```

当前 `RESEARCH_BRIEF.md` 只需要在 `Version Notes` 中简单说明来源版本，不需要维护额外索引。

## 执行环

当研究简报已经足够清楚，可以交给 Agent 行动时，进入执行环。

执行环是这个项目最重要的工程机制：一个闭合的 **Agent Loop Engineering Research** 循环。

```text
读取 brief -> 规划 -> 构建 -> 小检查 -> 同步 -> 运行 -> 观察 -> 分析 -> 更新状态 -> 重新规划
```

Agent 应该持续自循环，直到触发三个 gate 之一：

- **阻塞 gate**：凭证、数据集、模型权重、服务器权限等必须由人处理的资源缺失。
- **科学 gate**：证据表明 idea、方法或系统设计需要人做重大判断。
- **完成 gate**：当前研究目标已经达成，Agent 应该生成最终报告。

在正常推进中，Agent 负责：

- 创建和更新 `EXPERIMENT_QUEUE.md`；
- 修改代码和项目文档；
- 运行小规模本地检查；
- 把受管理文件同步到远程服务器；
- 启动 GPU 实验；
- 拉回结果；
- 分析实验输出；
- 更新 `SNAPSHOT.md`、`DECISION_LOG.md` 和 `ARTIFACT_INDEX.md`；
- 当证据改变研究叙事时，向 `RESEARCH_BRIEF.md` 提出更新建议。

人类仍然可以随时询问进展、查看代码、审阅结果，但这个循环的设计目标是：Agent 不需要持续等待人工指挥。

## 快速开始

### 1. 从对话环开始

先使用你偏好的对话模型，把科研讨论整理成 `RESEARCH_BRIEF.md`。

可用提示词：

```text
请把这次研究讨论整理成简洁的 RESEARCH_BRIEF.md。
包含：一句话故事、当前假设、关键差异化、当前 gate、最小下一步证据、停止/转向条件、版本说明。
不要写完整执行计划。执行计划由后续 Agent 根据 brief 自己生成。
```

如果当前 idea 文档较长，也可以直接传给 `dlr-init` 的 `--brief`。脚本会自动把它复制为 `RESEARCH_BRIEF.md`，并在 `docs/research_versions/` 下归档源文档。

### 2. 一键初始化执行项目

克隆本仓库，然后在框架根目录运行 `dlr-init`：

```bash
git clone https://github.com/liuyiming01/Dual-Loop-Research.git
cd Dual-Loop-Research

bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/Codex/AutoProject \
  --brief ~/AutoResearch/Work_with_AI/current_brief.md \
  --agent codex
```

如果使用 Claude Code：

```bash
bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/ClaudeCode/AutoProject \
  --brief ~/AutoResearch/Work_with_AI/current_brief.md \
  --agent claude
```

生成的具体科研项目应放在框架仓库外：

```text
Dual-Loop-Research/                  # 可复用框架
~/AutoResearch/Codex/AutoProject/... # 私有执行项目
```

不要把真实科研项目放进公开框架仓库。

### 3. 配置远程执行

为项目填写一次 `REMOTE_EXECUTION.md`：

- SSH alias 和远程项目根目录；
- conda、module 或 container 环境；
- GPU 节点、队列或 Slurm partition；
- 模型和数据路径；
- 同步 include/exclude 规则；
- 已知服务器坑点；
- 必须由人类处理的事项。

默认规则：

```text
Local = source of truth
Remote = execution only
```

对于可复用的私有服务器配置，建议在公开仓库外创建 remote profile：

```text
~/.config/dual-loop-research/profiles/main_cluster/REMOTE_EXECUTION.md
```

可以从这个模板开始：

```text
templates/profiles/REMOTE_EXECUTION.example.md
```

然后初始化时传入：

```bash
bin/dlr-init \
  --name MyResearchProject \
  --target ~/AutoResearch/Codex/AutoProject \
  --brief ~/AutoResearch/Work_with_AI/current_brief.md \
  --agent codex \
  --remote-profile main_cluster
```

### 4. 启动执行环

对 Codex 说：

```text
请阅读 AGENTS.md、RESEARCH_BRIEF.md、PROJECT_CONTRACT.md、REMOTE_EXECUTION.md、
SNAPSHOT.md 和 EXPERIMENT_QUEUE.md。

从 RESEARCH_BRIEF.md 推断当前研究 gate。
请你自己创建或更新 EXPERIMENT_QUEUE.md。
低交互执行最能推进 gate 的下一步任务。
需要 GPU 实验时，按 REMOTE_EXECUTION.md 使用远程服务器。
完成后更新 SNAPSHOT.md，再向我汇报。
只有在资源阻塞、重大科学决策或最终报告时打断我。
```

如果使用 Claude Code，只要加入 `CLAUDE.md`，也可以使用同样指令。Claude 适配文件会导入共享的 `AGENTS.md` 契约。

## 文件契约

| 文件 | 维护者 | 用途 |
|---|---|---|
| `RESEARCH_BRIEF.md` | 人类 + 对话模型 | 当前研究想法、假设、gate、证据目标 |
| `PROJECT_CONTRACT.md` | 默认即可，必要时微调 | 执行 Agent 的操作规则 |
| `REMOTE_EXECUTION.md` | 人类配置，Agent 读取 | 服务器、环境、同步和资源约束 |
| `EXPERIMENT_QUEUE.md` | 执行 Agent | 从 brief 推导出的动态实验队列 |
| `SNAPSHOT.md` | 执行 Agent | 当前状态、活跃 gate、阻塞点、下一步 |
| `DECISION_LOG.md` | Agent 记录，人类确认重大转向 | 稳定保存科学和工程决策 |
| `ARTIFACT_INDEX.md` | 执行 Agent | 重要输出、报告、checkpoint、日志位置 |

## 远程 GPU 支持

Dual-Loop Research 默认面向许多 ML 科研者真实使用的流程：

```text
本地 laptop -> SSH/rsync -> Linux GPU server -> 拉回实验产物
```

内置模板：

- `templates/universal/REMOTE_EXECUTION.md`：服务器配置；
- `templates/remote/sync.sh`：推送受管理源文件、拉回实验产物；
- `templates/remote/status.sh`：检查队列和最近日志。

这些脚本刻意保持小而可改，方便适配你的 SSH alias、Slurm 配置、存储路径和实验室习惯。

## 不内置监控器

本仓库不内置 Agent 监控器。

推荐用 Agent 工具原生 UI 查看审批和活跃状态，用项目文件记录科研状态：

- `SNAPSHOT.md`：现在发生了什么；
- `EXPERIMENT_QUEUE.md`：Agent 接下来计划做什么；
- `status.sh`：远程服务器正在跑什么；
- `ARTIFACT_INDEX.md`：证据和产物在哪里。

这样框架保持轻量，也避免依赖私有 Agent 内部状态。

## 它不是什么

Dual-Loop Research 刻意保持小。

它不会：

- 替代 Codex、Claude Code、OpenHands、Cursor 或其他 Agent；
- 要求仪表盘或数据库；
- 规定唯一实验框架；
- 强制使用 Slurm；
- 要求人类预先写完整 Agent 任务队列；
- 把每次对话都变成沉重的项目管理流程。

它提供的是足够清晰的结构，让 Agent 能继续推进，同时保留人的科学控制权。

## 仓库结构

```text
DualLoopResearch/
  README.md
  README_CN.md
  assets/
    dual-loop-overview.svg
  bin/
    dlr-init
  docs/
  templates/
    universal/
    codex/
    claude-code/
    generic-agent/
    remote/
    profiles/
  examples/
```

## 路线图

- 在真实科研循环中持续 dogfood；
- 优化 Codex 和 Claude Code 的执行环提示词；
- 增加远程 GPU 实验示例；
- 为更多开源 Agent 工具提供适配；
- 增加轻量项目审阅和最终报告 checklist。

## 当前状态

当前版本：`v0.4-draft`

这个项目会随着真实使用继续演化。目标不是变成一个庞大系统，而是保持为一个简洁、清晰、可迁移的科研协作协议。
