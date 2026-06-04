# Coding Standards

This document defines general coding standards applicable across languages. Individual teams may refine these guidelines with language‑specific standards. Automated formatters and linters should enforce these rules wherever possible.

## General Principles

* **Readability over cleverness** – Prioritise clear, maintainable code over terse or overly abstract solutions.
* **Single responsibility** – Functions and classes should have a single, well‑defined responsibility. Prefer composition over inheritance for reuse.
* **Consistent naming** – Use meaningful, descriptive names. Choose a naming convention (e.g. `camelCase` for variables, `PascalCase` for classes) and stick to it.
* **Avoid magic values** – Extract literal values into named constants. Use enumerations for well‑known sets of values.
* **Document public APIs** – Use docstrings or language‑specific documentation comments to describe the purpose, parameters and return values of public functions, methods and classes.
* **Error handling** – Handle exceptions gracefully. Validate inputs and fail fast with clear error messages when invariants are violated.
* **Immutability** – Prefer immutable data structures where practical. Avoid sharing mutable state between threads or asynchronous tasks.

## Language‑Agnostic Conventions

* **File structure** – One top‑level class or module per file where possible. Keep files under a reasonable size (e.g. <500 lines); break up large modules.
* **Imports** – Organise imports into logical groups (standard library, third‑party libraries, internal modules). Avoid wildcard imports (`*`) as they make dependencies ambiguous.
* **Comments** – Use comments sparingly to explain *why* code exists, not *what* it does. The code itself should make the “what” obvious.
* **Logging** – Use structured logging. Include correlation IDs or request IDs in logs to trace requests through services. Do not log secrets or personal data.
* **Formatting** – Use automated tools (e.g. Prettier, Black, GoFmt) to enforce consistent formatting. Do not commit code that does not pass formatting checks.

## Testing Practices

* **Test structure** – Mirror the package/module structure in your test folders. Name test files descriptively (e.g. `userService.test.js`, `OrderRepositorySpec.java`).
* **Arrange-Act-Assert** – Structure tests with a clear setup, execution and verification phase.
* **Edge cases** – Test positive and negative scenarios, boundary conditions, error cases and security considerations.
* **Performance** – Keep unit tests fast. Integration tests may take longer but should still be optimised for speed and reliability.

## Tooling

Adopt linters and formatters appropriate for your language:

* **JavaScript/TypeScript** – ESLint with recommended or airbnb rules; Prettier for formatting.
* **Python** – Ruff or Flake8 for linting; Black for formatting; MyPy for optional type checking.
* **Java/Kotlin** – Checkstyle or SpotBugs; ktlint for Kotlin; Google Java Style Guide.
* **Go** – `go fmt`; `staticcheck` for linting.
* **C#/.NET** – StyleCop or Roslyn analyzers; dotnet format.

Integrate these tools into the CI pipeline to block non‑compliant code. Configure editors to run formatters on save to avoid unnecessary CI failures.