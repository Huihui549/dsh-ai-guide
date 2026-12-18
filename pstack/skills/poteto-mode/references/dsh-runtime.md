# DSH runtime rules

Apply these rules to every pstack skill. They override Cursor names and fields in the skill body. If this file asks for something DSH does not have, skip that step, say so in one line, and continue with what is possible.

## Model

- Only the current DSH DeepSeek model is available. There are no local models and no other model families.
- Every subagent inherits the parent's model. Never pass a model, effort, family, or vendor slug.
- Where a skill says "multi-model", "cross-vendor", "review panel", "arena judge", or "another vendor", use multiple subagents on the same model with different prompts, or one same-model judge. Do not pretend a second vendor exists.
- Do not reference Fable, Opus, Sonnet, Haiku, Gemini, Grok, GPT, Composer, or any `claude-*` slug.

## Subagents

- Use the `subagent` tool for a fresh child. Use `subagent_fork` only when the child needs this conversation.
- There is no `subagent_type`. Put the role or brief in the prompt. When a role file is named, read it and include its text.
- There are no `model`, `readonly`, `environment: "cloud"`, `cloud_base_branch`, or `run_in_background` fields. Omit them.
- DSH starts subagents asynchronously. Start independent children together. Wait for completion notices, then synthesize.
- When a skill says `Task` or `Agent`, use `subagent`.
- When a skill says to resume a subagent, use `send_message` only for a local child that still exists; otherwise start a fresh subagent with the prior result in the prompt.

## Tools and paths

- `AskQuestion` -> `ask_user_question`.
- `TodoWrite` / todolist tool -> `todo_write`.
- Reading or following another skill: read its `SKILL.md`. DSH's slash-invoked skills are usually not model-invocable; do not assume the skill catalog contains them.
- `Grep` / `Glob` -> DSH `grep` / `glob`. Prefer them over shelling out to `rg` or `find`.
- Shell is Windows PowerShell. Use commands that work in Windows PowerShell 5.1 or PowerShell 7; do not assume `pwsh` is on PATH. Do not assume `bash`, `sh`, `jq`, `rg`, `bun`, `gh`, `glab`, `origin`, `graphite`, or `tmux`. If a shipped script requires one, either use its PowerShell equivalent or skip that step with a note.
- `.cursor/skills` -> `.dsh/skills`; `~/.cursor/skills` -> `~/.dsh/skills`.
- `.cursor/rules` -> `AGENTS.md`; `~/.cursor/rules` -> `~/.dsh/AGENTS.md`.
- Cursor transcripts are not available. DSH sessions live under `~/.dsh/sessions` and are compressed; use the current conversation, the DSH UI's session export, or a user-provided export. Do not reference `.cursor/projects` or `agent-transcripts`.
- Use `read_image` for screenshots and `present` for deliverables.

## Cursor-only features: skip

- Cursor Automations, routines, webhooks, `update_state`, `SendToUser`.
- Bugbot and `/review-bugbot`.
- Cursor Canvas and `/visualize`; use Mermaid, screenshots, or a Markdown table.
- Custom Modes; the user invokes a skill with `/name` for the current message.
- `/loop`; use DSH's goal or schedule features if exposed, otherwise continue in normal turns.
- `/create-skill`; write a `SKILL.md` directly.
- Cursor cloud agents, `environment: "cloud"`, Cursor Origin, Graphite, GitHub PR/CI tools. Use local git: branches, `git diff`, `git log`, commits, and worktrees. Do not call `gh`, `glab`, `origin`, or `gt`.
- Figma MCP, xAI API, and other model providers. Skip or ask before assuming they exist.

## Output

- Keep the reply short. Lead with the outcome. Use a table when comparing several items.
- Do not paste long reports, transcripts, or raw logs unless the user asks. Link to files instead.
- If a step is unavailable, state it in one line and continue.
