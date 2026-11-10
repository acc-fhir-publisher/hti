# Open Issues - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* **Open Issues**

## Open Issues

Issues identified while aligning the guide with **SC HTI - FHIR Alignment v0.1** (revised Nov 2026), **SC HTI Data Points DRAFT v041126** and the HTIS-to-SNOMED mapping. To be resolved with the document owner.

### FHIR Alignment document

| | | |
| :--- | :--- | :--- |
| 1 | R5 types/elements:`CodeableReference`(ServiceRequest.code, .location),`Procedure.occurrenceDateTime`,`DiagnosticReport.conclusion`as markdown. | R4:`code`CodeableConcept,`locationReference`Reference(Location),`performedDateTime`,`conclusion`string |
| 2 | NhiPatient/HpiPractitioner/HpiOrganization/HpiLocation are not published on packages.fhir.org. | fhir.org.nz.ig.base 3.0.0 Nz* profiles with NHI/HPI identifier slices |
| 3 | Procedure binding: Exit s4.1 says descendant of 363679005, Decline s5.1 says “refer to Appendix 2” (no procedure VS there). | Enumerated ACC HTI Procedure VS for both |
| 4 | Doc references**SC HTI Detailed Requirements DRAFT v280926**; current workbook is Data Points v041126. | Uses v041126 |
| 5 | Decline section has no Location resource table, although the bundle requires Location 1..1. | Same HtiLocation profile as Exit |
| 6 | ACC Vendor/Provider/Facility identifier systems undefined; accession number system undefined. | Placeholder NamingSystem URIs; accession by type only |
| 7 | Decline SR.status = completed (arguably revoked). | completed per doc |
| 8 | Bundle type, submission semantics and the amendment/correction marker (mocks show “Initial Submission or Correction”). | `collection`; API design TBD |
| 9 | Report Findings as an extension vs Observation/presentedForm. | Extension per doc |

### Document vs Data Points v041126

| | | |
| :--- | :--- | :--- |
| 10 | Workbook allows 1..many requested/delivered service codes with Body Side arrays (SC-012/014/027/030); doc models one procedure per pathway with laterality in the code. | One procedure per pathway |
| 11 | Free-text “Other” for status reason and decline reason: removed from doc, still required by workbook (EOS API Perspective). | Retained, required iff code = other |
| 12 | Workbook variance reason “Client reason” not in doc. | Not included |
| 13 | Workbook decline reason / referral outcome “Withdrawn” not in doc. | Not included |
| 14 | Workbook service-not-completed reasons: “Client could not tolerate” (vs Claustrophobia); “Unable to contact client” and “Supplier cancelled” marked n/a?. | Follows doc |
| 15 | Facility conditional in workbook (SC-007), 1..1 in doc. | 1..1 |
| 16 | Report comparison mandatory with a report in workbook (SC-044), 0..1 in doc. | 0..1 |
| 17 | Service delivered / report provider: workbook says ACC Provider ID**or**HPI CPN (SC-035/040); doc and SC-009 say both. | Both mandatory |
| 18 | Adverse event: SC-043 says coded, Coded sets sheet says free text. | Free text |
| 19 | Non-core description mandatory for service code X26 (SC-029), but X26 has no SNOMED concept and service item codes are not carried. | Optional, not conditionally enforced |

### Procedure value set (HTIS-to-SNOMED mapping)

| | | |
| :--- | :--- | :--- |
| 20 | 10 service items unmapped: R80, R90, R91, T94, T98, N40, U51, S30, S31, S85. | Not representable until mapped |
| 21 | 26 mapping rows flagged REVIEW (e.g. T92 Leg Lengths -> spine scanogram; U58 -> generic echocardiography). | Included as provided |
| 22 | 31 concepts (13 service items) are not in the SNOMED CT International edition used for validation (20250201): 17 UK, 7 US, 4 NL, 1 other national extension, 2 International concepts newer than that release. The IG Publisher reports them as unknown codes. Listed below. | Included as provided; NZ edition / terminology-server support to be confirmed or alternative concepts chosen |
| 23 | Mapping is many-to-many (e.g. R41/R41GP share concepts), so the ACC service item cannot be derived from the procedure code. | Service item not carried |

### Concepts not found in SNOMED CT International 20250201

Reported as unknown codes by the IG Publisher terminology check (issue 22).

| | | | |
| :--- | :--- | :--- | :--- |
| R03 | 1404668006 | MRI of left internal auditory meatus with contrast | International (newer than 20250201) |
| R03 | 1404669003 | MRI of right internal auditory meatus with contrast | International (newer than 20250201) |
| R54 | 123791000146104 | MRI of left lower leg | NL |
| R54 | 123801000146100 | MRI of right lower leg | NL |
| R54 | 124671000146108 | MRI of left lower leg with contrast | NL |
| R54 | 124681000146105 | MRI of right lower leg with contrast | NL |
| R74 | 157321000000109 | Magnetic resonance angiography of artery of bilateral upper limbs | UK |
| R76 | 11321000202102 | Magnetic resonance angiography of artery of pelvis and bilateral lower limbs | other national (namespace 1000202) |
| T13 | 1137351000000100 | CT of bilateral orbits proper with contrast | UK |
| T13 | 1893381000000103 | CT of bilateral orbits proper | UK |
| T47 | 1137721000000106 | CT of left upper arm | UK |
| T47 | 1137731000000108 | CT of right upper arm | UK |
| T47 | 1137751000000101 | CT of left upper arm with contrast | UK |
| T47 | 1137761000000103 | CT of right upper arm with contrast | UK |
| T54 | 1137481000000101 | CT of left thigh | UK |
| T54 | 1137491000000104 | CT of right thigh | UK |
| T54 | 1137661000000108 | CT of left thigh with contrast | UK |
| T54 | 1137671000000101 | CT of right thigh with contrast | UK |
| T55 | 384471000119103 | CT of bilateral hips without contrast | US |
| T56 | 410241000119109 | CT of left knee without contrast | US |
| T56 | 410251000119106 | CT of right knee without contrast | US |
| T57 | 1137301000000101 | CT of left lower leg with contrast | UK |
| T57 | 1137311000000104 | CT of right lower leg with contrast | UK |
| T58 | 386221000119106 | CT of right ankle without contrast | US |
| T58 | 386231000119109 | CT of left ankle without contrast | US |
| T59 | 409681000119106 | CT of left foot without contrast | US |
| T59 | 409691000119109 | CT of right foot without contrast | US |
| U53 | 1892861000000106 | Doppler ultrasonography compression venography of left lower limb | UK |
| U53 | 1892871000000104 | Doppler ultrasonography compression venography of right lower limb | UK |
| U53 | 1892891000000100 | Doppler ultrasonography compression venography of left upper limb | UK |
| U53 | 1892901000000104 | Doppler ultrasonography compression venography of right upper limb | UK |

