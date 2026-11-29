---
description: 'Plan and coordinate the Software Factory.'
agent: coordinator
subtask: true
---

Execute the Software Factory workflow for:

$ARGUMENTS

First load the task-planning skill.

Then:

1. Inspect repository state.
2. Understand requirements.
3. Split the task into independent units.
4. Identify file conflicts.
5. Assign risk levels.
6. Assign specialist agents.
7. Define acceptance criteria.
8. Define verification commands.

Do not implement code directly.

For concurrent coding, create separate Git worktrees and separate OpenCode processes. Do not run multiple coding agents in the same worktree.

Return an execution plan.
