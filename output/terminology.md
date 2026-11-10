# Terminology - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* **Terminology**

## Terminology

Code systems and value sets used in this guide.

| | | |
| :--- | :--- | :--- |
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.md) | ServiceRequest.code, Procedure.code | required (enumerated SNOMED CT, generated from the HTIS-to-SNOMED mapping) |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.md) | Procedure.status | required |
| [HTI Procedure Status Reason](ValueSet-acc-hti-procedure-status-reason.md) | Procedure.statusReason | required; per-status subsets[not-done](ValueSet-acc-hti-not-done-reason.md)and[stopped](ValueSet-acc-hti-stopped-reason.md)enforced by invariants |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md) | decline reason extension | required |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md) | variance reason extension | required |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md) | report delay extension | required |
| [HTI Report Type](ValueSet-acc-hti-report-type.md) | DiagnosticReport.code | required (single value) |

ACC service item codes (e.g. R11, T30, X26) are contractual/billing constructs and are deliberately **not** used for the clinical procedure. The procedure value set source lists the service item(s) each concept was mapped from as a comment; regenerate it with `python3 -I scripts/gen-procedure-vs.py "<mapping workbook>.xlsx"`.

31 concepts in the procedure value set come from national SNOMED CT extensions (UK, US, NL) or International releases newer than the one used for validation, so the terminology check reports them as unknown; see [Open Issues](open-issues.md).

