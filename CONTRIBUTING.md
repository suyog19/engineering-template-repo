# Contributing Guide

Welcome! This document describes how to contribute changes to this repository. It applies equally to human developers, technical leads, QA engineers, DevOps engineers and AI coding assistants. Our goal is to ensure that every change is traceable, testable, well‑documented and safe to deploy.

## Standard Workflow

Follow this sequence for every work item:

1. **Start with a ready story** – Ensure the work item meets the [Definition of Ready](docs/standards/story-quality.md). Stories should include clear business objectives, acceptance criteria, non‑functional requirements and dependencies.
2. **Create a compliant branch** – Branch names must follow our naming convention (see below). Do not commit directly on the main branch.
3. **Implement the change** – Write the minimal code needed to satisfy the acceptance criteria. Stick to our [Coding Standards](docs/standards/coding-standards.md) and consult relevant [ADR](docs/adr) documents and architecture guidelines.
4. **Add or update tests** – All behavioural changes require tests. Unit tests are mandatory; integration tests are required when external interfaces or persistence are involved.
5. **Update documentation** – Modify or create documentation when public behaviour, APIs, configuration or architecture changes. Documentation lives in the `docs/` directory.
6. **Submit a pull request** – Open a PR against the default branch. Use the [Pull Request template](.github/pull_request_template.md) to describe what changed, why and how it was tested.
7. **Ensure all checks pass** – CI must pass (build, tests, static analysis, security scans and governance checks). Only when everything is green can reviewers approve.

## Branch Naming

Branch names communicate intent. Use one of the following prefixes followed by an identifier (ticket, story or incident) and a short description:

```
feature/ABC-123-short-description
bugfix/ABC-456-short-description
hotfix/INC-789-short-description
chore/ABC-000-short-description
```

* Use uppercase letters for the work item identifier (e.g. `ABC-123`).
* Separate words in the description with hyphens.
* Keep the description succinct (3–5 words).

Branches not matching this pattern will fail the governance check.

## Commit Format

Each commit message must begin with the work item ID followed by a colon and a concise description of the change. For example:

```
ABC-123: Validate currency before creating payment
```

Avoid vague messages such as “fix”, “changes”, “wip” or “update code”. Commits should be small and focused; avoid bundling unrelated changes together.

## Pull Request Requirements

All pull requests must:

* Link to the relevant story or work item.
* Explain the **business objective** – what problem is being solved.
* Summarise the **technical approach** – what code changed and why.
* Provide **testing evidence** – unit/integration test results or manual testing notes.
* Assess **risks** – what could go wrong, including backwards compatibility or performance impacts.
* Include a **rollback plan** – how to revert the change safely if necessary.
* Complete the checklist in the PR template, including running all CI checks and updating documentation.

## Definition of Ready

A story is ready to be worked on only if it meets the [Definition of Ready](docs/standards/story-quality.md). A ready story must include:

* A clear business objective and user story format.
* Detailed acceptance criteria.
* Non‑functional requirements (performance, security, compliance, auditing).
* Identified dependencies and impacted systems.
* API contracts or UX references when relevant.
* An explicit out‑of‑scope section.

## Definition of Done

A change is considered done when all of the following are true:

* Acceptance criteria are fully satisfied.
* All tests pass and appropriate test coverage is added.
* Static analysis and security scans report no new issues.
* All documentation is updated where necessary.
* Code reviews are approved by the appropriate owners.
* CI pipeline is green and the change is merged into the default branch.

## Contact

If you have questions about these guidelines or need clarification, contact the maintainers listed in [CODEOWNERS](.github/CODEOWNERS). Thank you for helping us keep this repository healthy and maintainable!