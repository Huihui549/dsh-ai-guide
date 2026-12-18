---
name: handoff-mgh
description: "Generate a copy-ready handoff prompt from the current session, todo list, git status, and uncommitted changes. Type /handoff-mgh."
disable-model-invocation: true
---

# Handoff

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first.

Start the handoff as soon as this skill is invoked. Do not ask questions. If a fact is missing, mark it unknown in the prompt. Read the state, then reply with one fenced code block that holds the handoff prompt. Do not commit or push.

## Read the state

1. Read the current conversation and the session todo list. Take the task, decisions, verified results, and open questions from them.
2. Use the repository that the task changed. Run `git status --short`, `git branch --show-current`, and `git diff`. Read untracked files that matter.
3. Check for `AGENTS.md` at the repo root. When it exists, name it as the rules entry. Do not copy its contents.
4. Never include passwords, tokens, keys, or other secrets. Name a file instead when the change touches one.

## Build the prompt

Include only background that the repo and skills do not already carry:

- Project path and current branch.
- Current task state: the task and where it stands.
- Done and verified: what is finished and the evidence for it. Mark anything unverified.
- Uncommitted changes: each path and a short summary. Include changes that predate the task when they are still in the tree.
- Open questions: unresolved decisions and blockers.
- Next entry: the file, command, or task to open first.
- Rules entry: `AGENTS.md` when present.

Do not repeat rules that live in a skill or `AGENTS.md`. Do not paste large diffs or logs. Do not write a detailed execution plan and do not decide the approach for the next model. Do not state a fact that the conversation or git state does not show.

## Output

Reply with only the fenced code block that holds the prompt. Write it in the user's language. Keep it short enough to paste into a new session.
