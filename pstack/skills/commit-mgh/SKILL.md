---
name: commit-mgh
description: "Commit the current changes as concise, theme-focused commits. Type /commit-mgh or 提交git吧."
disable-model-invocation: true
---

# Commit

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first.

Commit only the changes from this task. The user may omit the split, the type, and the wording. Infer them from the diff, the conversation, and recent commits. Do not push. Do not edit unrelated files.

## Read the changes

1. Run `git status --short`, `git diff`, and `git diff --cached`. Read each untracked file that the status lists.
2. Use the conversation to mark the changes this task made. Leave changes that predate the task alone. If the task's change set is unclear, ask which paths belong to this task.
3. Read the recent subjects with `git log -10 --oneline` to match the repo's commit type and language.

## Split by theme

1. Group the task's changes by purpose. One commit holds one theme.
2. Stage only the paths or hunks for the current theme. When one file spans themes, stage only that theme's hunks with `git add -p` or a patch.
3. Commit feature, fix, and doc changes separately when they are separate themes.
4. Leave changes for another theme uncommitted until their turn.

## Write the message

Read [technical-writing](../technical-writing/SKILL.md) before you write the message. Follow its commit-message rules.

- Use a type prefix such as `feat`, `fix`, `docs`, or `refactor`.
- When the change includes a version number, write `type: <version> <topic>`. Copy the version exactly as the project writes it.
- Otherwise write `type: <topic>`.
- Keep the subject short and specific. Add a body only when the reason is not clear from the diff.
- Find the version in the project's version file, version constant, or release notes. When several version numbers change, use the project's main version. Ask when you cannot tell which one is the main version.

## Finish

1. Confirm that the staged diff holds only the current theme's changes.
2. Commit with the message. Do not amend an earlier commit.
3. Repeat for each theme. Then run `git status --short` and report each commit with its subject and paths. List any task changes and unrelated changes that remain uncommitted.
4. Do not push. Do not change files that the task did not change.
