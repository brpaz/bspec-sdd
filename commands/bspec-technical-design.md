---
description: Create or refine docs/ARCHITECTURE.md as the canonical technical architecture
argument-hint: "[system-or-scope]"
agent: build
model: github-copilot/gpt-5.4
---

Use the `skill` tool to load `bspec-workflow` before doing anything else.
Use the `skill` tool to load `bspec-technical-architecture` before doing anything else after that.

Create or refine `architecture_document` for `$ARGUMENTS`.

Command rules:
- Treat `architecture_document` as the canonical technical architecture artifact.
- Use the loaded skills for artifact resolution, architecture method, feedback-loop behavior, and readiness judgment.
- Focus on tech stack, API design and contracts, module structure, data and integration boundaries, and runtime constraints.
- Keep feature-specific execution details out of `architecture_document`; those belong in `implementation_plan`.
- If the loaded skill indicates a durable technical decision, load `adr-writer` and capture it in `adr_directory`.

Workflow:
1. Read the relevant parts of `prd_document`.
2. Read `architecture_document` if it exists.
3. Read relevant ADRs if they exist.
4. Read the current implementation only when it is helpful for keeping `architecture_document` honest.
5. Use the loaded skills to question, refine, and update `architecture_document` as a living technical architecture artifact.
6. Create or update ADRs when the loaded skill identifies durable technical decisions.
7. If related issues exist, apply or preserve `status/needs-tech-design` while architecture work is pending, and move issues back to `status/ready` when the architecture is `Approved` or has been updated to reflect accepted implementation changes.
8. Stop when `architecture_document` is `Approved` for downstream issue generation or implementation use, or has been updated to reflect implementation changes.

When you finish, report:
- the architecture status
- files updated
- linked ADRs or issues
- remaining open technical questions, if any
