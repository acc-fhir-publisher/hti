An HTI pathway instance = one requested procedure, one delivered procedure outcome and (where applicable) one report.

### HTI Exit - [profile](StructureDefinition-acc-hti-exit-bundle.html)
Submitted when supplier involvement has concluded. Amendments/corrections reuse the same bundle.

| Resource | Card. |
|---|---|
| ServiceRequest (Exit) | 1..1 |
| Procedure | 1..1 |
| DiagnosticReport | 0..1 (absent iff Procedure.status = not-done) |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 1..* |
| Location | 1..1 |

Examples: [completed](Bundle-hti-exit-completed.html), [stopped](Bundle-hti-exit-stopped.html), [not done](Bundle-hti-exit-not-done.html).

### HTI Referral Decline - [profile](StructureDefinition-acc-hti-referral-decline-bundle.html)
Submitted when the supplier declines the referral; no Procedure or DiagnosticReport.

| Resource | Card. |
|---|---|
| ServiceRequest (Decline) | 1..1 |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 1..* |
| Location | 1..1 |

Example: [client not contactable](Bundle-hti-referral-decline.html).
