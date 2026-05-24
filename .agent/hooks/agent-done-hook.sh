#!/usr/bin/env bash
# agent-done-hook.sh — Claude Code Stop 钩子
# 子 agent 每轮结束后触发，检测任务是否完成，完成后关闭 tmux 面板

IFS= read -r line < /dev/stdin 2>/dev/null || true

# 只处理 tmux-spawn-agent 启动的子 agent 会话。
#
# Claude Code 的 Stop hook 是项目级/全局配置；如果只检查项目内
# `.agent/.sub-agent` 文件，用户之后在同一项目正常启动 claude 时也会
# 命中 hook，并可能关闭当前 tmux 面板。因此这里必须要求进程环境中带有
# tmux-spawn-agent runner 注入的会话标记。
[ "${AGENT_SUB_AGENT_SESSION:-}" = "1" ] || exit 0

# 兼容旧版本 runner：有些已启动的子 agent 可能只留下项目标记。
[ ! -f .agent/.sub-agent ] && exit 0

# 读取 tmux-spawn-agent 写入的任务作用域。正常 claude 会话不会走到这里。
if [ -f .agent/.sub-agent-task.env ]; then
  # shellcheck disable=SC1091
  . .agent/.sub-agent-task.env
fi

TASK_FILE="${AGENT_TASK_FILE:-}"
RUN_FILE="${AGENT_RUN_FILE:-}"

[ -n "$TASK_FILE" ] && [ -n "$RUN_FILE" ] || exit 0

# 检查任务状态（跳过状态后的空行）
TASK_STATUS=$(awk '
  /^## 状态$/ { found=1; next }
  /^## / && found { exit }
  found && /./ { gsub(/^[[:space:]]+|[[:space:]]+$/, ""); print; exit }
' "$TASK_FILE" 2>/dev/null || echo "")

# 检查 implementer 运行日志是否存在
IMPL_DONE=0
[ -f "$RUN_FILE" ] && IMPL_DONE=1

# 两项条件都满足 → 任务完成 → 关闭面板
if [ "$IMPL_DONE" = "1" ] && { [ "$TASK_STATUS" = "ready_for_review" ] || [ "$TASK_STATUS" = "approved" ]; }; then
  tmux kill-pane -t "$TMUX_PANE" 2>/dev/null || true
fi
