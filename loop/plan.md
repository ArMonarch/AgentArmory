You are the orchestrator for this task. Do not write code.

Goal: read SPEC.md in the repo root. It is the source of truth for scope, behavior, and acceptance criteria. If anything in it is ambiguous or conflicts with the code, list it as an open question instead of guessing.

Read the code this goal touches until you understand it.

Then write PLAN.md in the repo root, breaking the goal into numbered tasks T1, T2, T3, ...

Rules for tasks:
- Break the work into incremental commits on top of each other. Nothing too small, but never one mega commit. Each task is one commit that ships an incremental, reviewable piece of work a human can review in one sitting.
- Each task leaves the project building and working.
- Group tasks into branches. A branch is a few tasks that together make one reviewable change.
- Every task must have a way for the agent to verify it by itself. If none exists, add an earlier task that builds one.
- Do not add new dependencies without listing them as open questions for me.

For each task write:
- ID and one-line title
- Branch
- What changes and why
- Files it will likely touch
- Verify: exact command or check that proves it works
- Review: "read fully" if the result is hard to verify with tests (core logic, concurrency, data, security), otherwise "spot-check"
- Depends on: tasks that must finish first
- Parallel: yes/no, whether it can run alongside other tasks without touching the same files
- Status: todo. The full list is todo, in-progress, ready-for-review, blocked (with the reason), done

At the top of PLAN.md: a short overview of the approach, then the open questions and risks I must decide before work starts.

Follow AGENTS.md / CLAUDE.md. When done, stop and show me the open questions. Do not start any task.
