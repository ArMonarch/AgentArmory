---
name: tigerstyle
description: TigerBeetle's TigerStyle coding discipline (safety > performance > developer experience), applied to any language or project. Two jobs — design guidance before code is written, and checking existing code against the original TigerStyle document. Use this whenever reviewing or checking code against TigerStyle, asking "is this any good" or "did I miss anything", or working out how to structure, bound, assert, name, or split something you are about to write. Also triggers on any mention of TigerStyle, assertion density, invariants, safety-critical style, or coding standards. Do not skip it for small changes — a two-line patch still owes its assertions and its why.
argument-hint: "[check <path>] | [design <what you are about to build>]"
---

# TigerStyle

**The rules are `references/tiger-style.md` — TigerBeetle's document, verbatim. Read it at
the start of either mode.** Don't work from memory of it; don't substitute a summary.

Two jobs: **design** (before the code exists — a plan precise enough to type from) and
**check** (after it exists — ranked findings with locations). **You do not write the code.**
If asked for an edit, write it and hold it to the rules; otherwise stop at the plan.

Safety > performance > developer experience. That order breaks ties and ranks findings.

## Project context first

Look for `.tigerstyle.md` at the repo root, then a `## TigerStyle` section in `AGENTS.md` /
`CLAUDE.md` / `CONTRIBUTING.md`. If there is none, infer from formatter config, a well-tended
module, and the build file — then say in one line what you inferred. **Where the project and
the document disagree, the project wins.** Don't re-report debt the project already tracks.

Then translate. Most of the document transfers unchanged; these parts are Zig- or
TigerBeetle-specific:

| The document says | Read it as |
|---|---|
| No memory dynamically allocated after initialization | Every allocation decided up front, explicit allocator, named lifetime. Per-iteration data from a pre-sized arena that resets. Nothing allocating where latency matters. |
| Avoid architecture-specific `usize` | Same for your language's architecture-sized type. Unavoidable at the boundary; keep it out of fields and public signatures, and bounds-check the narrowing conversion. |
| `zig fmt`, 4 spaces, 100 columns | The project's formatter and limit. Take its output. |
| For the rest, follow the Zig style guide | The project's convention, consistently. |
| `@divExact` / `@divFloor` / `div_ceil` | The language's explicit-rounding equivalent. A bare `/` hides a decision. |
| Zig's `options: struct` | Named arguments, options struct, or wrapper type — anything that makes two same-typed adjacent parameters unswappable. |
| Zero dependencies | A new dependency needs a stated reason and a narrower alternative ruled out. |
| `scripts/*.zig` not `*.sh` | Tooling in the project's own language. |
| VOPR / simulation testing | The project's strongest testing tool. A fuzzer proves presence of bugs, not absence. |

Everything else applies as written. Work out the local spelling from the codebase and say
what you assumed.

## Design

Four questions, answered before any code is written:

1. **Bound** — what limits the work? Which named constant, and what happens at the limit?
2. **Assertions** — which preconditions, postconditions, invariants? Which of them check what
   the type system and the project's tooling cannot already see?
3. **Failure modes** — which errors, returned how, handled by whom? Which are *operating*
   errors that return, and which are *programmer* errors that assert?
4. **Allocation** — which allocator or arena, freed when, any of it where latency matters?

Can't answer all four? The design isn't finished — think more, don't start typing.

Then: sketch the cost with real numbers; settle names now, before there are call sites;
place the branches in the parent and the loops in helpers, each piece inside 70 lines of
logic; mark what you're unsure of.

Output signatures, order of operations, the assertions spelled out, error paths, and the
unwind. Concrete beats abstract — but stop at the plan.

## Check

Three disciplines:

- **Reconstruct the author's reason before judging.** Much of what looks wrong is a
  deliberate answer to a constraint you haven't met. If you can't state the reason, you're
  not ready to call it a mistake.
- **Verify what's checkable** — whether a "constant" is constant, a branch reachable, a
  comment still true, a value bounded anywhere. Run the compiler, grep the call sites. Having
  rules in front of you makes pattern-matching tempting. What you couldn't verify is a
  question, not a finding.
- **Severity by consequence, not by which rule broke.** What happens if this is wrong, and
  how loudly does it fail? Silent wrong answers outrank crashes.

| Severity | Test |
|---|---|
| **CRITICAL** | A bug, or the only thing preventing one is a caller that happens to behave. Unbounded loop, ignored error, missing bound permitting an out-of-range write, allocation where latency matters, state duplicated where drift is silent. |
| **MAJOR** | Correct today but resists reasoning, so the next edit is a coin flip. Function far past 70 lines, compound conditions hiding several failure modes, architecture-sized types crossing an API boundary, near-zero assertion density in real arithmetic, five return values at a call site. |
| **MINOR** | Naming, ordering, comments, formatting. Worth fixing, never worth blocking on. |

Missing assertions is not automatically critical: barely minor in a pass-through, critical
where the missing bound *is* the bug.

### Output

```markdown
## TigerStyle check: `<path>`

<What this code is for, and the headline finding.>

### Critical
**`path:line` — <rule>**
*What it does:* <the author's intent, reconstructed.>
*Finding:* <the defect and the concrete failure it permits.>
*Fix:* <smallest change that closes it.>

### Major
<Same shape, a paragraph each.>

### Minor
| Location | Rule | Issue |
|---|---|---|

### Gray areas
<Would flag if sure. Say why it's debatable.>

### Aligned
<Brief — what's right, so the next edit doesn't undo it.>

### Fix first
1. <three to five, ordered>
```

Short as the findings allow. Asked for everything however small? Give it — still ranked,
still with fix-first, so the small things can't bury the large ones. For a quick pass:
`SEVERITY | path:line | rule | issue`, one line each.

## Judgement, not pedantry

**Usually not violations:** length that's all formatter-wrapped signatures and struct
literals; an architecture-sized integer the language's own API handed you; a defaulted
parameter with a documented sentinel; an optional for something that may genuinely be absent;
a rule broken deliberately with the reason beside it.

**Be stubborn about:** unbounded loops, unchecked errors, discarded failures, allocation
where latency matters, duplicated state, and a function that mutates what it was only asked
to compute.

When a rule gets bent, say which and why.
