# pstack for DSH

This is a DSH-oriented copy of pstack's skills. It keeps the engineering workflows and principles and removes Cursor-only runtime requirements and multi-model orchestration.

## Runtime

- Host: DeepSeek Harness (DSH).
- Model: the current DSH DeepSeek model only. There are no local models, no multi-model panels, and no cross-vendor judge.
- Host OS: Windows with PowerShell. Target work: Qt on embedded Linux boards.
- Version control: local git. No GitHub PR/CI, Bugbot, cloud agents, Cursor Automations, or Canvas.

The mapping from upstream Cursor names to DSH is in [`skills/poteto-mode/references/dsh-runtime.md`](skills/poteto-mode/references/dsh-runtime.md). Every skill that needs it reads that file first.

## Use

The skills are normally linked into a DSH skill root, such as `~/.dsh/skills`, so DSH discovers them. The directory name must be the skill name.

- `/mgh-mode` is mgh's default entry. It uses the pstack playbooks.
- `/mgh-help` helps pick a skill or word a prompt for mgh.
- `/fact-check-mgh` checks a factual claim against the real artifact.
- `/sync-docs-mgh` (short form `同步文档`) checks the current changes and updates the docs they affect. Example: `/sync-docs-mgh` after renaming a flag updates every doc that names the old flag.
- `/commit-mgh` (short form `提交git吧`) commits the current changes in theme-focused commits. Example: `/commit-mgh` after a feature and its docs update.
- `/handoff-mgh` writes a copy-ready handoff prompt from the current session, todo list, git state, and uncommitted changes. Example: `/handoff-mgh` at the end of a work session.
- `/poteto-mode` and `/poteto-help` remain the base pstack entry and help.
- `/automate-me` can build or refresh `mgh-mode` from the current DSH conversation.
- `/new-skill-mgh` guides naming, creates a personal skill, registers it in `~/.dsh/skills`, and updates the docs.
- `/recall`, `/no-prose`, and `/show-me-your-work` are retained because the user uses them.

Most workflow skills use `disable-model-invocation: true`; `fact-check-mgh` and `in-your-own-words` can be model-invoked. Invoke a workflow skill explicitly with `/name` or by reading its `SKILL.md`. New personal task skills use the `-mgh` suffix; the core personal entries are `mgh-mode` and `mgh-help`.

## What changed from upstream pstack

- All Cursor subagent and model-routing fields were removed. Subagents use the current DSH model.
- The Cursor plugin manifests and the generic plugin manifest were removed.
- Multi-model crews became multiple same-model agents with different prompts.
- Cursor rules, transcripts, hooks, Automations, Bugbot, Canvas, Custom Modes, `/loop`, `/create-skill`, and `/visualize` were removed.
- PR, CI, babysit, shipping, autopilot, and cloud-agent playbooks were removed. Work ends at a verified local commit.
- The standalone xAI voice skills and the other Cursor plugins were removed.
- Formal verification, `statechart`, `typescript-best-practices`, `setup-pstack`, `make-bot-ui`, and `maintain-verification-skill` were removed.
- The Windows logging helper is `skills/show-me-your-work/scripts/log.ps1`.
- The personal skills `mgh-mode`, `mgh-help`, `fact-check-mgh`, `new-skill-mgh`, `sync-docs-mgh`, `commit-mgh`, and `handoff-mgh` were added. New personal task skills use the `-mgh` suffix.
- The legacy Cursor guide under `docs/guide/` was removed. The current docs are this README, [`docs/USAGE.md`](docs/USAGE.md), and the DSH runtime rules.

## Layout

- `skills/` — DSH `SKILL.md` bundles and their playbooks, references, and scripts.
- `docs/README.md` — docs index.
- `docs/USAGE.md` — what context each skill needs and example prompts.
- `skills/poteto-mode/references/dsh-runtime.md` — the DSH runtime mapping.
- `skills/poteto-mode/references/poteto-agent.md` — the code-delegate role prompt.
- `skills/no-comments/references/comment-sicko.md` — the comment-review role prompt.

## License

MIT. See [`LICENSE`](LICENSE).
