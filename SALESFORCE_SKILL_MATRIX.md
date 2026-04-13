# Salesforce Skill Matrix

| Area | Current Repo Signal | Agent Target | Notes |
| --- | --- | --- | --- |
| Apex services | Advanced | Expert | DiceRollService shows validation, DTOs, cacheable reads, and FLS filtering. Apply this rigor consistently. |
| Apex controllers for LWC | Intermediate | Expert | CreateContactApexClass and HelloWorld need stronger security, validation, and tests. |
| Triggers | Intermediate | Expert | Existing trigger code is bulk-aware, but trigger bodies should consistently delegate to handlers. |
| LWC data flow | Intermediate | Expert | Repo includes @api, @wire, imperative Apex, events, toasts, static resources, and NavigationMixin. |
| LWC testing | Foundational | Advanced | No Jest tests detected. Add focused tests when changing LWC behavior. |
| Apex testing | Intermediate | Expert | DiceRollServiceTest is broad; several classes remain untested. |
| Security | Intermediate | Expert | stripInaccessible exists in DiceRollService. Extend CRUD/FLS checks to all user-facing Apex. |
| Integrations | Foundational | Advanced | Current integrations are internal Salesforce only. Use Named Credentials and callout mocks for future external APIs. |
| Metadata modeling | Intermediate | Advanced | Account extension and Dice_Roll__c are present with picklists, numbers, long text, and User lookup. |
| Tooling | Advanced | Advanced | package.json includes lint, Jest, Prettier, Husky, and lint-staged. |

## Strongest Local Examples

- `DiceRollService.cls`: Apex service pattern, validation, DTOs, cacheable read method, static resource-backed LWC consumer.
- `DiceRollServiceTest.cls`: broad Apex test coverage across happy path, validation, defaults, boundaries, and serialization.
- `diceRoller`: richer LWC with static resources, user selection, toast notifications, loading state, and helper module.
- `AccountPriorityUpdate.trigger` plus `AccountPriorityUpdateTest.cls`: simple bulk-aware trigger behavior with a test.

## Main Improvement Queue

- Add tests for CreateContactApexClass, HelloWorld, OpportunityOwnerManagerController, and meaningful LWC behavior.
- Move AccountPriorityUpdate logic into a handler.
- Activate or remove commented OpportunityTrigger handler logic.
- Remove hard-coded IDs, alert usage, and noisy debug logging.
- Add consistent CRUD/FLS checks to all Apex used by LWC.
