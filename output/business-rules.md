# Business Rules & Validation - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Business Rules & Validation**

## Business Rules & Validation

### Enforced in profiles (FHIRPath invariants)

| Key | Rule | |—|—| | hti-pat-1 | Patient must have NHI or birthDate (or both) | | hti-sr-1 | Referral decision date >= referral received date | | hti-srd-1 | Decline Reason - Other present iff decline reason = other | | hti-srd-2 | First contact attempt date required when decline reason = client-not-contactable | | hti-proc-1 | statusReason absent iff status = completed | | hti-proc-2 | not-done reasons: did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, other | | hti-proc-3 | stopped reasons: contraindication, claustrophobia, other | | hti-proc-4 | Service Not Completed - Other present iff statusReason = other | | hti-proc-5 | Variance Reason - Other present iff variance reason = other | | hti-proc-6 | Imaging technique and radiologist required unless not-done | | hti-exit-1 | DiagnosticReport absent iff Procedure.status = not-done | | hti-exit-2 | Variance reason required when Procedure.code differs from ServiceRequest.code | | (slices) | ACC Claim Number, ACC Vendor ID, ACC Provider ID, ACC Facility ID mandatory |

### Service completion mapping

| Service Completion Code | Procedure.status | Procedure.statusReason | |—|—|—| | Completed | completed | - | | Did not attend / Client cancelled / Supplier cancelled / Unable to contact client / Service no longer required / Other | not-done | matching code | | Contraindication / Claustrophobia / Other | stopped | matching code |

### Enforced by the ACC API (not expressible in profiles)

* Report Delay Reason mandatory when DiagnosticReport.issued is more than 5 working days before receipt - **create only**, not update.
* Report Received Date is system-derived on receipt.
* Amendment/correction of a previously accepted HTI Exit (matching key TBC).
* Translation of HPI identifiers to ACC identifiers (if adopted).

