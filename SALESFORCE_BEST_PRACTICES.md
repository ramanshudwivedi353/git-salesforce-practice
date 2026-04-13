# Salesforce Best Practices For This Repo

## Always Do

- Design Apex for bulk execution first.
- Keep trigger bodies orchestration-only.
- Use service classes for reusable business logic.
- Validate inputs on the server even when the UI validates them too.
- Enforce object and field permissions for user-facing Apex.
- Use readable, deterministic tests with clear assertions.
- Keep LWC state explicit: loading, data, empty, error, and success.
- Use platform UI feedback instead of browser alerts.

## Avoid

- Hard-coded record IDs, org-specific IDs, profile assumptions, or environment URLs.
- SOQL/DML in loops.
- Business logic directly inside trigger bodies.
- Mutating server data implicitly in UI code without a clear reason.
- Catching exceptions only to log them or hide them.
- Leaving `System.debug`, `console.log`, large commented blocks, or experimental code in production paths.
- Adding new metadata without considering permissions and tests.

## Before Finishing A Change

- Apex changed: add or update Apex tests and consider bulk coverage.
- LWC changed: add or update Jest tests when behavior changes.
- Metadata changed: verify related object fields, list views, permissions, and deployment dependencies.
- Integration added: use Named Credentials and mock callouts.
- Any user-facing behavior changed: verify loading, empty, success, and error states.
