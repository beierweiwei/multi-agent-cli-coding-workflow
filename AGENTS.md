# Agent 协作规则

本文件是 Codex 等读取 `AGENTS.md` 的工具入口。共享协议位于 `.agent/`。

## 当前工具身份

用户显式指定职责时，以用户指令为准。

## 启动前读取

1. `.agent/context.md`
2. `.agent/tasks/current.md`
3. `.agent/agents/` 下与当前职责匹配的 agent 定义

## 角色绑定

本工作流不预设固定角色。每个任务根据需要动态绑定 agent：

- 规划阶段 → planner agent
- 实现阶段 → implementer agent
- 评审阶段 → reviewer agent

手动启动子 CLI 时，传递对应的 agent 定义和任务合约。
