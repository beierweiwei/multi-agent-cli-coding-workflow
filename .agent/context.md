# Agent 共享上下文

本项目使用文件作为多 CLI 共享状态：`.agent/tasks/current.md` 是任务合约，`.agent/runs/` 是执行日志，`.agent/reviews/` 是评审结论，`.agent/escalations/` 是阻塞升级。

工作流：主 CLI 规划并写任务合约 → 子 CLI 在 worktree/tmux 中实现 → 主 CLI 按 diff、日志和验收标准评审。

## 常用命令

- 测试：未知
- 类型检查：未知
- Lint：未知

## 已知约束

- 用文件同步上下文，不用聊天历史同步上下文。
- 子 CLI 只读入口文件、任务合约和自己的 agent 定义，避免加载整套文档。
- 长期上下文只记录稳定事实，本文件尽量控制在 80 行以内。
