---
name: automate-me
description: "Use for \"automate me\", \"create/update/refresh my -mode skill\", \"turn/capture my preferences or working style into a skill\", or wanting agents to follow how the user works. Drafts or revises a personal -mode skill from the current working style."
disable-model-invocation: true
---

# Automate me

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. The default personal handle is `mgh`; the default output is `mgh-mode`.

A guided flow for turning the user's working conventions into a skill agents will follow. The output is one `-mode` skill tailored to them. For this user, default to `mgh-mode`; if they name another handle, use that instead.

This skill orchestrates three things: an inline mining pass (below), direct authoring of a DSH `SKILL.md`, and the **unslop** skill. It does not rely on Cursor's built-in `create-skill`.

## Flow

### 0. Check for an existing skill

Look for an existing `mgh-mode` skill in the DSH roots: `.dsh/skills/**/mgh-mode/SKILL.md`, `.agents/skills/**/mgh-mode/SKILL.md`, `~/.dsh/skills/mgh-mode/SKILL.md`, and `~/.agents/skills/mgh-mode/SKILL.md`. Mode skills can also live under a personal category directory, so scan one level below the skills roots.

If one exists, confirm intent with `ask_user_question` unless the user already said "update my skill" or similar:

- Update the existing skill (default for repeat runs)
- Start fresh (rare; ask why before doing it)

Update mode changes the rest of the flow:

- Step 1 mines only history since the skill was last edited.
- Step 2 asks what's changed or missing, not what to capture from zero.
- Step 4 edits the existing file in place. Preserve sections the user has not contradicted. Revise ones with new evidence. Add new sections only for genuinely new rules.

### 1. Mine the user's history

DSH keeps sessions under `~/.dsh/sessions` as compressed logs. Use the current conversation directly. If the user provides a plain-text session export, read it. If the DSH UI offers an export, use that; otherwise do not try to decode raw `.zstd` files yourself. Do not read Cursor transcripts.

Survey recent agent conversations within the workspace for recurring patterns. If the user provides an export large enough to split, run parallel `subagent`s on slices; otherwise mine the current conversation. Each slice returns a short structured list of patterns with evidence pointers. Default signals worth hunting:

- Response preferences (length, tone, format, "dumb it down" corrections)
- Delegation habits (subagents, parallelism, how work is split)
- Verification posture (what "done" means, tests vs. live repro, reviewers)
- Code and prose discipline (style, principles cited, lint/format tools)
- Process conventions (branches, commits, worktrees, review/merge tooling)
- Meta preferences (fixing skills mid-task, proposing new ones)

Cross-check across slices before elevating a signal. Patterns seen in 2+ slices are high-confidence. Lone signals are weak and usually get dropped.

### 2. Ask the user directly

Mining misses intent that hasn't come up yet. Use `ask_user_question` with structured multi-choice options rather than asking the user to type from scratch.

Shape: one or two questions with 4-6 options each, using multi-select for category questions. Start broad ("Which areas matter most?"), then follow up on selected areas with specific options. After the structured rounds, one free-form chat question catches anything the options missed.

Don't dump 20 questions.

### 3. Cluster findings

Group the combined signals into sections. Common ones (use only what applies):

- **Response style**: length, tone, format.
- **Autonomy**: how much to do without asking, MCP tool use.
- **Understand first**: which skills to reach for when scoping or investigating a change.
- **Subagents**: default, parallelism, model-to-task, specialized workflows.
- **Prose and code discipline**: principles, lint tools, style guides.
- **Review and verify**: repro posture, verification skills, live testing.
- **Process**: git branches, commits, reviews, merge tooling.
- **Skills**: skill-authoring habits, fix-the-skill-first, proposing new skills.

Tailor the sections to this user: Qt/C++/QML, embedded Linux boards, Windows dev host, local git, AI used for ideas, and a strong preference for short replies.

### 4. Draft the skill

Write the skill directly; DSH does not have a `create-skill` built-in. Placement:

- If an existing `mgh-mode` skill is found, preserve its path and category. For a new mode, default to `.dsh/skills/mgh-mode/SKILL.md` in the project, or `~/.dsh/skills/mgh-mode/SKILL.md` if the user prefers a personal skill.
- Handle: default `mgh`. Frontmatter `name: mgh-mode`.
- Description: trigger on `mgh`, `/mgh-mode`, and "work in my style"; avoid generic keywords like "write code" or "review a branch".
- Frontmatter: one YAML scalar description. Use `description: >-` with indented lines when punctuation or wrapping requires it.
- `disable-model-invocation: true` by default. Opt out only if the user explicitly wants their mode to apply on every turn.
- Base the content on the user's observed conventions, not on `poteto-mode`. If a pstack principle is useful, reference it by path; do not copy its text.
- Keep the output short. A mode skill is a router, not a manual.

### 5. Iterate on prose

Apply the **unslop** skill and the DSH runtime rules to every line.

Show the draft to the user and take feedback. Expect multiple iterations. Cut ruthlessly. A mode skill is not a manual.

### 6. Land it

Write the skill file after the user approves. Commit it in a focused git commit only if the user asks. Do not push without permission.

## Guardrails

- **Don't overfit to one conversation.** A preference stated once and contradicted another time is noise. Require multiple instances before codifying it.
- **Don't be clever.** Restating other skills' contents, inventing metaphors, or writing "poetic" prose for an agent reader is cost without benefit. Keep it operational.
- **Reference, don't inline.** Other skills the user relies on should appear as path references, not pasted excerpts. Same for any principle docs they maintain elsewhere.
- **Keep sections minimal.** Only add a section if the user has a specific, non-default rule there. "Communicate clearly" is not a section. "Short paragraphs. Tables when comparing options. Bullets only when items are genuinely parallel." is.
- **Name conventions generic.** Use "the user" or "the human" in imperatives, not the author's first name.
- **Don't force symmetry.** If a user has no process rules worth writing down, skip the Process section entirely.

## Evaluation

A `-mode` skill is subjective output. A test-and-iterate benchmark loop is not useful here. Vibe-check with the user: does it read like them? Did it miss anything? Then ship.

Run a description-optimization loop only if the skill's trigger accuracy turns out to be a problem in practice.

## When not to use

- User wants a task-specific skill (not working conventions): author it directly, no mining required.
- User wants to capture one narrow workflow (e.g. "how I write commit messages"). That's a regular skill, not a mode skill.
