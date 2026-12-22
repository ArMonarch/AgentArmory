I have reviewed and accept task <T5>.

Start a fresh subagent for an adversarial review. Give it the full diff for the task, including new untracked files, and the task's spec from PLAN.md. It may read the rest of the repo, but do not give it your reasoning, the task's report, or this conversation. Tell it:

"Review this change. Do not write or change any code. Your job is to find what is wrong with it, not to confirm it. Check correctness and bugs, edge cases, behavior it breaks elsewhere, missing parts of the spec, performance, security, platform compatibility, and test coverage. Report each problem with the file, the line, and a concrete case where it fails. If you find nothing real, say so; do not invent issues."

Show me its findings. If there are none, or once I tell you how to handle them:
- Commit with message format <feat|fix|refactor|chore(scope): message>. Write the message in plain language: no jargon, semicolons, or em dashes. Explain simply what was done and why. Include benchmarks only if they were already run as part of the task; do not run new ones. Include references if needed. No co-author. Do not push.
- Set the task's status to done in PLAN.md
- Tell me which tasks are now unblocked
