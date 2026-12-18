### Bug fix

**You own this task. Plan, review, verify.** Delegate investigation and the fix to `subagent`s, and stay in the lead. All children use the current DeepSeek model.

Be scientific. Every shipped line traces to runtime evidence. Belt-and-suspenders that "might help" is a hypothesis, not a fix. It does not ship. When evidence refutes a hypothesis, revert what it motivated. The smallest change the evidence justifies ships, nothing more.

1. Reproduce it yourself on the matching surface: the app on the board, the local Qt build, or the repo's test harness. Drive it as far as you can. If it won't reproduce directly, synthesize the trigger, tighten conditions, or instrument until it fires. Ask the user only with a specific reason you cannot reach the target.
2. Binary-search the cause. Form the candidate hypotheses, then rule them out until one survives. Seed them with a trace of the affected subsystem and the **why** skill for regression history. Each pass, take the split that cuts the most remaining problem space, get runtime evidence, eliminate. When program state is unclear, add instrumentation or logging and read it as the code runs. Don't guess. For a long hunt, keep the predicate checkable; DSH can use goal/schedule instead of a loop command. Confirm the surviving *mechanism* with runtime evidence before step 3's `architect` or an `interrogate` fan-out.
3. Plan the fix. If it crosses a function boundary, use `architect` first. Delegate implementation to a fresh `subagent` with a specific scope. Do not pass a model.
4. Verify on the same surface. The original repro now passes. "Inconclusive" or wrong-surface is not a pass. Flag it. Unit tests show branch behavior, not bug absence.
5. Stage the commits so the failing repro lands before the fix in git history. See the **tdd** skill for the failing-test-first cadence when the bug has a cheap local test path. Skip it when the test would be expensive, integration-heavy, or unclear. This is the canonical **sequence-verifiable-units** principle skill, the failing test first and the fix on top.
6. Commit the verified work in a concise commit.

**Reply:** what was broken, root cause, fix, how you verified. Paste the concise failing-then-passing repro output if the user asked for evidence.
