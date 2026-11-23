# Open Issues - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Open Issues**

## Open Issues

Issues identified while aligning the guide with **SC HTI - FHIR Alignment and Profiling** **v0.3 (18 Nov 2026)**, the source for this guide. Earlier requirements workbooks (**Detailed Requirements v280926**, **Data Points v041126**) are background only and are not tracked here.

### FHIR Alignment document (v0.3)

| | | |
| :--- | :--- | :--- |
| 1 | R5 types/elements:`CodeableReference`(ServiceRequest.code, .location),`Procedure.occurrenceDateTime`,`DiagnosticReport.conclusion`and`ServiceRequest.note.text`as markdown. | R4:`code`CodeableConcept,`locationReference`Reference(Location),`performedDateTime`,`conclusion`string |
| 2 | NhiPatient/HpiPractitioner/HpiOrganization/HpiLocation are not published on packages.fhir.org. | fhir.org.nz.ig.base 3.0.0 Nz* profiles with NHI/HPI identifier slices |
| 3 | Procedure value set should use “the latest New Zealand Edition of SNOMED CT”, but the IG build validates against the International edition, and the NZ edition URI/version is not stated. | Filter on 363679005, edition not pinned |
| 4 | HPI identifiers: s3.5 proposes making them mandatory, but the resource tables only require ACC Vendor/Provider/Facility IDs. | Both ACC and HPI mandatory (s3.5) |
| 5 | Procedure.performer has no rule, but the bundle diagrams show 3 practitioners (2 when not-done). | Not enforced; Practitioner 1..* per bundle table |
| 6 | ServiceRequest.status: “likely”`active`(Report) /`completed`(Decline), not used by ACC. | Not fixed; any valid status accepted |
| 7 | Bundle type, submission semantics and the amendment/correction marker (s2.2.1; mocks show “Initial Submission or Correction”). | `collection`; API design TBD |
| 8 | Report Findings as an extension vs Observation/presentedForm. | Extension per doc |

### HTIS-to-SNOMED mapping workbook

The value set is now the document’s filter, so the workbook is no longer its source. It is still the likely basis for supplier mapping from HTIS service items, so these gaps remain relevant.

| | |
| :--- | :--- |
| 9 | 10 service items unmapped: R80, R90, R91, T94, T98, N40, U51, S30, S31, S85. |
| 10 | 26 mapping rows flagged REVIEW (e.g. T92 Leg Lengths -> spine scanogram; U58 -> generic echocardiography). |
| 11 | 31 mapped concepts (13 service items) are not in SNOMED CT International 20250201: 17 UK, 7 US, 4 NL, 1 other national extension, and 2 newer International concepts. National-extension concepts are not in the NZ Edition either, so they would fail the procedure value set. Listed below. |
| 12 | Mapping is many-to-many (e.g. R41/R41GP share concepts), so the ACC service item cannot be derived from the procedure code. |
| 13 | Not verified that every mapped concept is a descendant of 363679005 (e.g. echocardiography rows). |

### Mapped concepts not found in SNOMED CT International 20250201

Found by the IG Publisher terminology check on build 0.2.0 (issue 11).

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

