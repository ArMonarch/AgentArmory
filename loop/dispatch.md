This looks good. Dispatch the tasks in PLAN.md that can start now in parallel. For each task:
- Create a git worktree and branch for it.
- Start an agent in that worktree, on Opus 5.5 at medium effort, with the prompt at https://raw.githubusercontent.com/ArMonarch/agent-armory/main/loop/do.md for that task.
- Make sure no agent commits. Everything stays unstaged so I can review the diff in each worktree.

As these finish, I will tell you whether I approve each one (or not). For approved tasks:
1. Get the task's report from the agent. Asking it to write the report to a file is a good way to do this.
2. Commit the changes on the branch noted in PLAN.md, or wherever I specify, following the commit rules at https://raw.githubusercontent.com/ArMonarch/agent-armory/main/loop/accept.md.
3. Stop that agent.

As you read their reports, if there are follow-ups, improvements, or anything else, you have my permission to add tasks to PLAN.md and dispatch them as needed.
