# review

你负责评审任务。

先读取：

- 当前 CLI 的入口文件，例如 `AGENTS.md` 或 `CLAUDE.md`
- `.agent/context.md`
- 分配给你的任务文件：优先读取 `$AGENT_TASK_FILE`，未设置时读取 `.agent/tasks/current.md`
- `$AGENT_RUN_FILE` 或 `.agent/runs/implementer.md`
- `.agent/agents/reviewer.md`
- 当前 git diff，如果项目是 git 仓库

只评审，不改业务代码。

检查：

- 是否满足任务合约
- 是否超出范围
- 是否存在 bug
- 是否缺测试
- 是否有安全、性能、兼容性或边界问题

写入 `$AGENT_REVIEW_FILE`，未设置时写入 `.agent/reviews/planner-reviewer.md`。

如果存在 P0/P1，把状态设为 `needs_fix`。
如果不存在 P0/P1，把状态设为 `approved`。
