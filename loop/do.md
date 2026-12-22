Implement task <T5> from PLAN.md, and only that task.

- Read the task's spec, dependencies, and the overall approach. They are in PLAN.md, or below if you were dispatched by an orchestrator.
- Work on the branch listed for the task. Do not touch files outside its scope; if you must, stop and tell me why.
- Follow AGENTS.md / CLAUDE.md.
- Run the task's Verify step. If it fails, fix your own mistake and run it again. If it still fails after three attempts, stop and report what you tried. Report the real result, never an assumed one.
- Before finishing, look for simplifications that result in net less code: no overdefensive validation, no overly general functions or one-use helpers, no redundant tests. Assertions that AGENTS.md / CLAUDE.md requires are not overdefensive; keep them.
- Do not commit. Leave everything unstaged so I can review the diff.

When finished, write this report. If you were dispatched by an orchestrator, make it your final message and do not edit PLAN.md. Otherwise, write it into the task's entry in PLAN.md:
- Status: ready-for-review, or blocked if you could not finish
- Summary: two lines on what changed
- Verify: what you ran and what happened
- Notes: anything surprising, anything you were unsure of, anything that affects later tasks
- Harness: any command, API, or rule you got wrong at first that a line in AGENTS.md would have prevented
