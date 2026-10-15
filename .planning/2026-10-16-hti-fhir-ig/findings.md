# Findings

## Sources
- /mnt/s/hti/SC - High Tech Imaging - FHIR Alignment.docx (v0.1, Stephen Pepper, Oct 2026) - primary
- /mnt/s/hti/SC HTI Data points DRAFT v141026.xlsx - Coded sets, Data requirements & validations
- ICP IG reference: /mnt/s/icp (sushi, icpTemplate, Nexus publish workflow)

## Model (from doc)
- HTI Exit bundle: SR 1, Procedure 1, DiagnosticReport 0..1, Patient 1, Organization 1, Practitioner 1..*, Location 1
- HTI Referral Decline bundle: SR 1, Patient 1, Organization 1, Practitioner 1..*, Location (see issue 3)
- DiagnosticReport absent iff Procedure.status = not-done
- Report delay reason mandatory if issued > 5 working days ago on create only -> API business rule, not profile-enforceable
- ACC Vendor/Provider/Facility IDs mandatory, HPI optional; Patient needs NHI or DOB

## Issues found in the doc (raise with author)
1. ServiceRequest.code typed CodeableReference; location CodeableReference(Location) - R5 types. R4: code=CodeableConcept, locationReference=Reference(Location).
2. note.text / conclusion typed string vs markdown inconsistently.
3. Decline bundle: s3.3.2 shows Location(1); s5.5 table omits it; SR validation requires facility. IG: Location 1..1 in both.
4. Decline: referral-decline-reason-other shown 1..1 - should be 0..1 conditional on reason=other. IG makes it conditional.
5. Extension name "service-service-stopped-other-reason" (typo) -> IG uses service-not-completed-other-reason.
6. s3.6 status-reason table differs from xlsx v141026 (xlsx adds Client could not tolerate, Infrastructure issue; marks Unable to contact client / Supplier cancelled as n/a?). IG follows doc.
7. "Other" under both not-done and stopped - single code valid for both.
8. Decline SR.status = completed (arguably revoked); kept per doc.
9. Report Findings as DR extension (alternatives: Observation/presentedForm); kept per doc.
10. No identifier system URIs defined for ACC Vendor/Provider/Facility ID - IG uses placeholder URIs.
11. Referral Outcome "Withdrawn" (xlsx) has no mapping.
12. NHI/HPI profiles not published on packages.fhir.org.
13. Procedure value set codes not enumerated - IG uses SNOMED is-a 363679005 Imaging (procedure) placeholder.
