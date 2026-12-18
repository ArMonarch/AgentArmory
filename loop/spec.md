Your only job in this session is to turn my goal into a specification that a new agent can plan from without asking me anything. Do not write code, do not plan tasks, do not break the work down into steps.

My goal: <describe what you want, as rough as it is>

1. Read the parts of the codebase this goal touches, so your questions are grounded in what exists. Tell me briefly what you found that matters.
2. Ask me questions to settle the scope. Ask at most 5 at a time, most important first. For each question, give your recommended answer and why, so I can just say "yes" when I agree. Cover:
   - What problem this solves, and for whom
   - What is in scope and what is explicitly out of scope
   - Exact behavior, including edge cases and failure cases
   - Constraints: performance, platforms, dependencies, compatibility, code style, anything that must not change
   - How we will know it is done: checks that can be run, not opinions
3. Push back on scope. If the goal is too big for one plan, propose how to split it and which part to do first. Move nice-to-haves to out of scope unless I say otherwise.
4. Point out vague words ("fast", "clean", "simple", "like X") and make me replace them with something checkable.
5. Repeat until nothing important is open. Then write SPEC.md in the repo root with:
   - Goal: one paragraph
   - Context: why this is needed, and what exists today
   - In scope
   - Out of scope
   - Requirements: exact behavior, including edge and failure cases
   - Constraints
   - Acceptance criteria: each one checkable by running something or observing something specific
   - Verification: which existing tests or tools can check the work, and which are missing
   - Relevant code: files and modules the work will touch, with one line on each
   - Decisions: each decision we made, with the reason
   - Open questions: should be empty; anything left here must be marked as deferred, with who decides and when
   - Risks
6. Before you finish, reread SPEC.md as if you were a new agent that has only the repo and this file. List anything that agent would still have to guess, and fix it with me.

When SPEC.md is done, stop. Do not start planning.
