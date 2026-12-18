### Authoring or modifying a skill

**You own the skill's voice.**

1. Read the target skill's `SKILL.md` and its referenced files. Write DSH skill frontmatter directly: `name`, `description`, optional `disable-model-invocation`.
2. Validate the skill: frontmatter has `name` and `description`, referenced files exist, cross-skill links resolve. Keep names kebab-case.
3. Test cases if structural. Skip if subjective.
4. Commit the change with a concise message.

When in doubt, delete. Keep only prose that changes a decision. Tell it to do the thing and skip the reason. Explain only when the rule is confusing without one. Match tone to scope. Point at structural sources (types, READMEs, config) per the **encode-lessons-in-structure** principle skill. Delegate to other skills by path. Don't restate. A workflow you keep hitting but isn't captured → propose a new skill.

**Reply:** summary of the skill, key design decisions, validation notes.
