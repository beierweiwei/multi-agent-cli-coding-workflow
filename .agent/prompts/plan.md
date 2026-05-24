# plan

先读取：

- `AGENTS.md` 或当前 CLI 的入口文件
- `.agent/context.md`
- `.agent/decisions.md`
- `.agent/agents/planner.md`

然后创建或更新任务合约。

单任务场景使用 `.agent/tasks/current.md`。并行任务场景优先使用 `.agent/scripts/task-create` 创建 `.agent/tasks/active/<task-id>.md`，并在分派子 CLI 时传 `tmux-spawn-agent <role> --task <task-id-or-path>`。

任务合约必须包含：

- 状态
- 目标
- 上下文
- 验收标准

完成后把状态设为 `ready_for_implementation`。
