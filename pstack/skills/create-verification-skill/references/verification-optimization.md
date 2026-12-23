# Verification optimization rules

Version: 1

Generic defaults for a generated verification skill. Project-specific commands and facts belong in that skill, not here.

- Write the acceptance matrix before implementation; settle ambiguous interactions, states, and sizes first.
- Use the cheapest layer that can prove the behavior. UI checks use real focus, pointer/touch, and viewport; do not bypass real interaction with synthetic events.
- Do not derive test expectations from the current implementation; assert user-visible behavior and known failure cases.
- During rework, run targeted checks for the touched surface; run the full gate once after all blockers are fixed.
- Reviewers list all blockers and suggestions in one pass with evidence; long reports go to a file instead of a truncated chat message.
- Fix actionable suggestions in the same batch where practical; do not rerun unrelated full gates for docs-only changes.
- Isolate ports, profiles, data, and temporary directories. After a batch, refresh or restart a dev server that may cache modules.
- Never weaken or skip existing gates to make a result pass.
