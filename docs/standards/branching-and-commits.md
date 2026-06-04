# Branching and Commit Standards

This document elaborates on our branch naming conventions and commit message standards. Consistent names and messages improve readability, traceability and automation.

## Branch Naming

Branches should be short‑lived and created per work item (user story, bug fix, technical task). The naming pattern is:

```
<type>/<WORK_ITEM>-<short-description>
```

Where:

* **type** – One of:
  * `feature` – New user‑facing functionality or enhancements.
  * `bugfix` – Fixes to existing functionality.
  * `hotfix` – Urgent fixes for production incidents.
  * `chore` – Non‑functional tasks such as dependency upgrades, refactoring or infrastructure.
* **WORK_ITEM** – The ticket or story identifier (e.g. `ABC-123`). Use uppercase letters for the project key and numeric identifier.
* **short‑description** – A concise, lower‑case description of the change using hyphens to separate words (3–5 words).

Examples:

```text
feature/ABC-101-add-customer-search
bugfix/ABC-202-fix-null-pointer
hotfix/INC-789-production-failure
chore/ABC-000-update-dependencies
```

Branches not following this pattern will fail the governance check and cannot be merged until renamed.

## Commit Messages

Use clear and meaningful commit messages. Each commit must:

* Start with the work item ID, followed by a colon and a brief description.
* Be written in the imperative mood, as if commanding the codebase (e.g. “Add validation for payment currency”).
* Be concise; aim for 50 characters or less for the summary line. Follow with an optional body if more detail is needed.

### Format

```
<WORK_ITEM>: <summary line>

<optional body>
```

### Examples

```text
ABC-123: Add payment validation

Validate currency code before creating a payment to prevent invalid payments. Add unit tests for valid and invalid cases.

BUG-456: Fix null pointer in order service

Ensure that the order repository returns an empty list instead of null. Update integration tests accordingly.
```

### Prohibited Messages

Avoid vague or uninformative commit messages, such as:

* `fix`
* `changes`
* `wip`
* `update`

Such messages obscure the intent of the change and hinder code review and troubleshooting.

## Squashing and Rebasing

* **Squash commits** – If a pull request contains multiple small commits that are part of a single logical change, consider squashing them into one commit before merging. This keeps the history clean.
* **Rebase on main** – Before opening a pull request, rebase your feature branch onto the latest `main` (or default branch) to incorporate the latest changes and reduce merge conflicts.
* **Avoid force pushes** – Do not force push to shared branches. Force pushing can rewrite history and disrupt collaborators’ work. Use `git pull --rebase` and push normally.