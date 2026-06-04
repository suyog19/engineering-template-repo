# Testing Standards

Testing is critical for delivering reliable and maintainable software. This document outlines expectations for testing across all projects.

## Testing Goals

* Verify that the system meets functional requirements.
* Provide a safety net to catch regressions during refactoring and upgrades.
* Encourage modular, loosely coupled code that is easy to test.

## Types of Tests

* **Unit Tests** – Exercise individual functions or classes in isolation. Use mocks or fakes for external dependencies. Aim for fast, deterministic tests.
* **Integration Tests** – Verify that components interact correctly. Use real databases, message queues or HTTP clients where appropriate. Focus on business workflows.
* **End‑to‑End Tests (E2E)** – Exercise the system from the user’s perspective. These tests cover multiple services and infrastructure pieces. Keep E2E tests limited to critical user journeys due to their cost and complexity.
* **Contract Tests** – Validate API contracts between services to catch integration issues early. Tools like Pact can automate contract testing.

## Coverage Guidelines

* Cover the “happy path” and important edge cases in unit tests. Aim for at least 80% code coverage on new modules.
* Increase coverage to 90% for critical services, security‑sensitive components or complex business logic.
* Avoid chasing 100% coverage if it leads to brittle tests or poor ROI. Coverage is a metric, not an end goal.

## Best Practices

* **One assertion per test** – Each test should verify a single behaviour. This makes failures easier to diagnose.
* **Use descriptive names** – Test names should read like specifications (e.g. `shouldCalculateTotalPriceIncludingTax`).
* **Avoid overspecifying** – Test behaviour, not implementation details. Resist the urge to assert private variables or number of method calls unless necessary.
* **Keep tests independent** – Tests should not depend on one another or share mutable state. Use setup/teardown hooks to manage fixtures.
* **Fail fast** – Write tests that fail when something is wrong. Do not swallow exceptions or errors silently.

## Continuous Integration

All tests must run as part of the CI pipeline. Pull requests cannot be merged unless all tests pass. Flaky tests undermine trust; fix or quarantine flaky tests promptly.

## Tools and Frameworks

Use industry‑standard testing frameworks appropriate for your language:

* **JavaScript/TypeScript** – Jest, Vitest or Mocha + Chai
* **Python** – PyTest or Unittest
* **Java/Kotlin** – JUnit 5, Testcontainers for integration
* **Go** – Go testing package; Testify for assertions/mocks
* **C#/.NET** – xUnit or NUnit

Adopt libraries like Factory Boy (Python) or Test Data Builders (Java) to manage complex test data in a clean way. Use dependency injection and inversion of control to make components testable.