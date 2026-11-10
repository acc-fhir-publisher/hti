This Implementation Guide defines the HL7 FHIR R4 representation of **High Tech Imaging (HTI)** submissions from contracted suppliers to ACC.

It implements *SC HTI - FHIR Alignment* (v0.1, draft, revised Nov 2026), the coded sets and validations in *SC HTI Data Points DRAFT v041126*, and the procedure value set from *SC HTI Mapping - HTIS to SNOMED Procedure Code* (Final List).

> **Status: DRAFT (0.2.0).** Several design points are still open - see [Open Issues](open-issues.html).

### Scope
- HTI Exit and HTI Referral Decline submission bundles
- Resource profiles, extensions, value sets and validation rules
- NZ base (NzPatient/NzPractitioner/NzOrganization/NzLocation) with NHI/HPI identifiers, plus mandatory ACC identifiers

### Out of scope
API design, authentication/authorisation, EOS persistence, downstream reporting and document (PDF) management.

### Core resources

| Resource | HTI usage |
|---|---|
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.html) | Referral received and requested imaging procedure |
| [Procedure](StructureDefinition-acc-hti-procedure.html) | Imaging procedure delivered, stopped or not done |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.html) | Radiology report metadata/content |
| [Patient](StructureDefinition-acc-hti-patient.html) | Client (DOB mandatory, NHI optional) |
| [Organization](StructureDefinition-acc-hti-organization.html) | HTI supplier |
| [Practitioner](StructureDefinition-acc-hti-practitioner.html) | Referrer, radiologist, report provider |
| [Location](StructureDefinition-acc-hti-location.html) | Facility |

### Changes in 0.2.0
- Status reason, variance reason and report delay reason codes aligned to FHIR Alignment Appendix 2; status reason value set renamed `acc-hti-procedure-status-reason`; `infrastructure-issue` added (not-done and stopped).
- ACC HTI Procedure value set enumerated from the HTIS-to-SNOMED mapping (replaces the `is-a 363679005` placeholder).
- Procedure accession number (identifier type ACSN), required when completed.
- Imaging technique moved from `Procedure.note` to a DiagnosticReport extension (1..1).
- HPI identifiers mandatory for supplier, practitioners and facility; client DOB mandatory.
- Service Variance Reason - Other extension removed; report delay reason no longer API-enforced.
