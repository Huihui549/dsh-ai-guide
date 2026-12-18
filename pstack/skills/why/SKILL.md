---
name: why
description: "Use for 'why does X work this way', 'why we picked Y', design rationale, regressions, postmortems, or data-backed thresholds. Returns a cited read on decisions and tradeoffs. Use how for runtime behavior."
disable-model-invocation: true
---

# Why

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. Use local git and any record the user provides. Do not call `gh` or `glab`.

Answer from the record, not the code: read the commits and available discussions that introduced the target and each later change, and other sources if the trail is thin. In this profile the record is normally `git log`, `git show`, commit messages, and local notes. If there is no discussion record, say so and use what git contains. Cite what the authors wrote, mark your own inferences as inferences, and say what the record does not answer.
