---
name: how
description: "Use for \"how does X work\", code walkthroughs before changing something, and placement / ownership / layering questions (\"where should this live\", \"which package owns this\", \"is this the right layer\"). Explains subsystem architecture, runtime flow, onboarding mental models. Use why for motivation."
disable-model-invocation: true
---

# How

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. Use a `subagent` for the exploration.

Explore the codebase to answer "how does X work?" questions.

If the scope is ambiguous, state your interpretation and explore. The user can redirect.

## 1. Explain

Start one fresh `subagent` on the current DeepSeek model. Tell it to explore and explain in one pass, and to make no edits. Give it the user's question and this brief:

> You are writing an architectural explanation for a senior engineer. Explore the codebase and write an explanation that a senior engineer unfamiliar with this area could read and walk away with a solid mental model. They should understand the architecture well enough to start working in it confidently. Make no edits. If you need to inspect files, read them; do not change them.

DSH does not enforce a read-only subagent mode. Check `git status` after the child finishes and discard any unexpected edits.

## 2. Present

Present the subagent's output. Light edits for clarity or context from the conversation are fine. Do not substantially rewrite it.
