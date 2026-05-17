---
description: Implement exactly one GitHub story issue and create or update a PR
argument-hint: "[issue-number-or-url]"
model: github-copilot/gpt-5.4
---

Use the `skill` tool to load `bspec-workflow` before doing anything else.
Use the `skill` tool to load `bspec-story-implementation` before doing anything else after that.
Use the `skill` tool to load `conventional-commits` before doing anything else after that.

Implement exactly one GitHub story issue, using `$ARGUMENTS` when provided. If no argument is provided, find the next best open issue labeled `bspec`, `story`, and `status/ready`.

Command rules:
- GitHub issues are the source of truth for story status.
- Use the loaded skills for classification policy, implementation guardrails, implementation planning, review-feedback handling, and stop conditions.
- Work one issue at a time.
- Treat `architecture_document` and linked ADRs as the primary technical source when they cover the needed decisions.
- Validation is mandatory before claiming the story slice is done.
- If structured review feedback already exists, treat resolving that feedback as part of the same story loop.
- Create or update a PR whenever implementation proceeds.
- Use `.github/PULL_REQUEST_TEMPLATE.md` when creating or updating the PR description.
- Keep the canonical `implementation_plan` in the GitHub issue comment only.
- Use the PR body to describe what was done, validation, CI or check status, and follow-ups.
- Use Conventional Commits for any commits created during implementation.
- Before coding, ensure the repo is clean, fetch `main`, and create a fresh story branch.
- Check the current PR or branch CI status with `gh` before moving the story to review.

Workflow:
1. Read the GitHub issue, the linked PRD file or section from `prd_document`, `architecture_document`, relevant ADRs, and the latest structured review feedback if it exists.
2. Classify the work as `direct-implement`, `needs-tech-design`, or `blocked` using the loaded skill.
3. If the classification is `needs-tech-design`, move or keep the issue at `status/needs-tech-design`, point the work back to `/bspec-technical-design`, and stop.
4. If the classification is `direct-implement`, check that the repo is clean before starting development. If it is not clean, stop and ask the user how to proceed.
5. Fetch `main` from the remote and create a fresh branch from it for the story before changing code.
6. Restate the story slice, relevant architecture constraints, and any outstanding review feedback before coding.
7. Create or update a lightweight `implementation_plan` for the story in the GitHub issue comment.
8. Move the issue to `status/in-progress` before changing code.
9. Implement the smallest useful vertical slice and create or update the related PR.
10. Use `.github/PULL_REQUEST_TEMPLATE.md` for the PR description so the PR explains what was delivered, links the story issue, records validation, captures CI or check state, and lists follow-ups or out-of-scope items.
11. If you create commits, use Conventional Commits and prefer a scope that matches the affected area.
12. Run the relevant tests and validation for the slice.
13. Check the current PR checks or GitHub Actions runs with `gh`. If checks are failing, inspect the failure output and either fix it or stop with a clear explanation. If checks are still running, wait or stop and report that review is pending CI.
14. If implementation reveals materially stale architecture, update or hand off updates to `architecture_document`, post a structured design-drift note, move the issue to `status/needs-tech-design`, and stop.
15. Post a structured implementation summary to GitHub. Move the issue to `status/in-review` when the slice is review-ready, or to `status/blocked` if execution is blocked, then stop.

When you finish, report:
- the classification used
- what was implemented or proposed
- validation performed
- CI or check status observed
- whether the definition of done was met
- issue or PR follow-up, if any
