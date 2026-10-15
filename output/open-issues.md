# Open Issues - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Open Issues**

## Open Issues

Issues identified while turning **SC - High Tech Imaging - FHIR Alignment v0.1** into profiles. To be resolved with the document owner.

| | | |
| :--- | :--- | :--- |
| 1 | Doc types ServiceRequest.code and .location as`CodeableReference`(FHIR R5). | R4:`code`CodeableConcept,`locationReference`Reference(Location) |
| 2 | NhiPatient/HpiPractitioner/HpiOrganization/HpiLocation are not published on packages.fhir.org. | Based on fhir.org.nz.ig.base 3.0.0 Nz* profiles with NHI/HPI identifier slices |
| 3 | Decline bundle: s3.3.2 shows Location(1), s5.5 omits it. | Location 1..1 (SR facility validation requires it) |
| 4 | `referral-decline-reason-other`shown 1..1. | 0..1, required iff reason = other |
| 5 | Extension named`service-service-stopped-other-reason`. | Renamed`acc-hti-service-not-completed-other-reason` |
| 6 | s3.6 status reasons differ from Coded sets v141026 (Client could not tolerate, Infrastructure issue; Unable to contact / Supplier cancelled marked n/a?). | Follows doc s3.6 |
| 7 | Procedure performed date / imaging technique 1..1 even for not-done. | performedDateTime 1..1; note + performer required unless not-done |
| 8 | ACC Vendor/Provider/Facility identifier systems undefined. | Placeholder NamingSystem URIs |
| 9 | ACC HTI Procedure value set not enumerated. | SNOMED CT is-a 363679005 placeholder |
| 10 | Report Delay Reason “Other” needs free text (xlsx) - no element in doc. | Not modelled |
| 11 | Referral Outcome “Withdrawn” (xlsx) has no mapping. | Not modelled |
| 12 | Decline SR.status = completed (vs revoked). | completed per doc |
| 13 | Bundle type and submission semantics (collection vs transaction/message), amendment keys. | `collection`; API design TBD |
| 14 | Report Findings as an extension vs Observation/presentedForm. | Extension per doc |

