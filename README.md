# Engineering Template Repository

## Purpose

This template repository provides a ready‑made starting point for new projects. It captures a set of engineering best practices – from documentation and coding standards to CI/CD and governance checks – so that every new repository begins with a solid foundation.

Use this repository as the basis for any new service or library by creating a fresh repository from it. It is intentionally language‑agnostic and focuses on process and structure rather than framework‑specific code. Individual teams can layer additional technology‑specific templates on top of this base.

## Features

* **Standard documentation** – Guidance for contributors, AI assistants, architecture decisions and security practices.
* **Governance artifacts** – Branch naming rules, commit message conventions, pull request templates, and definitions of ready/done.
* **CI/CD skeleton** – Sample GitHub Actions workflows for build, testing, security scanning, governance checks and releases.
* **Issue templates** – Templates for user stories, bug reports and technical tasks to encourage quality inputs.
* **ADR template** – A lightweight framework for capturing architectural decisions over time.

## Getting Started

1. Clone or create a new repository from this template.
2. Read through the provided documentation: [CONTRIBUTING.md](CONTRIBUTING.md), [ENGINEERING_CONSTITUTION.md](ENGINEERING_CONSTITUTION.md), and [AGENTS.md](AGENTS.md).
3. Customize files in the `docs/` folder to reflect your project's architecture, standards and policies.
4. Update CI workflows in `.github/workflows/` to run your language‑specific build, lint and test commands.
5. Configure [`CODEOWNERS`](.github/CODEOWNERS) to assign reviewers for different parts of the codebase.
6. Review and replace the template's licensing and ownership details as appropriate for the new project.

## Key Documents

| Document | Description |
|---------|-------------|
| **[CONTRIBUTING.md](CONTRIBUTING.md)** | A contributor handbook detailing branch naming, commit format, PR requirements, definitions of ready/done and the standard development workflow. |
| **[AGENTS.md](AGENTS.md)** | Guidance tailored for AI coding assistants on how to operate within the repository. |
| **[ENGINEERING_CONSTITUTION.md](ENGINEERING_CONSTITUTION.md)** | Organization‑wide engineering principles covering topics such as story quality, architecture rules, security standards and release processes. |
| **[docs/standards](docs/standards)** | Detailed standards for coding, testing, story quality, branch/commit naming and release/tagging. |
| **[docs/architecture](docs/architecture/overview.md)** | A template for describing the high‑level architecture of your system. |
| **[docs/adr](docs/adr/ADR-0001-template.md)** | A template for Architectural Decision Records (ADRs) to document important decisions. |
| **[.github/ISSUE_TEMPLATE](.github/ISSUE_TEMPLATE)** | Issue templates for stories, bugs and technical tasks. |
| **[.github/workflows](.github/workflows)** | Skeleton GitHub Actions workflows for CI, governance checks, security scans and releases. |

## License

This repository is licensed under the [Apache License 2.0](LICENSE). You may use and adapt the template under those terms. Projects created from this template should review and choose the license that is appropriate for their own code and distribution model.