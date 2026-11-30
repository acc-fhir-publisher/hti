# Terminology - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Terminology**

## Terminology

Code systems and value sets used in this guide.

| | | |
| :--- | :--- | :--- |
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.md) | ServiceRequest.code, Procedure.code | required (SNOMED CT: all descendants of 363679005 |Imaging (procedure)|) |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.md) | Procedure.status | required |
| [HTI Procedure Status Reason](ValueSet-acc-hti-procedure-status-reason.md) | Procedure.statusReason | required; per-status subsets[not-done](ValueSet-acc-hti-not-done-reason.md)and[stopped](ValueSet-acc-hti-stopped-reason.md)enforced by invariants |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md) | decline reason extension | required |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md) | variance reason extension | required when Procedure.code differs from ServiceRequest.code |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md) | report delay extension | required |
| [HTI Report Type](ValueSet-acc-hti-report-type.md) | DiagnosticReport.code | required (single value) |

ACC service item codes (e.g. R11, T30, X26) are contractual/billing constructs and are deliberately **not** used for the clinical procedure (FHIR Alignment v0.4.0 s3.4).

The procedure value set is defined by filter, per FHIR Alignment v0.4.0 Appendix 2, and is to use the latest New Zealand Edition of SNOMED CT. This draft does not pin the edition; see [Open Issues](open-issues.md).

