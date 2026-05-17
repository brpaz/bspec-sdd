# BSpec-SDD

BSpec-SDD (Bruno Spec Driven Development) is an opinionated set of AI agent commands and skills that implement a lightweight spec-driven development workflow. It keeps product requirements, technical architecture, and executable stories in distinct truth layers and provides commands to move work through each stage.

> [!WARNING]
> This is alpha-quality software that is specifically tailored to my personal workflow needs. It is not a general-purpose framework or production-ready tool. Feel free to take inspiration from it, and use for own projects, if it seems useful, but I think it´s always better to build your own when it comes to AI agent workflows, at least as a starting point. Expect breaking changes, rough edges, and a lot of room for improvement.

## Features

The following commands are provided as entrypoints to the workflow. Each command is backed by one or more skills that implement the underlying logic and policy.

- `/bspec-spec` to shape product requirements in a logical PRD document
- `/bspec-technical-design` to create or refine a durable technical architecture document and ADRs when needed
- `/bspec-sync` to split the PRD into executable GitHub stories with architecture linkbacks
- `/bspec-implement` to plan, implement, validate, and report on one story at a time using the issue and PR as the main artifacts
- `/bspec-review` to review the implementation of one story against the issue, PRD, architecture, and ADRs with explicit findings and next steps.

The following skills are included to support the workflow commands:
- `bspec-workflow` for shared workflow logic and policy
- `bspec-prd-discovery` for product discovery and PRD shaping
- `bspec-technical-architecture` for technical architecture design and documentation
- `bspec-story-sync` for syncing the PRD to GitHub issues
- `bspec-story-implementation` for story implementation planning, execution, and reporting
- `bspec-story-review` for story implementation review and feedback

## Why Building my own and not Using Existing Frameworks like SpecKit or OpenSpec?

The AI agent ecosystem is rapidly evolving, and new frameworks and tools keep emerging every day. At this day, there isn´t a clear winner and the landscape is still very much in flux.

Most of the existing frameworks are designed to be general-purpose and flexible, which is great for many use cases but can also lead to complexity and overhead for specific workflows. They come with their own abstractions, configuration formats, and conventions that may not align perfectly with your specific needs or preferences and come with an extra learning curve. AI agents already feels like magic sometimes, if you keep adding more complexity on top of that, it can become overwhelming.

## Usage

### Installation

Clone or download this repo, then run the installer:

```bash
bash install.sh
```

Without arguments the installer prompts for a target. You can also pass one directly:

```bash
bash install.sh opencode   # ~/.config/opencode/commands and skills
bash install.sh claude     # ~/.claude/commands and skills
bash install.sh agents     # ~/.agents/commands and skills
bash install.sh all        # all three destinations
```

### Install the Adr Writer Skill

The `adr-writer`skill is managed in my own [agent-skills](https://github.com/brpaz/agent-skills) repo and is not included in the default installation. You can install it with the [skills](https://github.com/vercel-labs/skills).

```bash
npx skills install brpaz/agent-skills/adr-writer -g
```

## Workflow Overview

The workflow is intentionally split into a small number of truth layers:

- `docs/PRD.md` = PRD index and project-level business/product truth
- `docs/prd/*` = optional feature-level product truth inside the same logical `prd_document`
- `docs/ARCHITECTURE.md` = canonical technical architecture truth
- GitHub issues = executable story truth
- issue comments = canonical implementation plan for the active story
- PRs = delivered work, validation, CI or check status, and follow-ups
- `docs/adr/*` = durable technical decisions when needed

```mermaid
flowchart TD
    A[Rough idea] --> B[/bspec-spec\nshape product in logical prd_document/]
    B --> C[/bspec-sync\ncreate or update GitHub story issues/]
    B --> X[/bspec-technical-design\noptional for risky or cross-cutting work/]
    X --> C
    C --> E[/bspec-implement\nimplement one story and open/update PR/]
    E --> F[/bspec-review\nreview PR or diff and write feedback/]
    F -->|approved| G[Merge or close story]
    F -->|needs fixes| E
    E -->|architecture drift| X
```

### Design Goals

- Keep one logical product artifact and one technical artifact.
- Keep commands thin and push policy into skills.
- Keep implementation centered on GitHub issues, not local story files.
- Keep architecture durable and cross-cutting, not story-by-story.
- Keep the loop small enough for personal use.

### Current Workflow Contract

The shared workflow contract is loaded through `skills/bspec-workflow/SKILL.md`.

If a repo contains `docs/spec-workflow.yml`, the workflow reads it to override artifact locations and label names. A reference config is included in `templates/spec-workflow.yml`.

### Artifacts

| Logical name | Default location | Purpose |
| --- | --- | --- |
| `prd_document` | `docs/PRD.md` plus optional `docs/prd/*` | Working and canonical product requirements |
| `architecture_document` | `docs/ARCHITECTURE.md` | Stable technical architecture and constraints |
| `implementation_plan` | issue comment | Story-specific plan for the active slice |
| `adr_directory` | `docs/adr` | Durable technical decisions |

#### GitHub labels

- Managed label: `bspec`
- Story label: `story`
- Status labels:
  - `status/ready`
  - `status/in-progress`
  - `status/in-review`
  - `status/needs-fixes`
  - `status/blocked`
  - `status/needs-tech-design`

#### Structured comment markers

- `<!-- bspec:implementation -->`
- `<!-- bspec:review -->`
- `<!-- bspec:design-drift -->`

### Commands And Their Roles

| Stage | Command | Primary skill(s) | Main output |
| --- | --- | --- | --- |
| Product discovery | `/bspec-spec` | `bspec-workflow`, `bspec-prd-discovery` | updated PRD index or feature file |
| Technical architecture | `/bspec-technical-design` | `bspec-workflow`, `bspec-technical-architecture`, optionally `adr-writer` | updated `docs/ARCHITECTURE.md` and ADRs when needed |
| Story sync | `/bspec-sync` | `bspec-workflow`, `bspec-story-sync` | GitHub issues and PRD linkbacks |
| Implementation | `/bspec-implement` | `bspec-workflow`, `bspec-story-implementation` | code changes, PR updates, implementation summary |
| Review | `/bspec-review` | `bspec-workflow`, `bspec-story-review` | review findings, status update, review summary |

## Stage-By-Stage

### 1. `/bspec-spec`

Purpose:

- turn a rough idea into usable product requirements in the logical `prd_document`
- refine either project-level sections or one feature section or feature file
- ask one high-leverage question at a time

It should stop when the targeted project or feature scope is clear enough for downstream work.

In multi-file mode, project-wide content stays in `docs/PRD.md` and feature-level content can live in `docs/prd/*.md`.

### 2. `/bspec-technical-design`

Purpose:

- create or refine `docs/ARCHITECTURE.md`
- document system boundaries, contracts, storage, integrations, security, and runtime concerns
- capture durable decisions in ADRs when needed

Use this only when technical risk, ambiguity, or architecture drift justifies it. This stage should stay cross-cutting. It should not become a task breakdown document.

### 3. `/bspec-sync`

Purpose:

- split the PRD into small vertical GitHub stories
- preserve architecture references on each story when approved architecture guidance exists
- sync issue links back into the PRD

This is the handoff from planning artifacts into executable work.

### 4. `/bspec-implement`

Purpose:

- pick one GitHub story
- classify it as `direct-implement`, `needs-tech-design`, or `blocked`
- ensure the repo is clean before starting development
- fetch remote `main` and create a fresh story branch
- write a small implementation plan in the issue
- implement the smallest useful slice
- create or update a PR using the shared PR template
- use Conventional Commits for implementation commits
- include test evidence in the PR
- check PR checks or GitHub Actions results before calling the slice review-ready
- validate it and move the issue to the correct status

This is the main engine of the workflow.

The issue is the planning source of truth. The PR is the delivery record.

Typical issue comment plan shape:

```md
<!-- bspec:implementation -->

## Target Slice
- add bookmark creation form and persist bookmarks

## Touched Areas
- bookmark creation UI
- bookmark create endpoint or action
- bookmark persistence layer

## Validation Plan
- run bookmark creation automated tests
- verify required URL validation manually
- verify the saved bookmark appears in the list

## Out Of Scope
- search
- tag editing after save
- browser import
```

Typical CI check flow:

- use `gh pr checks <pr-number>` to inspect the current PR checks
- use `gh pr checks <pr-number> --watch` when checks are still running
- use `gh run list --branch <branch-name> --limit 5` to find the latest GitHub Actions run for the branch
- use `gh run view <run-id> --log-failed` to inspect failed job output quickly
- use `gh run view <run-id> --log` when full workflow logs are needed
- do not move the story to `status/in-review` until local validation is complete and CI state is known

### 5. `/bspec-review`

Purpose:

- review one implemented story against the issue, PRD, architecture, ADRs, issue-based implementation plan, PR summary, validation evidence, and known CI/check results
- produce explicit findings and next steps
- move the issue to `status/needs-fixes` or keep it at `status/in-review`

This closes the loop without creating extra local workflow files.

Review is read-only for repo files and code, but it may still update GitHub comments and labels.

## GitHub Issue Lifecycle

```mermaid
stateDiagram-v2
    [*] --> status_ready
    status_ready --> status_in_progress: implement-story
    status_in_progress --> status_in_review: validated slice
    status_in_review --> status_needs_fixes: review-story finds fixes
    status_needs_fixes --> status_in_progress: implement-story resumes
    status_in_progress --> status_blocked: blocked
    status_blocked --> status_in_progress: unblock and resume
    status_in_progress --> status_needs_tech_design: architecture gap or drift
    status_needs_tech_design --> status_ready: design-architecture updates architecture
    status_in_review --> done: merge or close
```

## Source Of Truth By Stage

```mermaid
flowchart LR
    P[docs/PRD.md\nPRD index] --> F[docs/prd/*.md\nfeature PRD files]
    P --> A[docs/ARCHITECTURE.md\ntechnical truth]
    P --> I[GitHub Issues\nexecution truth]
    F --> I
    A --> I
    I --> C[Issue comments\nimplementation plan and review loop]
    I --> R[PRs\ndelivered work and CI state]
    A --> D[docs/adr/*\ndurable decisions]
```

## What Is Strong In The Current Design

- The truth model is clear and mostly well separated.
- Commands are thin enough that the workflow is understandable from a small set of entrypoints.
- The issue-centered execution model is practical for a personal workflow.
- Architecture drift is treated explicitly instead of being silently ignored.
- Structured comment markers make the implement-review loop machine-friendly without adding local files.
- The workflow has one clear logical PRD instead of a draft-to-promotion split.
- CI, validation, branch hygiene, and PR discipline are explicit even for solo work.

## PRD Structure Modes

Use the simplest shape that still feels comfortable.

### Single-file mode

Keep everything in:

- `docs/PRD.md`

This is still the default mental model and is the right choice while the PRD is small.

### Multi-file mode

Keep one logical `prd_document`, but split feature detail physically:

- `docs/PRD.md` = index, overview, goals, users, constraints, priorities, and links
- `docs/prd/*.md` = feature-level product detail

Recommended rule:

- keep project-wide material in the index
- move only feature sections into `docs/prd/*.md`
- write issue linkbacks into the feature file that owns the story
- use the PRD index only for project-level stories or feature links

This keeps the workflow simple while avoiding one giant PRD file.

## Core Rules

- `docs/PRD.md` plus optional `docs/prd/*.md` remain the logical product source of truth.
- `docs/ARCHITECTURE.md` is optional for issue creation, but binding when it exists and is clearly `Approved`.
- the canonical `implementation_plan` lives in the GitHub issue comment only.
- the PR body explains what was delivered, how it was validated, the current CI or check state, and any follow-ups.
- `/bspec-review` is repo-read-only, but it may update GitHub review summaries and workflow labels.
- an approved review means the PR is ready to merge; the issue stays `status/in-review` until merge or close.

## Recommended Simple Workflow

If the goal is to keep this personal workflow lean, the simplest durable model is:

1. Use `/bspec-spec` to shape the product directly in the logical `prd_document`.
2. Use `/bspec-technical-design` only when technical risk, ambiguity, or drift justifies it.
3. Use `/bspec-sync` to create executable stories in GitHub.
4. Let `/bspec-implement` own planning in the issue, implementation in code, and delivery reporting in the PR.
5. Let `/bspec-review` stay focused on actionable review feedback, validation quality, and CI-aware merge readiness.

That keeps the workflow centered on a few durable artifacts and one active story at a time.

## Practical Notes

- Keep `docs/ARCHITECTURE.md` absent until the work truly needs it.
- Once architecture exists and is `Approved`, treat it as binding technical context.
- Keep planning in the issue comment and keep the PR body focused on shipped work.
- Keep CI, branch hygiene, PR creation, and validation mandatory even for personal projects.

## Practical Happy Path

```text
/bspec-spec -> /bspec-sync -> /bspec-implement -> /bspec-review
```

Use this when the feature is straightforward and does not need separate architecture work.

## Practical Exception Path

```text
/bspec-spec -> /bspec-technical-design -> /bspec-sync -> /bspec-implement -> /bspec-review
```

Use this when the work involves meaningful technical risk, shared abstractions, contracts, storage, auth, or integration decisions.

## Concrete Example: Bookmarking Tool

Here is a concrete example of how this workflow would look for a simple personal bookmarking tool.

### Rough idea

```text
I want a personal bookmarking tool where I can save links, add tags, and quickly search my saved bookmarks later.
```

### 1. `/bspec-spec`

This stage would turn the rough idea directly into the PRD index at `docs/PRD.md` with content like:

- user: a single personal user
- problem: links get lost across tabs, chats, and notes
- goals: save fast, organize with tags, search later
- constraints: personal use first, simple UI, no collaboration in v1
- candidate features: save bookmark, list bookmarks, tag bookmarks, search bookmarks

### 2. `/bspec-spec Save bookmark`

If the PRD is still small, one refined feature in `docs/PRD.md` might become:

```md
### Feature: Save bookmark

#### User Value
I can save a URL with a title and optional tags so that I can find it later.

#### Scope
- Save a valid URL
- Edit the title before saving
- Add zero or more tags

#### Acceptance Criteria
- I can paste a URL and save it.
- I can provide a custom title.
- I can add tags while saving.
- The saved bookmark appears in my bookmark list.

#### Non-Goals
- Browser extension support
- Collaboration or sharing
- Automatic content summarization
```

### 3. `/bspec-technical-design`

For this bookmarking tool, architecture may be skipped at first or kept simple if the work stays straightforward:

- a small web app
- SQLite for bookmark storage
- one bookmarks table with URL, title, tags, created date
- simple search over title, URL, and tags
- no background workers or external integrations in v1

### 4. `/bspec-sync`

The PRD could be decomposed into issues like:

- `[US-001] User can save a bookmark`
- `[US-002] User can browse saved bookmarks`
- `[US-003] User can search bookmarks`
- `[US-004] User can tag bookmarks`

Each issue would carry:

- the `bspec` label
- the `story` label
- one workflow status label such as `status/ready`
- a `PRD Trace`
- an `Architecture Trace`

### 5. `/bspec-implement 123`

For `[US-001] User can save a bookmark`, the implementation plan in the issue comment might say:

```md
## Target Slice
Add a bookmark creation form and persist bookmarks.

## Touched Areas
- bookmark creation UI
- bookmark create endpoint or action
- bookmark persistence layer

## Validation Plan
- test valid bookmark creation
- test required URL validation
- manually verify the bookmark appears in the list

## Out Of Scope
- search
- tag editing after save
- import from browser
```

### 6. `/bspec-review 123`

Review would check:

- does bookmark creation satisfy the acceptance criteria?
- does it stay within the story scope?
- does it match the architecture?
- were tests and manual checks run?

If review finds missing validation, failing CI, or scope drift, the issue moves to `status/needs-fixes`. If it looks good and CI state is acceptable, the PR is ready to merge and the issue stays in `status/in-review` until merged.
