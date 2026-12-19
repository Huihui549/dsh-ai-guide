# pstack skill 用法表

skill 是行为指令，不是独立功能。空调用只会得到泛泛回答。调用前至少给：**对象、目标、范围、环境、约束、完成标准、期望输出长度**。

环境按本机配置：Windows + PowerShell，Qt/C++/QML，嵌入式 Linux 板，本地 git，当前 DSH DeepSeek 模型。

## 调用方式

- 工作流 skill 默认设置了 `disable-model-invocation: true`，需要手动用 `/skill` 调用。
- `fact-check-mgh`、`in-your-own-words` 可以被模型调用，也可以手动 `/name`。
- 新个人 skill 用 `<name>-mgh` 命名；个人核心入口是 `mgh-mode` 和 `mgh-help`。
- 每个 skill 的具体输入要求见下表。

## 通用上下文模板

```text
对象：仓库 / 分支 / 文件 / 板子
目标：要解决什么
范围：只改哪里，不改哪里
环境：Qt 版本 / 板子 / SSH / 串口 / 显示方式
约束：不能做什么
完成标准：什么算完成
输出：只要结论 / 表格 / 少量证据
```

## 个人 skill

| skill | 调用前先给什么信息 | 示例 |
|---|---|---|
| `mgh-mode` | 任务目标、范围、完成标准、环境、约束、是否提交 | `/mgh-mode 修串口偶发丢包。先复现再修，板子上验证，30 分钟无丢包算完成，不改波特率。` |
| `mgh-help` | 你正在做什么、卡在哪、想选 skill 还是优化 prompt | `/mgh-help 我要审一个 Qt 改动，该用 interrogate 还是 blast-radius，给我提示词。` |
| `fact-check-mgh` | 要核对的声明/文件/数字/行为；来源 | `/fact-check-mgh 核对 README 里的 skill 数量和路径。` |
| `new-skill-mgh` | 新 skill 要做什么、触发方式、要求；是否已有名字 | `/new-skill-mgh 创建一个“改完代码后同步文档”的个人 skill，触发词是“同步文档”。` |
| `sync-docs-mgh` | 改动了什么、影响范围；默认从当前改动推断 | `/sync-docs-mgh 同步文档：刚改了串口重连，更新受影响的文档。` |
| `commit-mgh` | 这次改动的范围；是否按主题拆分；默认从 git status/diff 推断 | `/commit-mgh 提交git吧，只提交这次改动，按主题拆分。` |
| `handoff-mgh` | 不需要参数；默认读取当前会话、todo、git 状态和未提交改动 | `/handoff-mgh` |

## 工作流 skill

| skill | 调用前先给什么信息 | 示例 |
|---|---|---|
| `poteto-mode` | 任务目标、范围、完成标准、环境、约束、是否提交 | `/poteto-mode 修串口偶发丢包。先复现再修，板子上验证，30 分钟无丢包算完成，不改波特率。` |
| `poteto-help` | 你正在做什么、卡在哪、想选 skill 还是优化 prompt | `/poteto-help 我要审一个 Qt 改动，该用 interrogate 还是 blast-radius，给我提示词。` |
| `in-your-own-words` | 原始需求或混乱背景 | `/in-your-own-words 老板说板子偶尔黑屏，先帮我复述问题。` |
| `sharpen` | 你要发的 prompt、目标、约束、验收标准 | `/sharpen 把“修一下串口问题”改深，保留我的范围。` |
| `reframe` | 你在做什么，用你自己的话；相关资料 | `/reframe 我想做一个板子上的日志查看器，但说不清。` |
| `how` | 子系统/文件/功能，具体问题，当前分支 | `/how 串口收发线程和 UI 刷新是怎么连接的？` |
| `why` | 目标符号/功能/提交/时间范围，想知道的决策 | `/why 为什么串口重连要延迟 2 秒？看最近 10 个提交。` |
| `teach` | 模块/改动，你目前懂到什么程度，想要多深 | `/teach 讲清这个状态机，从 Qt 事件循环开始，先用 3 句话。` |
| `recall` | 主题 + 时间窗 + 工作区/分支 | `/recall 串口丢包，最近 7 天，当前仓库，给我当前状态。` |
| `ketchup` | 当前聊天本身；可加关注点或时间窗 | `/ketchup 只看从上次回复到现在，哪些事等我决定？` |
| `ketchup-video` | 同 ketchup，另加视频或 HTML、时长 | `/ketchup-video 这两天的进展，60 秒内，没有 ffmpeg 就做 HTML。` |
| `blast-radius` | 改动/分支/commit，你担心的风险，目标环境 | `/blast-radius 这个改动会影响板子上的启动流程吗？` |
| `architect` | 要跨的函数边界、数据形状、语言框架、约束 | `/architect 设计串口帧解析层，C++/Qt，先别写代码。` |
| `arena` | 任务/设计问题、约束、输出位置、候选数 | `/arena 给串口重连设计 3 个方案，C++/Qt，先不写最终代码。` |
| `swarm` | 覆盖范围/切片、竞速还是覆盖、完成标准、输出位置 | `/swarm 检查所有 Qt 模块的编译警告，按模块分工，给一份报告。` |
| `interrogate` | diff/分支/commit、意图、攻击角度、是否允许修复 | `/interrogate 审当前分支，找并发和资源释放问题，只报告不改。` |
| `tdd` | bug/行为、测试框架、复现与预期、最小测试位置 | `/tdd 串口帧校验失败没抛错，先写失败的 QtTest。` |
| `no-comments` | 文件/diff/范围、基线分支、只报告还是直接改 | `/no-comments 审这个分支的注释，只删除噪音，不改行为。` |
| `unslop` | 要清理的文本、目标长度/语气/读者 | `/unslop 把这封邮件改短，给硬件同事看。` |
| `technical-writing` | 文档类型、读者、用途、必须真实的事实 | `/technical-writing 写 README，读者是接手板子调试的同事。` |
| `bro` | 上一条回复或要重述的内容 | `/bro 用大白话重说上一条。` |
| `create-verification-skill` | 应用/板子、启动方式、连接方式、要验证的 feature、证据/显示 | `/create-verification-skill 给这个 Qt 板子程序生成 verify-*，systemd 启动，SSH 驱动。` |
| `benchmark-checklist` | 数字/度量、baseline/treatment、环境、命令/数据、单位 | `/benchmark-checklist 串口吞吐从 2MB/s 到 3MB/s，帮我审这个测量。` |
| `figure-it-out` | 大任务、范围、完成标准、约束、时间/评审要求 | `/figure-it-out 把旧配置迁移到新板子，分阶段、可验证、每阶段提交。` |
| `show-me-your-work` | 任务/长跑范围、日志放哪、哪些决策要记 | `/show-me-your-work 记下今晚长任务的决策，日志放 decisions.tsv。` |
| `automate-me` | 当前会话/历史、handle（默认 mgh）、要提炼的风格维度、项目/个人 | `/automate-me 按我最近的 Qt 习惯生成 mgh-mode，重点短回复。` |
| `reflect` | 哪个任务/会话、要改哪个 skill、是否批准 | `/reflect 从刚才的串口修复里提炼，写回 create-verification-skill。` |
| `correct` | 仓库、重复犯的错误、例子/证据、希望怎么强制 | `/correct 我们总忘记释放 QSerialPort，给仓库加检查。` |
| `no-prose` | 要审计的文件/目录、允许改什么、是否跑 eval | `/no-prose 审这个仓库的 AGENTS.md 和 .dsh/skills，先不跑大 eval。` |

## 原则 skill

`principle-*` 是单条判断规则，不是 playbook。`/poteto-mode` 的 `Principles` 索引会引用它们；通常不用单独调用，需要时用 `/principle-<name>`。

| skill | 调用前先给什么信息 | 示例 |
|---|---|---|
| `principle-attack-the-premise` | 两次以上失败的修复、共同前提 | `/principle-attack-the-premise 同一问题两次修复都失败；先验证共同前提。` |
| `principle-boundary-discipline` | 输入/配置/错误/外部适配边界 | `/principle-boundary-discipline 审这个串口输入解析的边界。` |
| `principle-build-the-lever` | 重复/批量工作、目标工具 | `/principle-build-the-lever 日志分析每次都手做，做一个脚本。` |
| `principle-encode-lessons-in-structure` | 重复指令/纠正、已有 lint/test/规则 | `/principle-encode-lessons-in-structure 这个操作总被忘，加个 lint。` |
| `principle-exhaust-the-design-space` | 新交互/架构决策、候选数 | `/principle-exhaust-the-design-space 重连策略先做 3 个原型。` |
| `principle-experience-first` | 产品/UX 取舍、用户 | `/principle-experience-first 忙时要不要牺牲刷新率。` |
| `principle-explain-the-number` | 数字/度量、上下文 | `/principle-explain-the-number 这个 30% 提升可信吗。` |
| `principle-fix-root-causes` | 症状、复现、已有修复尝试 | `/principle-fix-root-causes 偶发黑屏，之前的 guard 没用。` |
| `principle-foundational-thinking` | 数据形状/访问模式/并发 | `/principle-foundational-thinking 重新设计串口缓冲区。` |
| `principle-guard-the-context-window` | 大输出/多文件/并行 | `/principle-guard-the-context-window 日志 50MB，怎么读。` |
| `principle-laziness-protocol` | 重构/新增抽象/diff、目标 | `/principle-laziness-protocol 审这段 diff，目标是不新增抽象、只删除。` |
| `principle-make-operations-idempotent` | 命令/重试/崩溃/重启 | `/principle-make-operations-idempotent 升级脚本中途断电。` |
| `principle-migrate-callers-then-delete-legacy-apis` | 旧 API 和调用者 | `/principle-migrate-callers-then-delete-legacy-apis 换掉旧的日志接口。` |
| `principle-minimize-reader-load` | 难追踪的流程/状态 | `/principle-minimize-reader-load 这个控制流能简化吗。` |
| `principle-model-the-domain` | 有状态逻辑/大量分支/业务 | `/principle-model-the-domain 串口状态机怎么建模。` |
| `principle-never-block-on-the-human` | 可逆操作、是否该问 | `/principle-never-block-on-the-human 要不要先问再改配置。` |
| `principle-outcome-oriented-execution` | 重写/迁移、目标架构 | `/principle-outcome-oriented-execution 迁移到新的配置层。` |
| `principle-prove-it-works` | 任务/声称、真实工件 | `/principle-prove-it-works 改完串口，怎么证明真的修好。` |
| `principle-redesign-from-first-principles` | 新需求、现有设计 | `/principle-redesign-from-first-principles 加一个新配置项，现有结构要改吗。` |
| `principle-separate-before-serializing-shared-state` | 并发写同一文件/状态 | `/principle-separate-before-serializing-shared-state 两个线程写同一日志文件。` |
| `principle-sequence-verifiable-units` | 多步工作/提交 | `/principle-sequence-verifiable-units 改 10 个模块，怎么切。` |
| `principle-subtract-before-you-add` | 准备加功能/重构、死代码 | `/principle-subtract-before-you-add 加新层前先删旧代码。` |
| `principle-test-behavior-not-implementation` | 测试、公开接口/可观察行为 | `/principle-test-behavior-not-implementation 这个测试测的是行为吗。` |
| `principle-type-system-discipline` | 类型/签名、C++/QML | `/principle-type-system-discipline 这个 ID 用 int 还是强类型。` |

## 旧文档

旧版 Cursor 指南已删除。当前文档以本文件、pstack 根 README 和 skill 内的 SKILL.md 为准。
