# Release and Tagging Standards

This document describes how to manage releases and tags in Git for this project.

## Versioning

We follow [Semantic Versioning](https://semver.org/), using the format `MAJOR.MINOR.PATCH`:

* **MAJOR** – Incremented when making incompatible API changes or breaking backward compatibility.
* **MINOR** – Incremented when adding functionality in a backwards‑compatible manner.
* **PATCH** – Incremented when making backwards‑compatible bug fixes.

Pre‑release and build metadata (e.g. `1.0.0‑beta.1`) may be used for early versions.

## Release Process

1. **Prepare** – Ensure the codebase is in a releasable state. All tests pass, documentation is updated and there are no unresolved critical issues.
2. **Update the Changelog** – Add a section for the new version in `CHANGELOG.md`, summarising added, changed and removed items.
3. **Bump the Version** – Update version numbers in configuration files or manifests. In monorepos, coordinate version bumps across modules.
4. **Tag the Release** – Create an annotated Git tag prefixed with `v`, e.g. `v1.4.0`. Include release notes in the tag message.
5. **Publish Artifacts** – Build and publish packages, containers or deployable artifacts to registries or distribution channels.
6. **Draft a Release** – On GitHub, draft a new release with the tag, release notes and links to documentation. Ensure the release is marked as a template if this repository is a template.
7. **Merge Back** – If using a release branch, merge it back into the default branch and any other long‑lived branches to keep them up‑to‑date.

Automate as much of the release process as possible through CI/CD pipelines. Manual steps should be clearly documented and require minimal human intervention.

## Hotfixes

When a critical issue is discovered in production:

1. Create a branch from the latest release tag, named `hotfix/<VERSION>-<description>` (e.g. `hotfix/v1.4.2-authentication-bug`).
2. Commit and test only the necessary fix.
3. Run CI and ensure the fix does not introduce regressions.
4. Tag the hotfix release (e.g. `v1.4.3`) and publish the updated artifacts.
5. Merge the hotfix branch back into the default branch and any active release branches.

## Tagging Etiquette

* Tags should be immutable. Do not delete or retag existing versions. If you make a mistake, create a new version (e.g. `v1.4.1`) with the correct contents.
* Always use annotated tags (`git tag -a`) rather than lightweight tags. Annotated tags store the tagger’s name, email, date and message.
* Keep tag messages concise but informative. Reference the changelog and list any notable changes.

Consistent release and tagging practices enable automated deployments, reproducible builds and reliable dependency management.