# Salesforce Agent Instructions

Use this file with `PROJECT_INTELLIGENCE.json` before making future Salesforce changes in this repository.

## Project Posture

This is a compact Salesforce DX project with Apex, triggers, LWC components, custom object metadata, and local JavaScript tooling. Treat it as a learning-to-production project: preserve useful patterns, but upgrade touched code to production Salesforce standards.

## Apex Rules

- Use `with sharing` or `inherited sharing` unless a different model is explicitly required.
- Keep SOQL, SOSL, and DML outside loops.
- Use collections first: `Set<Id>`, `Map<Id, SObject>`, and list DML.
- Validate all inputs that cross an LWC/Apex boundary.
- Use `AuraHandledException` for expected UI-safe errors.
- Apply CRUD/FLS protection for user-facing reads and writes.
- Prefer typed wrapper classes for multi-field request/response payloads.
- Remove debug logs and dead commented code before considering work complete.

## Trigger Rules

- Maintain one trigger per object.
- Keep trigger bodies thin and delegate to handlers/services.
- Handle each operation explicitly: before insert, before update, after insert, after update, delete, and undelete as needed.
- Add recursion protection only where a real recursive path exists.
- Test trigger behavior with bulk data, at least 200 records when the trigger behavior is changed.

## LWC Rules

- Prefer Lightning base components and Salesforce platform UI patterns.
- Use `@wire` for cacheable reads and imperative Apex for commands/mutations.
- Do not use `alert` for production UX; use toast, inline validation, or visible component state.
- Avoid hard-coded Salesforce record IDs.
- Normalize loading, success, and error states.
- Add Jest tests for meaningful rendering, events, Apex calls, and error paths.

## Integration Rules

- No external callouts are currently present.
- For future callouts, use Named Credentials, typed DTOs, timeouts, safe retry strategy where appropriate, and `HttpCalloutMock` tests.
- Do not commit secrets, tokens, usernames, passwords, or environment-specific URLs.

## Verification Rules

- For Apex work, run relevant Apex tests in the target org when available.
- For LWC work, run Jest tests and lint when dependencies are installed.
- For metadata-only work, validate the package or deploy dry-run when an org is available.
- If a command cannot be run locally, report that clearly.
