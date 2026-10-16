Code systems and value sets used in this guide.

| Value set | Used by | Binding |
|---|---|---|
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.html) | ServiceRequest.code, Procedure.code | required (DRAFT placeholder: SNOMED CT << 363679005 Imaging) |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.html) | Procedure.status | required |
| [HTI Service Not Completed Reason](ValueSet-acc-hti-service-not-completed-reason.html) | Procedure.statusReason | required |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.html) | decline reason extension | required |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.html) | variance reason extension | required |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.html) | report delay extension | required |
| [HTI Report Type](ValueSet-acc-hti-report-type.html) | DiagnosticReport.code | required (single value) |

ACC service item codes (e.g. R11A, T30, X26) are contractual/billing constructs and are deliberately **not** used for the clinical procedure.
