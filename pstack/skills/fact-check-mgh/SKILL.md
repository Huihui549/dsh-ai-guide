---
name: fact-check-mgh
description: "Check factual claims against the real artifact before stating them. Use before answering what a file contains, how many items exist, how something behaves, or any other checkable claim. Read the actual source or run the real command, give the evidence, and mark anything you could not verify as unverified instead of guessing."
---

# Fact check

State only what you verified. A claim is verified when you read the current file, counted the items, or ran the code yourself in this task.

## Scope

Apply to every checkable factual claim in the reply: file contents, counts, paths, versions, configuration, behavior, and quoted statements. Opinions, preferences, and style are not facts.

## Before claiming

1. Find the claim's source. Read the full relevant file or section, not a summary, a truncated description, or a memory of it. For a count, count the items with a command or script. For behavior, read the code path or run the code or test.
2. Record the evidence: `path:line` for a file, or the command and the output it printed. For a number, keep the method that produced it.
3. If the source is missing, unreadable, or does not answer the question, do not assert it. Say it is unverified, or leave it out. For a claim about the outside world, use an authoritative source you can name; otherwise label it.
4. Treat an earlier reply, a conversation summary, and your own memory as leads, not evidence. Re-open the source before repeating a claim from them.

## Before you send

Re-read each sentence and table row that states a fact. For each one:

- point to the file or command output you checked this task
- confirm the wording says what the source says, not a looser or stronger version
- confirm every list item and every count was checked one by one, not extrapolated

If any item has no evidence, verify it now or remove it. Do not ship a fact you cannot point to.

## Evidence in the reply

Keep the evidence short: `path:line` next to the claim, or a command and its output when that is the proof. Label an inference as an inference. Do not narrate the checking process. A verified fact needs no apology; an unverified one is labeled, not asserted.
