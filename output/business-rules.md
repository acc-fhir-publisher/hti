# Business Rules & Validation - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* **Business Rules & Validation**

## Business Rules & Validation

### Enforced in profiles (FHIRPath invariants)

| | |
| :--- | :--- |
| hti-sr-1 | Referral decision date >= referral received date |
| hti-srd-1 | Decline Reason - Other present iff decline reason = other |
| hti-srd-2 | First contact attempt date required when decline reason = client-not-contactable |
| hti-proc-1 | statusReason absent iff status = completed |
| hti-proc-2 | not-done reasons: client-did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, infrastructure-issue, other |
| hti-proc-3 | stopped reasons: contraindication, claustrophobia, infrastructure-issue, other |
| hti-proc-4 | Service Not Completed - Other present iff statusReason = other |
| hti-proc-6 | Radiologist (performer) required unless not-done |
| hti-proc-7 | Accession number (type ACSN) required when status = completed |
| hti-exit-1 | DiagnosticReport absent iff Procedure.status = not-done |
| hti-exit-2 | Variance reason required when Procedure.code differs from ServiceRequest.code |
| (cardinality) | Patient.birthDate; DiagnosticReport imaging technique, findings, conclusion |
| (slices) | ACC Claim Number; ACC Vendor ID + HPI Organisation ID; ACC Provider ID + HPI CPN; ACC Facility ID + HPI Facility ID |

### Service completion mapping

| | | |
| :--- | :--- | :--- |
| Completed | completed | - |
| Did not attend / Client cancelled / Supplier cancelled / Unable to contact client / Service no longer required / Infrastructure issue / Other | not-done | matching code |
| Contraindication / Claustrophobia / Infrastructure issue / Other | stopped | matching code |

### Enforced or derived by the ACC API (not expressible in profiles)

* Report Received Date is system-derived on receipt.
* Report Delay Reason is **optional and not enforced**; suppliers should supply it when the report reaches ACC more than 5 business days after the service delivered date (SC-039).
* Amendment/correction of a previously accepted HTI Exit (matching key and correction marker TBC).
* Derivation of ACC service item code from SNOMED CT is not possible (mapping is many-to-many); see Open Issues.

