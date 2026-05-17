# AGENTS.md

## Purpose
This repository is a spec-driven workflow toolkit, not a conventional application.
It contains:
- Markdown command definitions in `commands/`
- Markdown skills in `skills/*/SKILL.md`
- YAML templates in `templates/`
- Small shell scripts such as `install.sh`

Agents working here should optimize for clarity, consistency, and preserving the workflow contract.

## Repo shape
- Primary docs: `README.md`
- Installer: `install.sh`
- Command entrypoints: `commands/*.md`
- Shared workflow policy: `skills/bspec-workflow/SKILL.md`
- Task skills: `skills/*/SKILL.md`
- Template config: `templates/spec-workflow.yml`
- Helper shell: `skills/bspec-story-sync/ensure-bspec-labels.sh`

## Project reality
- No application build exists.
- No repo-wide lint pipeline exists.
- No automated test suite exists.
- No package manager manifest exists.
- No CI workflow is checked into this repo.
- Do not invent missing infrastructure.

## Canonical commands

### Install
From repo root:

```bash
bash install.sh
```

Explicit targets:

```bash
bash install.sh opencode
bash install.sh claude
bash install.sh agents
bash install.sh all
```

### Build
No build command exists.

### Lint
No repo-wide lint command exists.

### Test
No automated test command exists.

### Run a single test
Not applicable. There is no test runner or test suite in this repository.

## Practical validation
Use lightweight checks that match the file type.

### Shell validation
If you edit shell files, run syntax checks:

```bash
bash -n install.sh
sh -n skills/bspec-story-sync/ensure-bspec-labels.sh
```

### Markdown and YAML validation
No formal checker is configured. Validate by:
- preserving frontmatter structure
- preserving heading hierarchy
- keeping code fences balanced
- keeping YAML indentation consistent
- checking paths, examples, labels, and markers against real repo contents

### Install smoke test
If you intentionally change `install.sh`, a reasonable manual check is:

```bash
bash install.sh opencode
```

Only run this if you want local install side effects in your config directories.

## Cursor and Copilot rules
- No `.cursor/rules/` directory exists.
- No `.cursorrules` file exists.
- No `.github/copilot-instructions.md` file exists.
- Do not claim hidden editor-specific rules exist in this repo.

## Workflow contract
Preserve the distinction between:
- `prd_document` for business and product truth
- `architecture_document` for technical truth
- GitHub issues for executable story truth
- issue comments for the canonical `implementation_plan`
- PRs for delivery and validation record

Do not blur these roles unless the workflow design is intentionally being changed.

## Core authoring principles
1. Prefer editing existing guidance over adding duplicate guidance.
2. Keep commands thin; shared policy belongs in skills.
3. Centralize repo-wide workflow rules in `skills/bspec-workflow/SKILL.md` when possible.
4. Do not add references to npm, pytest, make, CI jobs, or other tooling unless the task explicitly introduces them.

## Style guidelines

### Markdown
- Use short, direct sentences.
- Prefer imperative instructions.
- Use sentence case headings.
- Use fenced code blocks with language tags when obvious.
- Use backticks for paths, commands, labels, markers, and logical artifact names.
- Prefer bullets over dense paragraphs.
- Preserve existing section order when updating a file.
- Avoid marketing language.

### Frontmatter
- Command and skill files use YAML frontmatter.
- Preserve existing keys and formatting style.
- Common keys include `description`, `argument-hint`, `model`, and sometimes `agent`.
- Do not remove frontmatter unless the file format is being deliberately redesigned.

### YAML
- Use 2-space indentation.
- Keep key names lowercase with underscores where already established.
- Do not add trailing commas.
- Match the structure used in `templates/spec-workflow.yml`.
- Preserve stable field names such as `artifacts`, `issues`, `stories`, `prd`, `implementation`, and `comments`.

### Shell
- Follow the existing defensive style.
- Use `set -euo pipefail` in Bash scripts.
- Use `set -eu` in POSIX `sh` scripts when appropriate.
- Quote variable expansions.
- Prefer small functions over long inline logic.
- Use `printf` instead of `echo` for user-facing output.
- Keep conditionals simple and explicit.

### Imports and dependencies
- There are effectively no language-level imports in this repo.
- Avoid adding unnecessary dependencies.
- Prefer standard shell utilities unless a file already depends on a tool such as `gh`.

### Types and schemas
- There are no typed application modules here.
- Treat Markdown structure and YAML templates as the effective schema.
- Keep logical artifact names, labels, markers, and story ID formats exact.

### Naming conventions
- Use kebab-case for file and directory names.
- Use `SKILL.md` as the skill document name.
- Use lowercase slash-separated GitHub labels like `status/in-review`.
- Use stable story IDs like `US-001`.
- Keep logical artifact names in snake_case, such as `prd_document`.

### Error handling
- Fail fast in shell scripts.
- Prefer explicit invalid-input branches with a clear message and non-zero exit.
- In docs, describe stop conditions clearly instead of implying silent recovery.

## Command-writing conventions
When editing files in `commands/`:
- load `bspec-workflow` first when the command is part of the workflow
- load task-specific skills immediately after
- keep workflow steps ordered and explicit
- end with a concrete reporting section
- avoid embedding large policy blocks that belong in skills

## Skill-writing conventions
When editing files in `skills/`:
- keep durable policy in the skill, not the command
- define inputs, outputs, rules, and stop conditions clearly
- prefer exact labels, markers, and artifact names over paraphrases
- keep repo-specific conventions centralized in `skills/bspec-workflow/SKILL.md` when possible

## Final checks
Before finishing, verify:
- paths you mention actually exist in this repo
- labels and markers match documented spellings exactly
- docs do not contradict `README.md` or `skills/bspec-workflow/SKILL.md`
- examples still reflect the current workflow
- shell changes pass syntax checks

## High-signal repo facts
- This repo is alpha-quality and tailored to a personal workflow.
- `docs/spec-workflow.yml` is a downstream per-repo override; the template here is `templates/spec-workflow.yml`.
- `commands/implement-story.md` requires Conventional Commits for implementation commits.
- `commands/prd-to-issues.md` explicitly says not to create `docs/user-stories/` files.
- `commands/review-story.md` is repo-read-only for code changes.

When uncertain, preserve existing structure and make the smallest coherent change.
