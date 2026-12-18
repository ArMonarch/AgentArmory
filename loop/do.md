Implement task <T5> from PLAN.md, and only that task.

- Read PLAN.md for the task's spec, dependencies, and the overall approach.
- Work on the branch listed for the task. Do not touch files outside its scope; if you must, stop and tell me why.
- Follow AGENTS.md / CLAUDE.md.
- Run the task's Verify step. If it fails, fix your own mistake and run it again. Report the real result, never an assumed one.
- Before finishing, look for simplifications that result in net less code: no overdefensive validation, no overly general functions or one-use helpers, no redundant tests.
- Do not commit. Leave everything unstaged so I can review the diff.

When finished, update the task in PLAN.md:
- Status: ready-for-review
- Summary: two lines on what changed
- Verify: what you ran and what happened
- Notes: anything surprising, anything you were unsure of, anything that affects later tasks
- Harness: any command, API, or rule you got wrong at first that a line in AGENTS.md would have prevented
