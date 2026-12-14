### Enforced in profiles (FHIRPath invariants)

The following rules are enforced by the FHIR profiles in this guide.

| Key | Rule |
|---|---|
| hti-sr-1 | Referral decision date >= referral received date *(IG)* |
| hti-proc-1 | statusReason absent iff status = completed |
| hti-proc-2 | not-done reasons: client-did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, infrastructure-issue, other |
| hti-proc-3 | stopped reasons: contraindication, claustrophobia, infrastructure-issue, other |
| hti-proc-7 | Accession number (type ACSN) required when status = completed |
| hti-report-bundle-1 | DiagnosticReport absent iff Procedure.status = not-done |
| hti-report-bundle-2 | Variance reason conditionally mandatory when Procedure.code differs from ServiceRequest.code |
| hti-date-not-in-future | Dates must not be in the future |
| (cardinality) | Patient.name (official given and family), Patient.birthDate; DiagnosticReport imaging technique, findings, conclusion |
| (slices) | ACC Claim Number; ACC Vendor ID + HPI Organisation ID; ACC Provider ID + HPI CPN; ACC Facility ID + HPI Facility ID |

### Service completion mapping

| Service Completion Code | Procedure.status | Procedure.statusReason |
|---|---|---|
| Completed | completed | - |
| Did not attend / Client cancelled / Supplier cancelled / Unable to contact client / Service no longer required / Infrastructure issue / Other | not-done | matching code |
| Contraindication / Claustrophobia / Infrastructure issue / Other | stopped | matching code |

### Enforced or derived by the ACC API (not expressible in profiles)
- Report Received Date is system-derived on receipt.
- Report Delay Reason is optional, with no conditional rule.
- Amendment/correction of a previously accepted HTI Report (matching key and correction marker TBC).
