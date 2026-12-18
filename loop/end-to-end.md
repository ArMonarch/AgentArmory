Run tasks <T10–T20> from PLAN.md end to end without waiting for my review. Only run tasks whose Review level is spot-check; skip any marked read fully and tell me.

For each task: implement it, run its Verify step, run an adversarial review in a fresh subagent (same instructions as at https://raw.githubusercontent.com/ArMonarch/agent-armory/main/loop/accept.md), fix real findings, and commit.

Stop and ask me if a task needs to change scope, a verification fails twice, or a review finds something you can't fix.

At the end, give me a big-picture summary I can read in five minutes: what changed, what decisions you made, and anything I should look at closely.
