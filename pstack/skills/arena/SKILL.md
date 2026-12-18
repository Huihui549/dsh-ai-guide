---
name: arena
description: "Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for /arena, 'arena this', 'throw it in the arena', or when one attempt at a non-trivial artifact would lock in the wrong shape."
disable-model-invocation: true
---

# Arena

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. Use the current DeepSeek model for every child; there is no multi-model panel.

Open a todo list with one entry per phase (Frame, Fan out, Cross-judge, Pick, Graft, Verify) before launching anything.

## Phase A: Frame

Every candidate gets the same prompt, so the prompt is the contract.

1. State the artifact each candidate is producing.
2. Derive the rubric: 3-6 concrete gradeable criteria for what success looks like on *this* task. It is the picker's tool in Phase D. Candidates only see the task.
3. Choose the number of runners. Default to 3. Every runner is a `subagent` on the current DeepSeek model. Give each a different angle: different architecture, different state model, different UI flow, or different tradeoff. Do not ask for different models.
4. Give each candidate its own output location (a git worktree where possible, otherwise a temp directory under the workspace), per the **separate-before-serializing-shared-state** principle skill. Never let two candidates write the same file.

## Phase B: Fan out

Start all candidates in one message with the `subagent` tool. Each prompt contains the task, the path to shared grounding, its output path, and instructions to produce the artifact plus a short rationale naming the alternatives it considered and what it rejected.

If a candidate produces no output, proceed with N-1 and note the dropout.

## Phase C: Cross-judge

After the candidates finish, start one same-model judge as a separate `subagent` with a clean prompt. The judge scores each candidate by path label on each rubric criterion and recommends a base. The judge never sees the other model names or rankings.

Because only one model is available, do not claim a cross-vendor check. The judge exists to reduce self-review bias through a fresh prompt. If the judge is unnecessary for a small task, say so and skip it.

## Phase D: Pick a base

Read every candidate end to end before picking. Score each against the rubric criterion by criterion, not on holistic feel, and compare with the judge. Agreement on the base confirms the pick. Disagreement means one of you is biased or the rubric was ambiguous. Read both rationales before deciding.

Pick the base a future maintainer can extend most easily without breaking invariants. When two feel tied, prefer the cleaner boundary or smaller API, per the Laziness Protocol.

## Phase E: Graft

Walk each losing candidate once more for what is worth porting into the base, usually one or two things per candidate, not most of it. Fold each graft in by hand, per the **redesign-from-first-principles** principle skill, so the result stays coherent under one mental model. Don't paste mechanically.

If the candidates converge on one shape, that is strong agreement. Note it and ship the consensus shape. No graft is needed. If they wildly diverge, Phase A was under-specified. Reframe and re-run rather than averaging the divergence.

## Phase F: Verify

Verify the synthesized artifact like any other output, per the **prove-it-works** principle skill. If verification finds a problem the arena missed, either Phase A was wrong (re-frame and re-run) or a candidate caught it and you missed the graft (go back to Phase E). Don't paper over it.

## Outputs

One synthesized artifact, with a short synthesis note naming the base and why, the judge's verdict or that Phase C skipped the judge, each graft with its source candidate, what was rejected and why, any convergence or dropouts, and the verification result.
