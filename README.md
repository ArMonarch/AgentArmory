# AgentArmory

My prompts for agent-driven work, based on Mitchell Hashimoto's workflow. Each file is the raw prompt, so `pbcopy < loop/plan.md` copies it ready to paste. Text in <angle brackets> is filled in each time.

## Order

| # | File | When |
|---|---|---|
| 0 | `setup/agents-md.md` | Once per project: draft AGENTS.md, naming and TigerStyle rules, verification gaps |
| 0.5 | `loop/spec.md` | Refine a rough goal into SPEC.md, in its own session |
| 1 | `loop/plan.md` | Orchestrator on the strongest model: SPEC.md to PLAN.md |
| 2 | `loop/do.md` | Implement one task, leave it unstaged |
| 2.5 | `loop/dispatch.md` | Orchestrator dispatches parallel tasks and commits approved ones |
| 2.6 | `loop/dispatch-one.md` | Orchestrator dispatches one named task and commits it when approved |
| 3 | `loop/inbox.md` | What is waiting for review |
| 3.5 | `loop/simplify.md` | Simplification pass on a finished diff (his prompt, verbatim) |
| 4 | `loop/accept.md` | After your own review: adversarial review, then commit |
| 4.5 | `loop/pr-review.md` | Adversarial review of a whole branch or PR |
| 5 | `loop/end-to-end.md` | Run fully verifiable tasks without waiting for review |
| 6 | `loop/replan.md` | Update remaining tasks when the plan was wrong |
| 7 | `harness/fix-harness.md` | After an agent did something wrong |
| 8 | `daily/research.md` | End of day: research, report only |
| 9 | `daily/triage.md` | End of day: triage issues and PRs, report only |
| 10 | `daily/explore.md` | Throwaway try at a vague idea; run one per approach and compare |
| 11 | `daily/slam-dunks.md` | Morning: pick slam dunks, run them one at a time with notifications off |
| 12 | `reports/bug-report.md` | Reproduce a bug report from first principles |
| 13 | `reports/security-advisory.md` | Verify a security report, judge severity and CVE |
| 14 | `learning/reproduce-own-work.md` | Redo your own finished change, then compare; turn lessons into AGENTS.md lines with harness/fix-harness.md |

The main loop: `loop/spec.md` in one session, then `loop/plan.md` in a new session, then `loop/dispatch.md` (or `loop/dispatch-one.md` for one task at a time, or `loop/do.md` by hand), review each diff, `loop/simplify.md`, `loop/accept.md`.

## Rules behind the prompts

- Agents, not chat. The agent must be able to read files, run programs, and check its own work.
- Small, clear tasks. Don't hand over a whole feature in one session.
- For vague work, plan in one session and build in another.
- Give every task a way for the agent to verify itself (tests, scripts, screenshots).
- Whenever an agent does something wrong, change the harness so it never happens again: add a line to AGENTS.md or build a tool.
- How much code you read depends on how easy it is to verify. If tests can check the result against a clear spec, let it run. If the code is hard to verify, read all of it.
- Turn off agent notifications. Check in on your own schedule.
- Keep the hard, skill-building work for yourself. Don't run agents just to be running them.
- He started with one agent at a time and grew to dozens only after the loop worked.

## Skills

Claude Code skills. To install one, copy its folder to `~/.claude/skills/`.

Mine:

- `skills/guideme`: turns a bug or change into a step-by-step implementation guide that I follow to write the code myself
- `skills/tigerstyle`: TigerStyle design guidance and code checks, with the original TigerStyle document in `references/`

From [mattpocock/skills](https://github.com/mattpocock/skills) at `6634aff` (MIT, license in each folder):

- `skills/teach`: `/teach <topic>` turns the current folder into a learning workspace with a mission, lessons, reference sheets and learning records across sessions
- `skills/improve-codebase-architecture`: `/improve-codebase-architecture` finds shallow modules in recently changed code, draws before/after diagrams in an HTML report, then grills you on the one you pick. Needs the three skills below
- `skills/codebase-design`: the deep-module vocabulary (module, interface, seam, adapter, depth, leverage, locality), the deletion test, dependency categories, and design-it-twice with parallel sub-agents
- `skills/domain-modeling`: keeps a `GLOSSARY.md` of domain terms and ADRs in `docs/adr/` while you design
- `skills/grilling`: interviews you in rounds, each question with a recommended answer, until every decision in a plan is settled. Fits before `loop/spec.md`

From [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) at `c5fea1e` (Apache-2.0, `LICENSE` and `NOTICE` in the folder):

- `skills/caveman`: `/caveman` makes replies terse to save tokens, keeping every technical fact. Code, commits and docs stay in normal prose. `stop caveman` turns it off

From [janestreet/agent_skills](https://github.com/janestreet/agent_skills) at `45a7e47` (MIT, license in the folder):

- `skills/socratic-tutor`: "teach me", "quiz me" or "drill me" on a topic starts a tutoring session that asks one question at a time, tracks each subskill from 0 to 5, and ends with a final assessment

## Hooks

- `hooks/prefer-file-tools.sh`: a Claude Code `PreToolUse` hook on Bash. Reading and searching from the shell (`cat`, `grep`, `sed -n`, `awk`) is allowed; writing or editing files from the shell (`sed -i`, `perl -pi`, `>`/`>>` redirects from `cat`, `echo`, `printf`, `sed`, `awk`, `perl`, `tee`, inline scripts that write) is blocked with a message to use the Edit or Write tool. Pure bash, no other dependencies.

To install, copy it to `~/.claude/hooks/` and add this to `~/.claude/settings.json` under `hooks`:

```json
"PreToolUse": [
  {
    "matcher": "Bash",
    "hooks": [
      {
        "type": "command",
        "command": "bash ~/.claude/hooks/prefer-file-tools.sh || true",
        "timeout": 5
      }
    ]
  }
]
```

## Reference

- `reference/goated-prompts.md`: his own saved prompts, transcribed from the interview
- Blog post "My AI Adoption Journey": https://mitchellh.com/writing/my-ai-adoption-journey
