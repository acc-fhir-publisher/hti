This Implementation Guide defines the HL7 FHIR R4 representation of **High Tech Imaging (HTI)** submissions from contracted suppliers to ACC.

It implements *SC HTI - FHIR Alignment and Profiling* **v0.3 (18 Nov 2026)**, which is the primary source for this guide. Earlier requirements workbooks are background only.

> **Status: DRAFT (0.4.0).** Several design points are still open - see [Open Issues](open-issues.html).

### Scope
- HTI Report and HTI Referral Decline submission bundles
- Resource profiles, extensions, value sets and validation rules
- NZ base (NzPatient/NzPractitioner/NzOrganization/NzLocation) with NHI/HPI identifiers, plus mandatory ACC identifiers
- Patient first name and last name for Inbound Docs API mapping

### Out of scope
API design, authentication/authorisation, EOS persistence, downstream reporting and document (PDF) management.

### Core resources

| Resource | HTI usage |
|---|---|
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.html) | Referral received and requested imaging procedure |
| [Procedure](StructureDefinition-acc-hti-procedure.html) | Imaging procedure delivered, stopped or not done |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.html) | Radiology report metadata/content |
| [Patient](StructureDefinition-acc-hti-patient.html) | Client (first name, last name and DOB mandatory; NHI optional) |
| [Organization](StructureDefinition-acc-hti-organization.html) | HTI supplier |
| [Practitioner](StructureDefinition-acc-hti-practitioner.html) | Referrer, radiologist, report provider |
| [Location](StructureDefinition-acc-hti-location.html) | Facility |

### Changes in 0.4.0 (FHIR Alignment v0.3)
- Renamed the HTI Exit submission/profile to HTI Report.
- Patient now requires an official name with given and family names for Inbound Docs API mapping.

### Changes in 0.3.0 (FHIR Alignment v0.2)
- ACC HTI Procedure value set is now the doc's filter: all SNOMED CT descendants of 363679005 |Imaging (procedure)|. The enumerated list generated from the HTIS-to-SNOMED mapping workbook is removed.
- Removed the free-text extensions *Referral Decline Reason - Other* and *Service Not Completed Reason - Other* and their invariants (not in the document).
- Removed the rule requiring a radiologist unless not-done (not in the document).
- ACC Vendor/Provider/Facility identifier systems defined as NamingSystem resources (no longer placeholders).
- ServiceRequest.status is no longer fixed (document: required by FHIR, not used by ACC; typically `active` for Report, `completed` for Decline).

### Changes in 0.2.0
- Status reason, variance reason and report delay reason codes aligned to FHIR Alignment Appendix 2; status reason value set renamed `acc-hti-procedure-status-reason`; `infrastructure-issue` added (not-done and stopped).
- Procedure accession number (identifier type ACSN), required when completed.
- Imaging technique moved from `Procedure.note` to a DiagnosticReport extension (1..1).
- HPI identifiers mandatory for supplier, practitioners and facility; client DOB mandatory.
- Service Variance Reason - Other extension removed; report delay reason no longer API-enforced.
