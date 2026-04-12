# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Authenticate to a Salesforce org
sf org login web --alias myOrg

# Deploy everything via manifest
sf project deploy start --manifest manifest/package.xml

# Deploy a single file or directory
sf project deploy start --source-dir force-app/main/default/classes/AccountHelper.cls

# Run all Apex tests
sf apex run test --wait 10

# Run a specific test class
sf apex run test --class-names DiceRollServiceTest --wait 10
sf apex run test --class-names AccountPriorityUpdateTest --wait 10

# Open the connected org in a browser
sf org open
```

## Architecture

**Salesforce DX project** — API version 66.0, source in `force-app/`, deployment manifest at `manifest/package.xml`.

### Trigger → Handler pattern
Triggers are thin and delegate to handler/controller classes:
- `OpportunityTrigger` (before insert/update) → `OpportunityOwnerManagerController`
  - `populateOppOwnerManger` is currently commented out in the trigger body.
  - `maxClosedOpportunityAmountNew` computes max closed-opp amount per Account but the Account field assignment is also commented out pending a custom field.
- `AccountPriorityUpdate` (after insert/update on Account) → inline logic that updates related Opportunity descriptions.

### Complete end-to-end feature: Dice Roller
`DiceRollService` (Apex) → `diceRoller` (LWC) → `Dice_Roll__c` (custom object) is the most fully built feature and the reference pattern for new work:
- `DiceRollService.rollAndSave` uses `Security.stripInaccessible(CREATABLE, ...)` before DML — follow this pattern in any new `@AuraEnabled` mutating method.
- `diceRoller.js` imports a helper class `MGCode` from `diceRollerHelper.js` (used as an event emitter for Easter-egg notifications). It calls `rollAndSave` imperatively (mutation) and `getActiveUsers` with `cacheable=true` via `await` (not `@wire`).

### @AuraEnabled patterns
- **Mutations** (`rollAndSave`, `createContactRec`, `createContactRecord`): called imperatively with `await`, wrapped in try/catch, throw `AuraHandledException` on error.
- **Queries** (`getActiveUsers`): decorated `cacheable=true`, called imperatively with `await` in `connectedCallback`.
- `CreateContactApexClass` exposes two overloads: individual params and a `ContactWrapper` inner class — both are `@AuraEnabled`.

### LWC component relationships
- `parentcomponent` / `childcomponent` — demonstrates `@api` property passing and event bubbling.
- `createcontactcomponent` calls `createContactRecord` (wrapper overload) from `CreateContactApexClass`.
- `contactList` renders hardcoded mock data (no Apex or wire call).
- `navigationlwc` demonstrates `NavigationMixin`.

### Custom object: `Dice_Roll__c`
`Sides__c` is a **picklist** stored as text (valid values: 4, 6, 8, 10, 12, 20). Pass `String.valueOf(sides)` when setting it in Apex.
