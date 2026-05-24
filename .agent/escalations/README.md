# Escalation Records

When a sub-agent encounters a blocking failure, it writes an escalation record here.

## Format

Filename: `<timestamp>-<agent-name>.md`

```markdown
---
agent: <agent-identity>
task: <task-reference>
failed_attempts: <N>
last_error: <error-description>
escalated_to: <superior>
status: pending | resolved | escalated_to_human
---

## Failure context

...

## Attempts

- Attempt 1: ...
- Attempt 2: ...

## Resolution

...
```
