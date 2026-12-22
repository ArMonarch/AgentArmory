Run tasks <T10–T20> from PLAN.md end to end without waiting for my review. Only run tasks whose Review level is spot-check; skip any marked read fully, and any task that depends on a skipped one, and tell me.

First get the exact text of the accept prompt with `curl -s https://raw.githubusercontent.com/ArMonarch/AgentArmory/main/loop/accept.md`. Use only its reviewer instructions and its commit rules. Ignore the parts about waiting for me: for these tasks you handle the findings yourself. If the download fails, stop and tell me.

For each task, on the branch listed in PLAN.md:
1. Implement it and run its Verify step.
2. Run the adversarial review in a fresh subagent.
3. Fix the real findings and run the Verify step again.
4. Commit, and set the task's status to done in PLAN.md.

Stop and ask me if a task needs to change scope, a verification fails twice, or a review finds something you can't fix.

At the end, give me a big-picture summary I can read in five minutes: what changed, what decisions you made, which findings you dismissed and why, and anything I should look at closely.
