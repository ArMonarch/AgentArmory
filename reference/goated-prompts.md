# Mitchell Hashimoto's "Goated Prompts"

Transcribed from his Apple Notes note "Goated Prompts" (dated November 25, 2026), shown on his phone in the interview. Parts cut off on screen are marked [cut off]. Rex is his own terminal app; "hunk diff" is a diff viewer he runs next to each agent. The model version is updated to Opus 5.6; his note says 5.5.

**Simplification:**

> Now do a pass through this diff and look for any simplification opportunities (result in net less code). We want to avoid overdefensive validations that are already asserted ahead of time or result in acceptable errors downstream. We want to avoid overly generalized functions or small one-time-use helpers. We want to avoid tests that are redundant or not valuable enough. There may be none. If so, just say so.

**Incremental commits:**

> Break this work down into incremental commits on top of each other. We don't want anything too small, but we don't want one mega commit either. We want to prioritize each commit shipping incremental work that is reviewable. Don't make the [cut off]

**Dispatch (title not visible):**

> This looks good. Lets dispatch the handoffs that can start in parallel using Rex. The setup is as follows:
>
> - Find the session that applies to this set of work (confirm with me if uncertain)
> - Create a new tab per handoff
> - Within each tab, start the handoff with claude using opus 5.6 medium
> - Create a split to the right in each tab which has hunk diff running in the worktree directory it creates (wait for it to exist)
> - Make sure no handoff commits, leave everything unstaged so we can review.
>
> As these get done, I will tell you I approve them (or not). For approved handoffs:
>
> 1. Get the proper handoff from it. Asking it to write it to a file is a good way to do this.
> 2. Commit the changes into the proper place as noted in the handoff. Or wherever I specify.
> 3. Close the Rex tab for it.
>
> For commits, follow these rules: write the commits in Mitchell style. That means no jargon, semicolons, emdashes, etc. Simple explanations of what was done and why. Include benchmarks if that is relevant (but don't run any, only if it was part of the handoff include what was already run). Include references if necessary. Make the commit message easily understandable and human friendly. Do not use a co-author. Do not push.
>
> As you read their reports, if there are follow ups, improvements or anything, you have my permission to write future handoffs and dispatches as needed.

**PR review:**

> Adversarially review this PR. Check it for correctness, performance claims, any missing improvements that would make it better. Produce a report. Use dynamic [cut off]
