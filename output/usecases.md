# Submission Types - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.3.0

* [**Table of Contents**](toc.md)
* **Submission Types**

## Submission Types

An HTI pathway instance = one requested procedure, one delivered procedure outcome and (where applicable) one report.

### HTI Exit - profile

Submitted when supplier involvement has concluded. Amendments/corrections reuse the same bundle.

| | |
| :--- | :--- |
| ServiceRequest (Exit) | 1..1 |
| Procedure | 1..1 |
| DiagnosticReport | 0..1 (absent iff Procedure.status = not-done) |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 1..* |
| Location | 1..1 |

Examples: [completed](Bundle-hti-exit-completed.md), [stopped](Bundle-hti-exit-stopped.md), [not done](Bundle-hti-exit-not-done.md).

### HTI Referral Decline - profile

Submitted when the supplier declines the referral; no Procedure or DiagnosticReport.

| | |
| :--- | :--- |
| ServiceRequest (Decline) | 1..1 |
| Patient | 1..1 |
| Organization | 1..1 |
| Practitioner | 1..* |
| Location | 1..1 |

Example: [client not contactable](Bundle-hti-referral-decline.md).

