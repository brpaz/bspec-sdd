---
description: Reconcile the business PRD and technical architecture into GitHub issues that become the source of truth for stories
model: github-copilot/claude-haiku-4.5
---

Use the `skill` tool to load `bspec-workflow` before doing anything else.
Use the `skill` tool to load `bspec-story-sync` before doing anything else.

Read `prd_document` and, when present, `architecture_document`, then reconcile them into GitHub issues using `gh`.

Command rules:
- `prd_document` is the source of truth for business and product intent.
- `prd_document` may resolve to one file or to a PRD index plus feature section files.
- `architecture_document`, when present and approved, is the source of truth for technical architecture and implementation constraints.
- GitHub issues are the source of truth for executable stories.
- Do not create `docs/user-stories/` files.
- Do not let `architecture_document` redefine product scope; use it to preserve architecture constraints and references.
- Use the loaded skills for artifact resolution, story decomposition, reconcile policy, issue format, labels, and PRD linkback conventions.
- Use `gh` for all GitHub operations.

Workflow:
1. Read the full logical `prd_document`, including the PRD index and relevant section files when multi-file mode is configured.
2. Read `architecture_document` if it exists.
3. If `architecture_document` is present and clearly `Approved`, use it as binding technical context. Otherwise continue from `prd_document` alone and treat architecture as missing or pending.
4. Use the loaded skills to derive reconciliable stories from `prd_document`, using approved architecture context when available.
5. Create or update GitHub issues with `gh` according to the loaded skills. New issues should use `bspec`, `story`, and one status label such as `status/ready`.
6. Write the resulting GitHub issue links back into the owning PRD file or files inside `prd_document`.
7. Preserve relevant architecture references on issues when approved architecture guidance exists, and report drift or skipped stories according to the loaded skills.

At the end, report:
- issues created
- issues updated
- architecture status used for sync: approved, pending, or missing
- PRD file or files updated with issue links
- issues skipped because they were already in progress, in review, or closed
- drift or follow-up actions needed
