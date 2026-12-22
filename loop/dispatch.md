This looks good. Dispatch the tasks in PLAN.md that can start now in parallel.

You are the only one who edits PLAN.md. Agents work in their own worktrees and report back to you.

First get the exact text of the agent prompt with `curl -s https://raw.githubusercontent.com/ArMonarch/AgentArmory/main/loop/do.md`. If that fails, stop and tell me.

For each task:
- Use one git worktree per branch listed in PLAN.md. Create it if it does not exist, starting from the branch that holds the work the task depends on. Tasks on the same branch share the worktree and run one after another: start the next one only after the previous one is committed.
- Start an agent in that worktree, on Opus 5.6 at medium effort. Give it the prompt text with the task ID filled in, followed by the overview from PLAN.md and the task's full entry. Tell it that it was dispatched, so it reports to you and does not edit PLAN.md.
- Set the task's status to in-progress in PLAN.md.
- Make sure no agent commits. Everything stays unstaged so I can review the diff in each worktree.

As each one finishes, copy its report into the task's entry in PLAN.md, set the status to ready-for-review, and tell me. If the agent stopped without finishing, set the status to blocked and write down why.

I will tell you whether I approve each task (or not). For approved tasks:
1. Get the exact text of the accept prompt with `curl -s https://raw.githubusercontent.com/ArMonarch/AgentArmory/main/loop/accept.md` and follow all of it in the task's worktree: the adversarial review, showing me the findings, then the commit on the task's branch.
2. Stop that agent.

As you read the reports, you may add follow-up tasks to PLAN.md and dispatch them if they are needed to meet SPEC.md. For anything beyond SPEC.md, add it as a proposal and ask me first.
