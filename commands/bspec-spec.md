---
description: Discover and refine project or feature requirements in the logical product requirements document
argument-hint: "[project-idea-or-feature-name]"
model: github-copilot/gpt-5.4
---

Use the `skill` tool to load `bspec-workflow` before doing anything else.
Use the `skill` tool to load `bspec-prd-discovery` before doing anything else after that.

Use `$ARGUMENTS` to discover or refine either:
- the project-level shape of `prd_document`, or
- one specific feature section or feature file inside `prd_document`

Command rules:
- Treat `prd_document` as the single logical product artifact for both discovery and stable product truth.
- `prd_document` may resolve to one file or to a PRD index plus feature section files.
- Use the loaded skills for artifact resolution, discovery method, question strategy, and readiness judgment.
- Extend or refine useful existing content instead of replacing it wholesale.
- If `$ARGUMENTS` names a feature or clearly targets a feature-sized scope, refine that feature section or feature file.
- Otherwise, work at the project level.

Workflow:
1. Read the relevant parts of `prd_document` if they exist.
2. Decide whether the request is project-level discovery or feature-level refinement.
3. Use the loaded skills to shape or refine the relevant sections or files in `prd_document`.
4. Update the relevant PRD file inside `prd_document` after each meaningful clarification.
5. Ask one follow-up question at a time through the discovery loop.
6. Stop once the relevant project or feature scope is good enough for downstream work under the loaded skills.

When you finish, report:
- whether the updated scope is ready for `/bspec-sync`
- whether the work was project-level or feature-level
- remaining open questions, if any
- the PRD path or paths updated
