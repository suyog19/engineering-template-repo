# Engineering Constitution

This constitution defines the core engineering principles for all projects within our organisation. It establishes baseline rules and expectations around planning, coding, testing, architecture, security and release processes. All repositories, whether created by humans or AI, should adhere to this document unless an explicit exception is documented.

## Story Standards

* All work items must be captured as user stories, technical tasks or bug reports. Use the issue templates in `.github/ISSUE_TEMPLATE` to create consistent and complete tickets.
* Stories must satisfy the [Definition of Ready](docs/standards/story-quality.md) before development begins. Incomplete stories block work and should be refined with stakeholders.
* Acceptance criteria must be clear, measurable and testable. Non‑functional requirements (performance, security, reliability, observability) must be captured alongside functional requirements.

## Branching and Commit Rules

* Use a short‑lived branch model. Branches are created per work item and deleted after merge.
* Branch names must follow `feature/<WORK_ITEM>-<description>`, `bugfix/<WORK_ITEM>-<description>`, `hotfix/<INCIDENT>-<description>` or `chore/<WORK_ITEM>-<description>`.
* Commit messages must begin with the work item ID followed by a concise description, e.g. `ABC-123: Add payment validation`.
* Avoid force pushes on shared branches. Rebase local branches before merging to keep history clean.

## Pull Requests

* All code changes must be made through pull requests. Direct commits to the default branch are prohibited.
* Pull requests must use the provided template and include context, technical summary, testing evidence, risk assessment and rollback plan.
* PRs require review by at least one code owner and must pass all automated checks before merging.
* Code reviews should focus on correctness, readability, test coverage, architectural compliance and security. Reviewers may request changes; authors must address them.

## Coding Standards

* Follow language‑specific style guides and use automated formatters and linters. See [Coding Standards](docs/standards/coding-standards.md) for details.
* Write simple, modular and self‑documenting code. Avoid premature optimisation; prioritise clarity over cleverness.
* Include inline comments when code is not self‑explanatory. Use docstrings or API documentation for public functions and classes.
* Do not duplicate code; extract common functionality into reusable modules.
* Write tests alongside code. New code must include unit tests; integration tests are required for interactions with external systems or databases.

## Testing Standards

* Aim for at least 80% coverage for new code and 90% for critical services. Coverage is a guide, not a goal; prioritise testing business behaviour over hitting numbers.
* Do not mock the class under test. Use real collaborators where possible and mock external interfaces or infrastructure.
* Tests should be deterministic, repeatable and fast. Avoid sleeping in tests and do not depend on external networks unless explicitly required.
* Continuous integration will run tests on every pull request. Failing tests block merges.

## Architecture and Design

* Use a layered architecture: controllers/handlers should call services; services contain business logic; repositories handle persistence; domain models represent core concepts.
* Document important decisions with ADRs stored in `docs/adr/`. Each ADR explains the problem context, the chosen solution, alternatives considered and consequences.
* Reuse existing patterns and libraries before inventing new ones. When introducing a new technology or major pattern, write an ADR and involve the architecture group.
* Avoid monolithic modules; prefer loosely coupled, cohesive components with clear boundaries.

## Security Practices

* Treat security as a first‑class concern. Read [SECURITY.md](SECURITY.md) for detailed guidelines.
* Do not log secrets, credentials, tokens or personally identifiable information. Use structured logging with appropriate redaction.
* Validate and sanitise all external inputs. Use prepared statements or ORM abstractions to prevent injection attacks.
* Keep dependencies up‑to‑date and monitor for vulnerabilities. Use tools like Dependabot and security scanning in CI.

## Release and Tagging Process

* Use semantic versioning (`MAJOR.MINOR.PATCH`) for releases. Increment the `MAJOR` version for breaking changes, `MINOR` for new features, and `PATCH` for bug fixes.
* Tag releases in Git using the version number prefaced with `v`, e.g. `v1.2.0`. Include release notes summarising changes, deprecations and upgrade instructions.
* Automate release tagging through the CI pipeline where possible. Require successful builds and tests before tagging.
* For urgent production fixes, use `hotfix` branches. After release, merge the hotfix branch back into the default branch and other long‑lived branches.

## Definition of Done

A story is considered done when:

* All acceptance criteria are met.
* Code and tests are implemented and reviewed.
* Static analysis, linters and security checks pass with no new issues.
* Documentation is updated where applicable.
* The change is successfully merged into the default branch and part of a release.

## Compliance and Exceptions

Teams are expected to follow this constitution. Exceptions must be documented in an ADR or in the repository's `README.md` with clear rationale and must be approved by the architecture or engineering leadership.