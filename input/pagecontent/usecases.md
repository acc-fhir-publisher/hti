An HTI pathway instance = one requested procedure, one delivered procedure outcome and (where applicable) one report.

### HTI Report - [profile](StructureDefinition-acc-hti-report-bundle.html)
Submitted when supplier involvement has concluded (`POST`). Amendments/corrections reuse the same bundle and are sent with `PUT` using the ACC Submission ID (see [API](api.html)).

| Resource | Card. |
|---|---|
| ServiceRequest (Report) | 1..1 |
| Procedure | 1..1 |
| DiagnosticReport | 0..1 (absent iff Procedure.status = not-done) |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 2..2 if Procedure.status = not-done; 2..3 otherwise |
| Location | 1..1 |

Examples: [completed](Bundle-hti-report-completed.html), [stopped](Bundle-hti-report-stopped.html), [not done](Bundle-hti-report-not-done.html).

### HTI Referral Decline - [profile](StructureDefinition-acc-hti-referral-decline-bundle.html)
Submitted when the supplier declines the referral (`POST` only; cannot be updated); no Procedure or DiagnosticReport.

| Resource | Card. |
|---|---|
| ServiceRequest (Decline) | 1..1 |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 1..1 |
| Location | 1..1 |

Example: [client not contactable](Bundle-hti-referral-decline.html).
