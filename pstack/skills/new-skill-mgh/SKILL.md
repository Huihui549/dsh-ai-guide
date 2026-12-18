---
name: new-skill-mgh
description: "Create a new personal DSH skill from naming to deployment: propose names, write SKILL.md, register a junction in ~/.dsh/skills, update the skill lists, and validate. Use for /new-skill-mgh."
disable-model-invocation: true
---

# New skill

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) before anything else.

Create one new personal task skill. Its name ends in `-mgh`. Write it in the pstack skills tree, register a junction in `~/.dsh/skills`, update the skill lists, and validate. Do not commit; a separate commit skill owns commits.

## Not this skill

- A mode skill: `/automate-me`.
- A project-local `verify-*` skill: `/create-verification-skill`.
- An edit to an existing skill: `/reflect`.
- This skill creates a new personal task skill. If the request is another category, stop and ask which one.

## 1. Name it

Read the request and list the existing skill directories and `~/.dsh/skills` junctions. Propose two or three lowercase kebab names ending in `-mgh`. Each candidate must say what the user asks for and how it will be invoked. Check duplicates and near-collisions. Recommend one.

If the user already supplied a name, validate it; offer alternatives only when it breaks the convention or collides. Use `ask_user_question` for the choice unless the name is already fixed. Do not write files before the name is chosen.

## 2. Find the source tree

Default source: the pstack `skills` directory that this skill's junction points to. Resolve the target of `~/.dsh/skills/new-skill-mgh` and use its parent. Create the new skill at `<source-skills>/<name>/SKILL.md`. Do not create source files inside `~/.dsh/skills`. If the target cannot be resolved, ask before using `D:\HKProject\ai-guide\plugins\pstack\skills`.

## 3. Write the skill

Follow [authoring-a-skill](../poteto-mode/playbooks/authoring-a-skill.md), except skip its commit step.

- Frontmatter `name` must match the directory. Write one YAML scalar `description` that names `/<name>` and its short manual invocation. The slash command is the only entry; the description is not an automatic trigger.
- Use `disable-model-invocation: true` by default. Make it model-invocable only when the user asks for that.
- Keep the body to the steps the agent needs. State what the user may omit and what the skill infers. Use Markdown links for file references. When the new skill needs another skill internally, link its `SKILL.md` and say when to read it. The user still invokes only the new skill.

## 4. Deploy it

Create the junction `~/.dsh/skills/<name>` pointing to the source directory. Use a junction, not a copy. If the path exists, stop and ask; never overwrite a different target. If the source directory already exists, stop and ask.

Update every list that enumerates personal skills: `README.md`, `docs/USAGE.md`, and `mgh-help/SKILL.md`. Add the manual invocation and one short usage example. Keep the other entries unchanged.

## 5. Validate and reply

Check that the frontmatter name matches the directory, the description exists, relative links resolve, the junction target is the source directory, and DSH can discover the skill when possible. Check `git status` for only the intended changes. Do not commit.

Reply with the chosen name and why, the files created or changed, the junction path, the validation results, and one short prompt that invokes the new skill.
