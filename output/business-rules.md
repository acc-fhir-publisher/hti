# Business Rules & Validation - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Business Rules & Validation**

## Business Rules & Validation

### Enforced in profiles (FHIRPath invariants)

Rules from **FHIR Alignment v0.3**, except where marked **(IG)**: those are additional checks carried by this guide (originally from the background requirements workbook) and do not conflict with the document.

| | |
| :--- | :--- |
| hti-sr-1 | Referral decision date >= referral received date**(IG)** |
| hti-srd-2 | First contact attempt date required when decline reason = client-not-contactable |
| hti-proc-1 | statusReason absent iff status = completed |
| hti-proc-2 | not-done reasons: client-did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, infrastructure-issue, other |
| hti-proc-3 | stopped reasons: contraindication, claustrophobia, infrastructure-issue, other |
| hti-proc-7 | Accession number (type ACSN) required when status = completed |
| hti-report-bundle-1 | DiagnosticReport absent iff Procedure.status = not-done |
| hti-report-bundle-2 | Variance reason required when Procedure.code differs from ServiceRequest.code |
| hti-date-not-in-future / hti-text-max-1000 | Dates not in the future; non-core description, adverse event and imaging technique max 1000 characters**(IG)** |
| (cardinality) | Patient.name (official given and family), Patient.birthDate; DiagnosticReport imaging technique, findings, conclusion |
| (slices) | ACC Claim Number; ACC Vendor ID + HPI Organisation ID; ACC Provider ID + HPI CPN; ACC Facility ID + HPI Facility ID |

### Service completion mapping

| | | |
| :--- | :--- | :--- |
| Completed | completed | - |
| Did not attend / Client cancelled / Supplier cancelled / Unable to contact client / Service no longer required / Infrastructure issue / Other | not-done | matching code |
| Contraindication / Claustrophobia / Infrastructure issue / Other | stopped | matching code |

### Enforced or derived by the ACC API (not expressible in profiles)

* Report Received Date is system-derived on receipt.
* Report Delay Reason is optional, with no conditional rule in the document.
* Amendment/correction of a previously accepted HTI Report (matching key and correction marker TBC).
* Derivation of ACC service item code from SNOMED CT is not possible (mapping is many-to-many); see Open Issues.

