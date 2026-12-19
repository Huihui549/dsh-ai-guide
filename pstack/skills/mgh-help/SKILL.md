---
name: mgh-help
description: Guides users through /mgh-mode, picking the skill or playbook for a task, and wording a prompt they can send. Type /mgh-help with a question.
disable-model-invocation: true
---

# mgh help

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. This profile is DSH + the current DeepSeek model + local git + Qt/embedded work. Do not mention Cursor-only setup.

Answer the user's question about pstack, hand them a prompt they can send, and read the file the answer came from. For a help question, don't start the work.

A message that asks for work, such as "use pstack to fix this bug", is not a help question. Read [`mgh-mode`](../mgh-mode/SKILL.md) and do the work under it.

## Find out what they need

Infer the need from the message and the conversation. A named situation, such as "which skill reviews a diff?", goes straight to its section. If the need is still unclear, ask one multiple-choice question with `ask_user_question`, then answer only the section they pick:

- Start a task with `/mgh-mode`
- Pick a skill for a situation
- Fix a run that went wrong
- Make pstack my own

Check the state that changes the answer, and mention it only when it does:

- No `verify-*` skill or other app harness in the project means agents have no scripted way to drive the app. Mention `/create-verification-skill` when the question is about proving a change works.
- No `AGENTS.md` means the repo has no always-on local rules. Mention it when the question is about style or repeated corrections.

## Start a task with `/mgh-mode`

`/mgh-mode` matches the task to a playbook, copies the playbook's steps into the todo list, and runs the other skills as the steps need them. A good prompt states the goal and how to tell it's done. It doesn't list skills, because a hand-written sequence tends to drop or reorder steps the playbook would keep. Read [`references/prompting.md`](references/prompting.md) before you help word one.

In DSH, `/mgh-mode` applies to the message it is attached to. Start each new task with it. It uses the same DeepSeek model for every subagent; there is no model or reasoning-level choice to make.

## Pick a skill

The default answer is `/mgh-mode`, which runs most of the others when its steps need them. Name a skill directly when the user wants more or less of something than the playbook gives. Read the skill before you recommend it, and give one example prompt.

| The user wants to | Skill |
|---|---|
| Do any non-trivial task with rigor | [`/mgh-mode`](../mgh-mode/SKILL.md) |
| Check a factual claim against a file, count, or runtime behavior | [`/fact-check-mgh`](../fact-check-mgh/SKILL.md) |
| Check that the agent understood their goal and the problem before it starts | [`/in-your-own-words`](../in-your-own-words/SKILL.md) |
| Get a prompt rewritten deeper, not bigger, before sending it | [`/sharpen`](../sharpen/SKILL.md) |
| Learn the expert words for what they're building and get their description rewritten | [`/reframe`](../reframe/SKILL.md) |
| Know how code works now, or where new code should live | [`/how`](../how/SKILL.md) |
| Know why code is shaped this way, or where a number came from | [`/why`](../why/SKILL.md) |
| Understand a change or subsystem, explained plainly | [`/teach`](../teach/SKILL.md) |
| Catch up on their own recent work on a topic | [`/recall`](../recall/SKILL.md) |
| Catch up on what changed in this chat since their last message, shortly | [`/ketchup`](../ketchup/SKILL.md) |
| Catch up like `/ketchup`, in a short slideshow or subtitled video | [`/ketchup-video`](../ketchup-video/SKILL.md) |
| Know what a small diff could break outside itself | [`/blast-radius`](../blast-radius/SKILL.md) |
| Settle types and module shape before code that crosses a function boundary | [`/architect`](../architect/SKILL.md) |
| Get several attempts at one brief, merged into the best one | [`/arena`](../arena/SKILL.md) |
| Run parallel checks over slices, or race workers locally | [`/swarm`](../swarm/SKILL.md) |
| Have several same-model angles review a diff and try to break it | [`/interrogate`](../interrogate/SKILL.md) |
| Fix a bug test-first when a cheap local test exists | [`/tdd`](../tdd/SKILL.md) |
| Strip comments before review, using a reviewer that didn't write them | [`/no-comments`](../no-comments/SKILL.md) |
| Clean AI tells out of prose | [`/unslop`](../unslop/SKILL.md) |
| Write docs, an RFC, a README, or a commit message to a standard | [`/technical-writing`](../technical-writing/SKILL.md) |
| Keep docs in sync with the current code or skill changes | [`/sync-docs-mgh`](../sync-docs-mgh/SKILL.md) |
| Commit the current changes in theme-focused commits | [`/commit-mgh`](../commit-mgh/SKILL.md) |
| Write a copy-ready handoff prompt from the current session | [`/handoff-mgh`](../handoff-mgh/SKILL.md) |
| Hear the last reply again in plain words | [`/bro`](../bro/SKILL.md) |
| Give agents a scripted way to drive the app and prove behavior | [`/create-verification-skill`](../create-verification-skill/SKILL.md) |
| Vet a performance number before reporting or acting on it | [`/benchmark-checklist`](../benchmark-checklist/SKILL.md) |
| Run a large or cross-cutting change, or one to review after stepping away | [`/figure-it-out`](../figure-it-out/SKILL.md) |
| Keep a decision log during a run, and review it afterward | [`/show-me-your-work`](../show-me-your-work/SKILL.md) |
| Turn their own working habits into a personal mode skill | [`/automate-me`](../automate-me/SKILL.md) |
| Create a new personal skill, including naming and registration | [`/new-skill-mgh`](../new-skill-mgh/SKILL.md) |
| Turn what a finished task taught into skill edits | [`/reflect`](../reflect/SKILL.md) |
| Stop agents from repeating the same mistakes in this repo | [`/correct`](../correct/SKILL.md) |
| Audit agent-facing prose, replace enforceable rules with code and checks, and prune the rest | [`/no-prose`](../no-prose/SKILL.md) |
| Find their way around the mgh skills | `/mgh-help` |

If a skill directory next to this one is missing from the table, read its frontmatter and route by its description. The base pstack mode and help remain available at `/poteto-mode` and `/poteto-help`.

Close calls:

- `/how` explains what the code does. `/why` explains the reasons. `/teach` runs one or both and explains the result plainly.
- `/arena` gives every worker the same brief and merges the best parts. `/swarm` splits work into slices or a race and returns one report.
- `/interrogate` reviews the diff. `/blast-radius` looks for breakage outside the diff and proves the one fact that makes the change safe.
- `/recall` rebuilds context across recent chats. `/ketchup` covers only this chat since the user's last message. Resuming one specific chat or branch is the Session pickup playbook.
- `/figure-it-out` designs one rigorous run. The Autonomous run playbook drives one task to a finish condition.
- `/correct` starts from recurring agent mistakes and encodes fixes. `/no-prose` audits existing docs, rules, and skills top-down and deletes prose that fails a blinded ablation.

## Playbooks

Playbooks are step lists under `../poteto-mode/playbooks`, not skills, so they have no slash command. `/mgh-mode` uses them; describing the task picks one, and these phrases name one directly:

- "take over this branch" runs Session pickup.
- "pause safely" runs Pause safely.
- "run the eval playbook" runs Eval.
- "plan this multi-phase change" runs Multi-phase plan.
- "clean up worktrees" runs Worktree cleanup.
- "I'm going to bed" or "run until done" runs Autonomous run.

Without `/mgh-mode`, a phrase such as "take over this branch" does not start a skill. The Playbooks section of [`mgh-mode`](../mgh-mode/SKILL.md) lists every playbook.

pstack has no planning skill. For work that spans phases, use the [Multi-phase plan playbook](../poteto-mode/playbooks/multi-phase-plan.md), which writes the plan and doesn't implement it. For a design question, the Prototype playbook or `/architect` settles it in code first.

## Principles

One-rule judgment skills are named `principle-*`. They are not playbooks. `/poteto-mode` indexes them in its `Principles` section. Invoke one directly with `/principle-<name>` when needed; the full list is in [USAGE.md](../../docs/USAGE.md).

## Fix a run that went wrong

| Symptom | Fix |
|---|---|
| The mode stopped applying after a few turns | DSH applies `/mgh-mode` to one message. Start each new task with it. |
| A question got treated as the next step of the last task | Say "new task", or say the turn doesn't need the mode. |
| A skill didn't load on its own | Workflow skills are slash-only unless marked model-invocable. Type `/name`, or have the parent read the SKILL.md. `fact-check-mgh` and `in-your-own-words` can be model-invoked. |
| Parallel agents overwrote each other | Give each agent its own worktree. |
| An overnight run moved but finished nothing | Give a finish condition that can pass or fail. Use DSH goal/schedule at a fixed interval, not a duration. |
| The reply claims success from a green build | Ask for the real command, flow, stored value, or profile. |

For a run that drifts, [`references/prompting.md`](references/prompting.md) has one-line steers.

## Make pstack my own

- [`/automate-me`](../automate-me/SKILL.md) drafts a personal `mgh-mode` skill from the user's own history.
- [`/new-skill-mgh`](../new-skill-mgh/SKILL.md) creates a personal skill end to end: naming, creation, junction, and docs.
- [`/reflect`](../reflect/SKILL.md) after a session turns its lessons into skill edits the user approves.
- `/mgh-mode write a skill for <workflow>` runs the authoring playbook. The eval playbook tests a skill change blind.
- Name new personal skills with the `-mgh` suffix, as in `fact-check-mgh`.

## Reply

Lead with the answer. Give at most one example prompt in a code block, adapted from [`references/recipes.md`](references/recipes.md) when one fits, then the link to that file. Keep it short unless the user asked for the whole map.
