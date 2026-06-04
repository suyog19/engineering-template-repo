# Security Guidelines

Security is everyone's responsibility. This document outlines the baseline security practices for all projects. Follow these guidelines to protect our data, infrastructure and users.

## Handling Sensitive Data

* **Never commit secrets** – Do not store passwords, API keys, tokens, certificates or any credentials in source code. Use environment variables, secret managers or configuration files excluded by `.gitignore`.
* **Avoid logging sensitive data** – Do not log passwords, tokens, personal identifiers or proprietary information. Use anonymisation or redaction when logging request data.
* **Encrypt at rest and in transit** – Use TLS/HTTPS for all network communications. Encrypt sensitive data when stored, following applicable compliance requirements.

## Input Validation and Sanitisation

* Validate all external inputs, including user input, environment variables, configuration files and data from other services.
* Sanitize inputs to prevent injection attacks (SQL, NoSQL, command, LDAP, etc.). Use parameterised queries or ORM abstractions instead of string concatenation.
* Implement proper authentication and authorisation checks on every endpoint. Use role‑based access control (RBAC) where applicable.

## Dependency Management

* Keep dependencies up‑to‑date. Enable automated tools like Dependabot to monitor and raise pull requests for dependency updates.
* Review third‑party libraries for known vulnerabilities. Use tools such as Snyk, OWASP Dependency‑Check or GitHub's built‑in security scans.
* Avoid bringing in unnecessary dependencies. Each added library increases the attack surface.

## Secure Coding Practices

* Follow the [OWASP Top Ten](https://owasp.org/www-project-top-ten/) guidelines for web security.
* Use secure defaults – prefer deny‑by‑default rather than allow‑by‑default in security configurations.
* Handle exceptions gracefully. Avoid exposing stack traces or internal error details to clients. Provide generic error messages instead.
* Implement rate limiting and throttling on APIs to protect against denial‑of‑service attacks.

## Security Testing

* Include security tests in your CI pipeline. Use static application security testing (SAST) tools to analyse code for vulnerabilities.
* Run dynamic application security testing (DAST) and penetration tests periodically or before major releases.
* Perform regular code reviews focusing on security concerns, not just functionality.

## Reporting Vulnerabilities

If you discover a security vulnerability in this repository, please report it privately to the maintainers listed in [`CODEOWNERS`](.github/CODEOWNERS) or via the responsible disclosure process established by your organisation. Do not create a public issue or discuss it in an open forum.

## Continuous Improvement

Security threats evolve. Review and update these guidelines regularly. Encourage a culture of security awareness across the engineering team. When in doubt, consult with security specialists.