---
description: Review one implemented GitHub story or PR without changing repo files and produce actionable feedback
argument-hint: "[issue-number-pr-url-or-branch]"
model: github-copilot/gpt-5.4
---

Use the `skill` tool to load `bspec-workflow` before doing anything else.
Use the `skill` tool to load `bspec-story-review` before doing anything else after that.

Review exactly one GitHub story implementation in repo-read-only mode using `$ARGUMENTS` when provided. If no argument is provided and there is not exactly one unambiguous current story, ask for a target instead of guessing.

Command rules:
- This command is read-only for repo files and code; do not modify code or docs as part of review.
- This command may still update GitHub comments and workflow labels.
- Use the loaded skills for artifact resolution, review criteria, severity, and feedback-loop guidance.
- Review one story at a time.
- Review against the GitHub issue, the relevant PRD file or section in `prd_document`, `architecture_document`, ADRs, the current issue-based `implementation_plan`, the PR summary, the PR or diff, validation evidence, and CI or check results.
- Write a structured review summary back to GitHub when appropriate using the shared review marker.

Workflow:
1. Resolve a single target issue, PR, or branch.
2. Read the GitHub issue, the relevant PRD file or section in `prd_document`, `architecture_document`, linked ADRs, the current issue-based `implementation_plan`, the related PR summary or current diff, and the latest structured implementation summary.
3. Read or infer the validation evidence and CI or check results for the story.
4. Use the loaded skill to assess correctness, scope alignment, architecture alignment, validation quality, CI or check status, regressions, and maintainability.
5. Return a review outcome of `approved`, `approved-with-follow-ups`, or `needs-fixes`.
6. Produce concrete findings with severity and explicit fix guidance.
7. If fixes are needed, move the issue to `status/needs-fixes` and point the work back to `/bspec:implement` with a clear feedback loop.
8. If the story is acceptable, keep or move the issue to `status/in-review`, update GitHub with the review summary, and treat the story as ready to merge, then stop.

When you finish, report:
- the review outcome
- the main findings
- required fixes or follow-ups
- whether the story is ready to merge or needs more implementation work
