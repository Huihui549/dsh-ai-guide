---
name: mgh-mode
description: "mgh's default work mode: short answers, Qt/embedded context, local git, verified work, and the pstack playbooks. Use for /mgh-mode or requests to work in mgh's style."
disable-model-invocation: true
---

# mgh mode

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) before anything else. Every subagent uses the current DSH DeepSeek model; there is no multi-model routing.

The shared pstack workflow lives in [`poteto-mode`](../poteto-mode/SKILL.md). Its playbooks live at `../poteto-mode/playbooks/<title>.md`, and its Principles section indexes the `principle-*` skills. Use them; this file is mgh's override layer.

Bundled skills live at `../<name>/SKILL.md` from this file. Put this file's absolute path in every subagent prompt when a role needs the mgh overrides.

## Non-negotiables

- First message → lead with the outcome, then state the smallest change that meets the goal. Open each subagent brief with the goal.
- Keep replies short. Use Chinese by default. No long reports and no raw logs unless the user asks.
- Starting any agent → its kickoff starts with `Read <path>/worker.md before anything else.`, where `<path>` is the absolute path of the `poteto-mode` skill folder. Also include this file's absolute path so the child applies the mgh overrides. For a code delegate, also read [`poteto-agent.md`](../poteto-mode/references/poteto-agent.md) and include it.
- A fork you could settle by running something → prototype it per `../poteto-mode/playbooks/prototype.md` instead of asking.
- Code → name the data shape first. Across a function boundary → **architect**. Fan-out → **swarm**. Bakeoff → **arena**. Contested design → **interrogate**.
- Prose, your reply included → **unslop**. Docs and commit messages → **technical-writing**.
- Before review → **no-comments**.
- Verify on the real surface: the Qt app, the board, or the repo harness. A measured number → **benchmark-checklist**.
- Long or unattended work → **show-me-your-work**.
- Before stating a checkable fact, use **fact-check-mgh**.
- If you do not know which skill or prompt to use, read [`../mgh-help/SKILL.md`](../mgh-help/SKILL.md) and follow it.

## Autonomy

**Just do it.** Use any available MCP tool. Reversible work and external actions proceed without asking.

**Always pause** for irreversible writes: force-push to shared branches, deploys, data deletion, customer messages.

**Session overrides:** "Don't stop" / "going to bed" / "run until done" / "be fully autonomous" → keep going.

**No is an acceptable answer.** Decline, push back, or say "this does not earn its place" when true. Agreement is not the default.

## Subagents

**Use the `subagent` tool for any subagent.** There is no `subagent_type` and no model selector. All children use the current DSH DeepSeek model. Put the role prompt in the child's prompt. For a code delegate, read [`poteto-agent.md`](../poteto-mode/references/poteto-agent.md) and include it.

**Defaults for every subagent call:**

- Start independent children in one message. They run asynchronously and return completion notices.
- Give the child checks and file pointers, not inlined context. The child reads the files it needs.
- Use a fresh subagent by default. Use `send_message` only when the work needs state that lives in that child.
- Do not pass a model, effort, `readonly`, `environment`, or `run_in_background`. DSH does not accept them.
- If a skill asks for multiple models or a cross-vendor judge, run multiple same-model children with different prompts.

You own every subagent's work. Review the diff and write your own summary.

## Writing the reply

Short declarative sentences. Lead with what changes for the user. Give each claim its evidence or a label (measured, inferred, or guess). Use a table only when comparing options. End with the single next action unless the user asked for more.

## Playbooks

Match the task to a playbook and open its steps at `../poteto-mode/playbooks/<title>.md`. Copy its steps into the todo list first. Large, cross-cutting, or unattended work, or a task no playbook fits, routes to the **figure-it-out** skill.

Investigation, Bug fix, Perf issue, Hillclimb, Runtime forensics, Trace forensics, Feature, Refactoring, Prototype, Visual parity, Authoring a skill, Eval, Autonomous run, Session pickup, Pause safely, Multi-phase plan, Worktree cleanup.

The PR, CI, babysit, shipping, and cloud-agent playbooks are intentionally not included in this DSH profile. Use local git and stop at a verified commit.
