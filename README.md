# RAP Action API: Expense Approval Simulation

An OData V4 API built with a RAP action. You send the details of a travel expense and get back an approval decision. Nothing is saved to the database.

It shows how to build an API whose **input and output have different structures**, which standard create, read, update and delete operations don't cover well.

## How it works

```text
JSON request
   ↓
Static RAP action         SimulateApproval
   ↓
Behavior handler          ZBP_AKAI_EXPENSE_API
   ↓
Rule engine               ZAKACL_EXPENSE_RULE_ENGINE
   ↓
JSON response
```

The rules sit in their own class, so they can be tested and reused without RAP.

## Objects

| Object | Type | Purpose |
| --- | --- | --- |
| `ZAKAI_EXPENSE_API` | Custom root entity | Hosts the action |
| `ZAKAI_EXPENSE_INPUT` | Abstract entity | Request structure |
| `ZAKAI_EXPENSE_RESULT` | Abstract entity | Response structure |
| `ZBP_AKAI_EXPENSE_API` | Behavior pool | Handles the action |
| `ZAKACL_EXPENSE_RULE_ENGINE` | Class | Approval rules |
| `ZCL_AKAI_EXPENSE_QUERY` | Class | Query provider for the root entity |
| `ZAKAUI_EXPENSE_SERVICE` | Service definition | Exposes the entity |
| `ZAKAUI_EXPENSE_SERVICE_BINDING` | Service binding | Publishes the API |

## Approval rules

| Amount | Status | Level | Risk |
| --- | --- | --- | --- |
| Up to 1,000 | APPROVED | AUTO | LOW |
| Over 1,000, up to 5,000 | APPROVED | MANAGER | MEDIUM |
| Over 5,000 | PENDING | DIRECTOR | HIGH |

## Install

1. Create a package in your ABAP system.
2. Pull this repository into it with [abapGit](https://abapgit.org).
3. Activate all objects.
4. Open the service binding in ADT and choose **Publish**.

## Try it

Copy the service URL from the service binding, then send:

```http
POST <service-url>/ZAKAI_EXPENSE_API/<namespace>.SimulateApproval
Content-Type: application/json
Accept: application/json
```

```json
{
  "EmployeeID": "E1001",
  "ExpenseType": "Flight",
  "Amount": 1200,
  "Currency": "USD",
  "TravelCountry": "USA",
  "NumDays": 5
}
```

Response:

```json
{
  "ApprovalStatus": "APPROVED",
  "ApprovalLevel": "MANAGER",
  "ApprovedAmount": 1200,
  "RiskCategory": "MEDIUM",
  "Message": "Expense is within policy limit"
}
```

Find the exact namespace and action name in the service's `$metadata`.

## Limitations

- The limits apply to the number only, so 1,000 INR and 1,000 USD are treated the same.
- Employee, country, expense type and days are accepted but don't affect the result.
- There are no authorization checks.

## Ideas for improvement

- Convert amounts to one currency before applying the limits
- Add ABAP Unit tests for the rule engine
- Move the limits into a configuration table

Contributions are welcome. Open an issue to discuss an idea first.
