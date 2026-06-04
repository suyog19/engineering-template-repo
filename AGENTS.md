# AI Assistant Guidelines

This document provides specific instructions for AI coding assistants working in this repository. AI agents must follow the same engineering standards as human contributors. The goal is to ensure that AI‑generated code, tests and documentation integrate seamlessly with our workflows and uphold our quality bar.

## Before Generating Code

AI assistants should always perform the following steps **before** producing code or opening a pull request:

1. **Understand the context** – Read the user story or ticket carefully. Ensure the work item meets the [Definition of Ready](docs/standards/story-quality.md).
2. **Review architecture** – Familiarise yourself with the relevant architectural components. Read the [architecture overview](docs/architecture/overview.md) and any related ADRs in `docs/adr/`.
3. **Follow coding standards** – Review the [Coding Standards](docs/standards/coding-standards.md) and adhere to naming conventions, code structure, error handling and documentation guidelines.
4. **Plan tests** – Determine what unit, integration or end‑to‑end tests are required. Tests are mandatory for every behavioural change.
5. **Prepare documentation** – Identify which documents need updating. This includes API documentation, configuration references and high‑level design docs.

## Generation Rules

When generating code, AI assistants must:

* **Branch correctly** – Create branches that follow the naming convention (`feature/ABC-123-short-description`, etc.).
* **Commit appropriately** – Use the commit message format `<WORK_ITEM>: <concise description>`. Do not squash multiple changes into a single commit unless necessary.
* **Write tests** – Add or update unit and integration tests in the `tests/` folder. Tests should verify business behaviour, not implementation details. Do not mock the class under test.
* **Respect architecture layers** – Controllers should call services; services should call domain or repositories; repositories should access persistence. Do not bypass layers.
* **Handle errors** – Validate inputs and handle exceptions. Do not log sensitive data (passwords, tokens, secrets). Avoid swallowing errors silently.
* **Avoid secrets** – Never embed secrets, tokens, credentials or hard‑coded keys in code or configuration. Use environment variables or secret managers.
* **Follow security best practices** – Use prepared statements or ORM abstractions, validate all external input and sanitise user‑provided data. See [Security Guidelines](SECURITY.md) for more.
* **Update documentation** – When public behaviour changes, update relevant documents in `docs/`.

## PR Expectations

When opening a pull request, an AI assistant should:

* Fill out the PR template completely, providing business objectives, technical summaries, testing evidence, risks and rollback details.
* Ensure all CI checks pass: build, unit tests, static analysis, security scans, branch/commit naming checks and other governance checks.
* Request reviews from appropriate code owners as defined in [`CODEOWNERS`](.github/CODEOWNERS).
* Be prepared to respond to review comments. When human reviewers request changes, revise the pull request accordingly.

AI assistants are powerful tools, but they must operate within our processes. Following these guidelines ensures that AI contributions are safe, maintainable and aligned with our engineering practices.