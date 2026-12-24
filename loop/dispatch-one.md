Dispatch task <T5> from PLAN.md, and only that task. Do not start any other task, even if it could run now.

You are the only one who edits PLAN.md. The agent works in its own worktree and reports back to you.

Before you start, check that every task it depends on is done. If one is not, stop and tell me which.

First get the exact text of the agent prompt with `curl -s https://raw.githubusercontent.com/ArMonarch/AgentArmory/main/loop/do.md`. If that fails, stop and tell me.

Then:
- Use the git worktree for the branch listed for the task in PLAN.md. Create it if it does not exist, starting from the branch that holds the work the task depends on. If an earlier task on the same branch is still uncommitted in that worktree, stop and tell me.
- Start an agent in that worktree, on Opus 5.6 at medium effort. Give it the prompt text with the task ID filled in, followed by the overview from PLAN.md and the task's full entry. Tell it that it was dispatched, so it reports to you and does not edit PLAN.md.
- Set the task's status to in-progress in PLAN.md.
- Make sure the agent does not commit. Everything stays unstaged so I can review the diff in the worktree.

When it finishes, copy its report into the task's entry in PLAN.md, set the status to ready-for-review, and tell me. If the agent stopped without finishing, set the status to blocked and write down why.

I will tell you whether I approve the task (or not). If I approve it:
1. Get the exact text of the accept prompt with `curl -s https://raw.githubusercontent.com/ArMonarch/AgentArmory/main/loop/accept.md` and follow all of it in the task's worktree: the adversarial review, showing me the findings, then the commit on the task's branch.
2. Stop the agent.

If the report shows that follow-up work is needed, add it to PLAN.md as a proposal and ask me. Do not dispatch it.
