---
name: recall
description: "Reconstruct recent working context from the current conversation, local git state, and any shared record the user provides, then hand back a tight current-state brief. Use for 'recall my work on X', 'catch me up', 'what have I been working on', 'where did I leave off', before starting or resuming work."
disable-model-invocation: true
---

# Recall

DSH runtime: read [DSH runtime rules](../poteto-mode/references/dsh-runtime.md) first. Use the current conversation, DSH session history/export, and local git. Do not look for Cursor transcript paths.

**Before you start or resume work, you rebuild the user's recent working context and hand back a tight capsule of where things stand now and what to do next.**

Keep it tight and on-topic. Read only what the in-scope threads need, then stop.

Your context lives in two records. The current DSH conversation and any DSH session history hold what you did and decided. Local git holds the branch, commits, diffs, and worktrees. A shared record may hold issue reports, fixes, and conversations outside this chat; use it when the user points you at it. Do not invent a record that is not available.

1. Classify, then route. One specific prior chat/thread to resume is the `session-pickup` playbook, not this. Turning habits into a durable skill is `automate-me`. A human-readable summary of your work is a different task. Recall loads working context across recent chats before you act. If the user already gave you a full state capsule (paths, branch, the change), use it and skip the mining.
2. Lock the scope before searching. Pin the window ("recent" is a real range, default the last 7 days), the topic if named, and the workspace (default the active one). State the scope back. Never quietly turn "all" into "recent N".
3. Mine the available chat history. Use the current conversation and any DSH session export the user gives you. For one or two chats, skip the fan-out and search directly. If there is a large plain-text export, start parallel `subagent`s on slices. Tell every child to order candidates by real modification time, grep the topic first, read only the matching chats and relevant regions, and skip the current chat plus obvious noise. Each returns the same schema, one block per chat: topic, the user's goal, decisions, open threads, struggles and corrections, and artifacts (branches, commits, files), each citing the session or export identifier. Keep raw transcripts in the children; the main thread gets only findings.
4. Sweep the shared record when the topic names a feature, file, subsystem, area, or bug. Use git history, local notes, or whatever source the user provides. If a connector is unavailable, skip it and say so. Null results are findings.
5. Verify against live state. Take the branches, commits, and files the mining surfaced and check them with `git log`, `git status`, `git diff`, and the working tree. When the answer hinges on what an agent actually did, read the provided transcript/export, not just a summary.
6. Write the brief to the contract below. Group by thread. Stay on the named topic.

## Output contract

Lead with the capsule, then the thread status, then the problems, then the next move. Deeper detail goes below or gets cut.

- **Capsule.** At most 5 bullets. What this work is and where it stands overall.
- **Threads.** One line each, prefixed with exactly one status tag: `[committed <sha>]`, `[open branch <branch>]`, `[in flight <branch>]`, `[verified, uncommitted]`, `[reverted <sha>]`, or `[planned, not started]`. A thread with no tag is not done yet, so tag it.
- **Problems.** At most 5, the recurring ones. Include the symptoms users keep reporting and any fix that shipped and was reverted, so the next attempt starts where the last one failed.
- **Next move.** The single most useful next action, concrete.

An adjacent feature or ticket stays out unless it blocks this one. When the capsule and thread lines outgrow a screen, cut detail before you cut threads. Write the brief through the **unslop** skill, cite chat findings by session/export identifier and shared-record findings by commit or file path, and sanitize private context before any public output.

**Reply:** the brief, to the contract above.
