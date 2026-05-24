# implement

你负责实现任务。

先读取：

- 当前 CLI 的入口文件，例如 `CLAUDE.md` 或 `AGENTS.md`
- `.agent/context.md`
- 分配给你的任务文件：优先读取 `$AGENT_TASK_FILE`，未设置时读取 `.agent/tasks/current.md`
- `.agent/agents/implementer.md`

按任务合约实现。

规则：

- 不修改 `AGENTS.md`、`CLAUDE.md`、`.agent/context.md`、`.agent/decisions.md`
- 如果必须扩大范围，停止并写入 `.agent/runs/implementer.md`
- 如果遇到无法解决的故障（如需要修改范围外文件、验证命令缺失、两轮修复后仍失败），在停止前先写入 `.agent/escalations/` 记录故障
- 运行验证命令
- 完成前清理任务产生的运行时数据、临时文件和调试产物，除非任务合约明确允许保留
- 写入 `$AGENT_RUN_FILE`，未设置时写入 `.agent/runs/implementer.md`
- 把分配任务文件的状态设为 `ready_for_review`
