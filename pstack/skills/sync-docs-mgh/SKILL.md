---
name: sync-docs-mgh
description: "After code or skill changes, check the current diff and update the docs it affects. Type /sync-docs-mgh or 同步文档."
disable-model-invocation: true
---

# Sync docs

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first.

Update the docs that the current changes made wrong, incomplete, or stale. The user may omit the change set, the affected docs, and the doc standard. Infer them from the working tree and the conversation.

## Scope the change

1. Read the current change set. Default to uncommitted work. Run `git status --short` and `git diff HEAD`. Read each untracked file that the status lists.
2. When the user names a branch, commit, or path, use that range instead. If the repo has no git history, or the user says the change lives only in the conversation, read the files the conversation names.
3. Leave unrelated edits in the tree alone.

## Find the affected docs

1. List the facts that changed: symbol names, flags, paths, commands, defaults, counts, behavior, and skill names.
2. Search the docs for each fact with `grep`. Search the docs tree, root READMEs, and every list that names skills or commands.
3. Include docs that link to a changed or moved file even when the name did not change.
4. If no doc is affected, report that and stop.

## Update the docs

Read [technical-writing](../technical-writing/SKILL.md) before you write. Follow its mode choice for each doc and its rule to keep every claim true. Use one mode per doc. Split the doc and link when it mixes modes.

- Edit the sentence that is now wrong. Add a section only when the change needs new material.
- Mirror the names the code uses. Do not paraphrase a symbol, flag, or command.
- Update every example that fails under the change. Run the command you show when it is safe to run.
- Recompute every count. Recheck every link to a renamed or moved file.
- Keep the doc's language, structure, and voice.

## Validate and report

- Re-read each edited passage against the change set. Confirm that no changed fact is still stale elsewhere.
- Check that relative links resolve and that every listed path exists.
- Report the docs you changed and the fix for each. List any stale doc you could not verify as unverified.
- Do not commit. Leave the diff for the user to review.
