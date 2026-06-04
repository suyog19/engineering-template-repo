# Story Quality Standard

High‑quality stories are essential for predictable and efficient delivery. This document defines what makes a story “ready” to be picked up by developers or AI assistants.

## Definition of Ready

A story is considered *ready* when it satisfies all of the following criteria:

### Business Objective

* Clearly explains why this work is being done.
* Identifies the user or stakeholder impacted by the change.

### User Story

* Follows the format: “As a `<user role>`, I want `<capability>` so that `<business value>`.”
* Captures the user’s perspective and intent.

### Acceptance Criteria

* Provides testable conditions under which the story will be considered complete.
* Written using “Given, When, Then” format or a numbered list of clear conditions.
* Includes both positive and negative scenarios when relevant.

### Non‑Functional Requirements

* Specifies performance targets (e.g. response time, throughput).
* Addresses security, compliance, audit and logging requirements.
* Includes accessibility or localisation needs if applicable.

### Dependencies

* Lists any systems, services, data sets or third‑party APIs that are required.
* Identifies other teams or stakeholders whose involvement is needed.

### Impacted Systems

* Describes which components or services are likely to change.
* Points to relevant diagrams or code areas for further context.

### API Contracts / UX References

* Includes API specifications (e.g. OpenAPI/Swagger) for new or changed endpoints.
* Provides wireframes or design links for user interface changes.

### Out of Scope

* Clearly states what is not being addressed in this story to avoid scope creep.

## Example of a High‑Quality Story

**Business Objective**

> Reduce the time customer support representatives spend searching for customer records by enabling search by mobile number.

**User Story**

> As a **Customer Support Representative**, I want to **search for customers by mobile number** so that **I can quickly locate customer profiles**.

**Acceptance Criteria**

1. Given a valid mobile number, when I search, then the system returns the matching customer profile within 2 seconds.
2. Given an invalid or non‑existent mobile number, when I search, then the system returns “no results” within 2 seconds.
3. Customer status (active, inactive) is displayed in the search results.
4. Search actions are recorded in the audit log with the user ID and timestamp.

**Non‑Functional Requirements**

* Response time must be under 2 seconds for 95% of requests under normal load.
* Only authorised users can access customer records.
* All searches are logged for audit purposes.

**Dependencies**

* Requires access to the customer database.
* Depends on the authentication service for user identity.

**Impacted Systems**

* Customer Service API
* Search index service

**API Contract**

Refer to the provided OpenAPI specification for the `/customers/search` endpoint.

**Out of Scope**

* Searching by name or email is not part of this story.

---

By ensuring that stories meet the definition of ready, we reduce ambiguity, improve estimation and enable developers and AI assistants to deliver high‑quality features efficiently.