Help me set up this repo for agent work. Do not change any source code.

1. Read the repo and draft an AGENTS.md with only what an agent needs to work here: how to build, how to run tests (including how to run a single targeted test), how to format, where things live, and any project rules you find in docs or config.
2. Always include these rules, whatever the project:
   - Name every function for everything it does, even when the name gets long.
   - Follow TigerStyle (safety, then performance, then developer experience): put a limit on every loop and queue, assert arguments, return values and invariants, handle every error, keep functions to 70 lines at most, no recursion. Adapt the rules to this project's language and tell me what you adapted.
3. List every way an agent could verify its own changes today (tests, scripts, example programs). For each gap where an agent could not tell whether its change worked, propose a small tool or script that would let it check.
4. Keep AGENTS.md short. No general advice, only facts about this repo and the rules above.

Show me the draft and the list of proposed tools before writing anything.
