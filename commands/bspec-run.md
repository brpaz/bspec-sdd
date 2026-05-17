---
description: Run the BSpec story queue unattended within explicit safety budgets
argument-hint: "[issue-number-or-url-or-query]"
agent: bspec-runner
model: github-copilot/gpt-5.4
subtask: true
---

Run the BSpec story queue using these arguments: $ARGUMENTS

If the input is a single obvious issue number or issue URL, treat it as `--issue`.

Follow the `bspec-runner` agent instructions exactly.
