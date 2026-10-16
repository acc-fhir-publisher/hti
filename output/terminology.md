# Terminology - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Terminology**

## Terminology

Code systems and value sets used in this guide.

| | | |
| :--- | :--- | :--- |
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.md) | ServiceRequest.code, Procedure.code | required (DRAFT placeholder: SNOMED CT « 363679005 Imaging) |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.md) | Procedure.status | required |
| [HTI Service Not Completed Reason](ValueSet-acc-hti-service-not-completed-reason.md) | Procedure.statusReason | required |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md) | decline reason extension | required |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md) | variance reason extension | required |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md) | report delay extension | required |
| [HTI Report Type](ValueSet-acc-hti-report-type.md) | DiagnosticReport.code | required (single value) |

ACC service item codes (e.g. R11A, T30, X26) are contractual/billing constructs and are deliberately **not** used for the clinical procedure.

