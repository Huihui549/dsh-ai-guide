### Worktree cleanup

**You own the reclaim. Audit first, then remove only verified-idle worktrees.**

1. Snapshot and audit. Run `git worktree list --porcelain` and record disk free space. For each worktree, classify by branch, age, merge state (`git branch --merged` or equivalent), uncommitted tracked edits, untracked files, and whether a branch has an upstream. Use only paths from `git worktree list`.
2. The bucket is advice, not permission. The user's pinned and active branches are the real artifact. Get that set from the user and cross-check every candidate. A clean, merged, inactive worktree can proceed; an active or dirty one pauses.
3. Verify usage before deleting. Check the branch, commit, and working tree. If the user says a branch or chat is live, treat it as in use even when the directory name looks stale. If a worktree is tied to another workspace or a running board session, hold it.
4. Pause on irreversible loss. Show any uncommitted diff and get a decision first, since removing a clean worktree is recoverable from its branch but uncommitted work is gone. Untracked throwaway files are safe to drop only after naming them.
5. Prune the confirmed set. Per path, use `git worktree remove <path>` (add `--force` only with explicit approval), then `git worktree prune`. Branch refs survive, so no commits are lost. Confirm with `git worktree list` and the free-space check.
6. This is a delete of user state with no code review. If anything is unclear, stop and report instead of guessing.

**Reply:** free space before and after, the worktrees pruned, and a one-line reason for each held back (in use, dirty, or unmerged).
