## Story / Work Item

Please link the relevant ticket or user story (e.g. `ABC‑123`).

## Business Objective

What problem does this change solve? Describe the value to the user or stakeholder.

## Technical Summary

What changed? Summarise the key code changes, new files or modules. Mention any refactoring, design patterns or architectural impacts.

## Testing Evidence

- [ ] Unit tests included/updated
- [ ] Integration tests included/updated
- [ ] Manual testing performed

Provide details of how the change was tested. Include screenshots or logs where helpful. If manual testing is not applicable, explain why.

## Risk Assessment

Identify potential risks such as performance impacts, compatibility issues, untested edge cases or dependencies on other services. How might this change fail in production?

## Rollback Plan

Describe how to revert this change if issues arise after deployment. Include any scripts or commands required to roll back database migrations or configuration changes.

## Checklist

* [ ] Branch name follows the convention (`feature/`, `bugfix/`, `hotfix/`, `chore/`)
* [ ] Commit messages are well‑formed (`ABC‑123: Short description`)
* [ ] Code adheres to our coding standards
* [ ] Tests added/updated and passing
* [ ] Documentation updated if required
* [ ] Security considerations addressed (no secrets committed, input validation, etc.)
* [ ] CI pipeline is green